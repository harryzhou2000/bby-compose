// SPDX-License-Identifier: GPL-2.0-or-later
// Native LMMS 1.2 instrument adapter. sfizz owns sampling; LMMS owns the song,
// event scheduling, track automation, mixing and offline export.
#include "AutomatableModel.h"
#include "Instrument.h"
#include "InstrumentPlayHandle.h"
#include "InstrumentTrack.h"
#include "InstrumentView.h"
#include "Engine.h"
#include "Mixer.h"
#include "MidiEvent.h"
#include "Song.h"
#include "embed.h"
#include "sfizz.h"

#include <QDebug>
#include <QMutex>
#include <QMutexLocker>
#include <QSet>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <vector>

extern "C" {
Plugin::Descriptor PLUGIN_EXPORT bbysfizz_plugin_descriptor = {
    "bbysfizz", "BBY SFZ", "SFZ instrument for offline production rendering",
    "BBY composition project", 0x0101, Plugin::Instrument, new PixmapLoader(), "sfz", nullptr
};
}

class BbySfizz final : public Instrument {
public:
    explicit BbySfizz(InstrumentTrack* track)
        : Instrument(track, &bbysfizz_plugin_descriptor), synth_(sfizz_create_synth()) {
        if (!synth_) qFatal("BBY SFZ: cannot create synthesizer");
        sfizz_set_num_voices(synth_, 512);
        sfizz_set_preload_size(synth_, 32768);
        sfizz_set_sample_quality(synth_, SFIZZ_PROCESS_FREEWHEELING, 10);
        sfizz_enable_freewheeling(synth_);
        configure();
        Engine::mixer()->addPlayHandle(new InstrumentPlayHandle(this, track));
    }

    ~BbySfizz() override {
        Engine::mixer()->removePlayHandlesOfTypes(instrumentTrack(),
            PlayHandle::TypeNotePlayHandle | PlayHandle::TypeInstrumentPlayHandle);
        qInfo("BBY SFZ events: track=%s; note_on=%llu; note_off=%llu; rendered_frames=%llu; active_voices=%d",
              instrumentTrack()->name().toUtf8().constData(), noteOn_, noteOff_, rendered_,
              sfizz_get_num_active_voices(synth_));
        sfizz_free(synth_);
    }

    Flags flags() const override { return IsSingleStreamed | IsMidiBased; }
    QString nodeName() const override { return "bbysfizz"; }

    void loadSettings(const QDomElement& element) override {
        QMutexLocker lock(&mutex_);
        file_ = element.attribute("file");
        for (auto& lane : lanes_) {
            lane.enabled = element.hasAttribute(lane.name) || !element.firstChildElement(lane.name).isNull();
            if (lane.enabled) lane.model.loadSettings(element, lane.name);
        }
        switches_.clear();
        for (const auto& key : element.attribute("keyswitches").split(',', Qt::SkipEmptyParts))
            switches_.insert(key.toInt());
        playing_ = false;
        configure();
        if (file_.isEmpty() || !sfizz_load_file(synth_, file_.toUtf8().constData())) {
            qFatal("BBY SFZ: failed to load %s", file_.toUtf8().constData());
        }
        if (sfizz_get_num_regions(synth_) <= 0 || sfizz_get_num_preloaded_samples(synth_) == 0)
            qFatal("BBY SFZ: instrument has no playable sample regions");
        qInfo("BBY SFZ loaded: %s; regions=%d; preloaded=%zu; voices=512; quality=10; freewheeling=1",
              file_.toUtf8().constData(), sfizz_get_num_regions(synth_),
              sfizz_get_num_preloaded_samples(synth_));
        char* unsupported = sfizz_get_unknown_opcodes(synth_);
        if (unsupported && *unsupported)
            qWarning("BBY SFZ unsupported opcodes: %s", unsupported);
        sfizz_free_memory(unsupported);
    }

    void saveSettings(QDomDocument& doc, QDomElement& element) override {
        element.setAttribute("file", file_);
        for (auto& lane : lanes_)
            if (lane.enabled) lane.model.saveSettings(doc, element, lane.name);
        QStringList keys;
        for (int key : switches_) keys << QString::number(key);
        if (!keys.isEmpty()) element.setAttribute("keyswitches", keys.join(','));
    }

    bool handleMidiEvent(const MidiEvent& event, const MidiTime&, f_cnt_t offset) override {
        QMutexLocker lock(&mutex_);
        pending_.push_back({static_cast<int>(offset), event});
        return true;
    }

    void play(sampleFrame* output) override {
        QMutexLocker lock(&mutex_);
        configure();
        const int frames = Engine::mixer()->framesPerPeriod();
        const Song* song = Engine::getSong();
        const bool playing = song->isPlaying() || song->isExporting();
        if (playing) {
            // Song::processNextBuffer has already evaluated the automation
            // at the tick boundary and advanced the playhead to the block end.
            const auto& pos = song->getPlayPos();
            const int offset = std::max(0, frames - int(pos.currentFrame()));
            if (!playing_) {
                position_ = 0;
                for (auto& lane : lanes_) lane.last = -1;
                if (trace_) qInfo("BBY SFZ start: track=%s; block=%d; rate=%d",
                    instrumentTrack()->name().toUtf8().constData(), frames, int(rate_));
            }
            for (auto& lane : lanes_) {
                if (!lane.enabled) continue; // Leave the SFZ's own defaults intact.
                const int value = lane.model.value();
                if (value < 0 || value == lane.last) continue;
                pending_.push_back({std::min(offset, frames - 1),
                    MidiEvent(MidiControlChange, 0, lane.number, value)});
                lane.last = value;
            }
        }
        playing_ = playing;
        // NotePlayHandles can finish in different worker order. sfizz requires
        // all delayed events submitted in nondecreasing sample-offset order.
        std::stable_sort(pending_.begin(), pending_.end(), [this](const Pending& a, const Pending& b) {
            if (a.offset != b.offset) return a.offset < b.offset;
            return priority(a.event) < priority(b.event);
        });
        sfizz_send_bpm_tempo(synth_, 0, Engine::getSong()->getTempo());
        for (const auto& pending : pending_) {
            if (pending.offset < 0 || pending.offset >= frames)
                qFatal("BBY SFZ: MIDI delay outside render block");
            const auto& e = pending.event;
            const int delay = pending.offset;
            if (trace_ && playing && (e.type() == MidiNoteOn || e.type() == MidiNoteOff ||
                                      e.type() == MidiControlChange))
                qInfo("BBY SFZ MIDI: track=%s; frame=%llu; type=%s; key=%d; value=%d",
                      instrumentTrack()->name().toUtf8().constData(), position_ + delay,
                      e.type() == MidiControlChange ? "cc" :
                      (e.type() == MidiNoteOn && e.velocity() ? "on" : "off"),
                      int(e.param(0)), int(e.param(1)));
            switch (e.type()) {
            case MidiNoteOn:
                if (e.velocity()) {
                    sfizz_send_note_on(synth_, delay, e.key(), e.velocity());
                    ++noteOn_;
                } else {
                    sfizz_send_note_off(synth_, delay, e.key(), 0);
                    ++noteOff_;
                }
                break;
            case MidiNoteOff:
                sfizz_send_note_off(synth_, delay, e.key(), e.velocity());
                ++noteOff_;
                break;
            case MidiControlChange: sfizz_send_cc(synth_, delay, e.param(0), e.param(1)); break;
            case MidiPitchBend: sfizz_send_pitch_wheel(synth_, delay, e.pitchBend()-8192); break;
            case MidiKeyPressure:
                sfizz_send_poly_aftertouch(synth_, delay, e.key(), e.velocity()); break;
            default: break;
            }
        }
        pending_.clear();
        float* channels[] = {left_.data(), right_.data()};
        sfizz_render_block(synth_, channels, 2, frames);
        rendered_ += frames;
        if (playing) position_ += frames;
        for (int i = 0; i < frames; ++i) {
            output[i][0] = left_[i];
            output[i][1] = right_[i];
        }
        instrumentTrack()->processAudioBuffer(output, frames, nullptr);
    }

protected:
    PluginView* instantiateView(QWidget* parent) override { return new InstrumentView(this, parent); }

private:
    struct Lane {
        // -1 leaves the patch's initial CC alone until the first automation
        // point. Zero is a valid and sometimes essential first MIDI value.
        Lane(Model* parent, int cc, const QString& label)
            : number(cc), name(QString("cc%1").arg(cc)), model(-1, -1, 127, parent, label) {}
        int number;
        QString name;
        IntModel model;
        bool enabled = false;
        int last = 0;
    };
    Lane lanes_[3] = {{this, 1, "Modulation"}, {this, 64, "Sustain"}, {this, 66, "Sostenuto"}};
    QSet<int> switches_;
    bool playing_ = false;
    const bool trace_ = qEnvironmentVariableIntValue("BBY_SFIZZ_TRACE") != 0;
    unsigned long long position_ = 0;
    int priority(const MidiEvent& event) const {
        if (event.type() == MidiControlChange) return 0;
        if (event.type() == MidiNoteOn && event.velocity() && switches_.contains(event.key())) return 1;
        return 2;
    }
    struct Pending { int offset; MidiEvent event; };
    void configure() {
        const int frames = Engine::mixer()->framesPerPeriod();
        const float rate = Engine::mixer()->processingSampleRate();
        if (frames != block_) {
            sfizz_set_samples_per_block(synth_, frames);
            left_.resize(frames);
            right_.resize(frames);
            block_ = frames;
        }
        if (rate != rate_) {
            sfizz_set_sample_rate(synth_, rate);
            rate_ = rate;
        }
    }
    sfizz_synth_t* synth_;
    QString file_;
    QMutex mutex_;
    std::vector<Pending> pending_;
    std::vector<float> left_, right_;
    int block_ = 0;
    float rate_ = 0;
    unsigned long long noteOn_ = 0, noteOff_ = 0, rendered_ = 0;
};

extern "C" Plugin* PLUGIN_EXPORT lmms_plugin_main(Model* parent, void*) {
    return new BbySfizz(static_cast<InstrumentTrack*>(parent));
}
