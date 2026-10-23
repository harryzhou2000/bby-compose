"""Audition-only mp/mf sample blends; never modify production instruments.

Run: uv run python scripts/make_intermediate_attack_auditions.py
"""
from pathlib import Path
from collections import Counter
import hashlib
import json
import math
import re
import subprocess
import xml.etree.ElementTree as ET

import numpy as np
import soundfile as sf

from bby_compose.production import ROOT, environment, sha256
from bby_compose.timing import tempo_changes

OUT = ROOT/'build/attack-auditions/mp-mf-intermediates'
SOURCE = ROOT/'instruments/piano-in-162/sfz-custom'
CASES = [('A-mp',0.),('B-mp75-mf25',.25),('C-mp50-mf50',.5),
         ('D-mp25-mf75',.75),('E-mf',1.)]
PROBE_KEYS = [48,60,67,72]
CHORDS = [(22,[48,55,60,63],2), *[(28+i*.75,[60,63,67],.5) for i in range(4)]]
PHRASE_START, PHRASE_END = 110*192,116*192
PHRASE_DEST = 40*48  # 20 seconds at the preceding 120 BPM.


def write_json(path,data):
    path.write_text(json.dumps(data,indent=2)+'\n')


def sample_data(metadata):
    path=SOURCE/metadata['file']
    assert sha256(path)==metadata['sha256']
    with sf.SoundFile(path) as stream:
        assert stream.channels==2 and stream.samplerate==44100
        stream.seek(metadata['start'])
        x=stream.read(8*44100,dtype='float64',always_2d=True)
    if len(x)<8*44100:x=np.pad(x,((0,8*44100-len(x)),(0,0)))
    # The 8-second bank is only for short auditions, not a production replacement.
    x[-4410:]*=np.linspace(1,0,4410)[:,None]
    return x


def make_banks(keys,metadata):
    rows=[]
    for name,_ in CASES:(OUT/'samples'/name).mkdir(parents=True,exist_ok=True)
    for key in keys:
        a=sample_data(metadata['close','mezzopiano',key])
        b=sample_data(metadata['close','mezzoforte',key])
        n=round(.25*44100)
        ra=np.sqrt(np.mean(a[:n]**2));rb=np.sqrt(np.mean(b[:n]**2))
        assert min(ra,rb)>1e-8
        target=math.sqrt(ra*rb)
        a*=target/ra;b*=target/rb
        mixed=[]
        for name,t in CASES:
            x=(1-t)*a+t*b
            rms=np.sqrt(np.mean(x[:n]**2))
            assert rms>1e-8
            x*=target/rms
            mixed.append((name,t,x))
        # One common gain per key keeps all five attack bodies equally loud.
        maximum=max(np.max(np.abs(x)) for _,_,x in mixed)
        common=min(1,10**(-3/20)/maximum)
        for name,t,x in mixed:
            x*=common
            destination=OUT/'samples'/name/f'close-{key:03}.wav'
            sf.write(destination,x,44100,subtype='PCM_24')
            rows.append(dict(case=name,key=key,mf_amplitude_weight=t,
                             source_mp=metadata['close','mezzopiano',key]['file'],
                             source_mf=metadata['close','mezzoforte',key]['file'],
                             mp_sha256=metadata['close','mezzopiano',key]['sha256'],
                             mf_sha256=metadata['close','mezzoforte',key]['sha256'],
                             source_mp_offset=metadata['close','mezzopiano',key]['start'],
                             source_mf_offset=metadata['close','mezzoforte',key]['start'],
                             duration_seconds=8,attack_rms_dbfs=20*math.log10(np.sqrt(np.mean(x[:n]**2))),
                             peak_dbfs=20*math.log10(np.max(np.abs(x))),
                             output=str(destination.relative_to(OUT)),sha256=sha256(destination)))
    return rows


def make_sfz(name,keys,metadata,wet):
    path=OUT/'instruments'/f'{name}-{"resonance" if wet else "dry"}.sfz'
    path.parent.mkdir(parents=True,exist_ok=True)
    lines=['// Experimental audition bank; not installed in any production mapping.',
           '<global> amp_veltrack=50 ampeg_release=0.65', '<group> lovel=1 hivel=127']
    for key in keys:
        sample=OUT/'samples'/name/f'close-{key:03}.wav'
        lines.append(f'<region> sample={sample} key={key} offset=0 loop_mode=no_loop')
    if wet:
        # Hold resonance constant across cases to isolate main attack choice.
        lines.append('<group> lovel=1 hivel=127 volume=-18 ampeg_attack=0.08 ampeg_release=1.2')
        for key in keys:
            m=metadata['pedal','mezzoforte',key]
            sample=SOURCE/m['file']
            assert sha256(sample)==m['sha256']
            lines.append(f"<region> sample={sample} key={key} offset={m['start']+round(.3*m['rate'])} "
                         f'loop_mode=no_loop group={1000+key} note_polyphony=4 off_mode=normal off_time=0.15')
    path.write_text('\n'.join(lines)+'\n')
    return path


def make_project(name,data,keys,metadata):
    phrase=[]
    for part in data['tracks']:
        for n in part['notes']:
            if PHRASE_START<=n['tick']<PHRASE_END:
                phrase.append(dict(tick=PHRASE_DEST+n['tick']-PHRASE_START,
                                   duration=min(n['duration'],PHRASE_END-n['tick']),
                                   pitch=n['pitch'],velocity=n['velocity']))
    dry=[dict(tick=i*5*48,duration=72,pitch=key,velocity=64) for i,key in enumerate(PROBE_KEYS)]
    for beat,keys_,length in CHORDS:
        dry.extend(dict(tick=round(beat*48),duration=round(length*48),pitch=key,velocity=64) for key in keys_)
    changes=tempo_changes(data)
    starting=next(bpm for tick,bpm in reversed(changes) if tick<=PHRASE_START)
    tempos=[(0,120),(PHRASE_DEST,starting)]+[(PHRASE_DEST+t-PHRASE_START,bpm)
             for t,bpm in changes if PHRASE_START<t<PHRASE_END]
    score_end=PHRASE_DEST+PHRASE_END-PHRASE_START
    root=ET.Element('lmms-project',type='song',version='1.0',creatorversion='1.2.2',creator='LMMS')
    head=ET.SubElement(root,'head',masterpitch='0',mastervol='100',timesig_numerator='4',timesig_denominator='4')
    ET.SubElement(head,'bpm',value='120',id='9001',scale_type='linear')
    container=ET.SubElement(ET.SubElement(root,'song'),'trackcontainer')
    for label,notes,wet in [('Dry probes',dry,False),('A1 X phrase',phrase,True)]:
        instrument_file=make_sfz(name,keys,metadata,wet)
        track=ET.SubElement(container,'track',type='0',muted='0',solo='0',name=label)
        inst=ET.SubElement(track,'instrumenttrack',fxch='0',basenote='57',usemasterpitch='1',pan='0',pitch='0',vol='85')
        ET.SubElement(inst,'midiport',basevelocity='100',readable='0',writable='0',outputchannel='1',inputchannel='0',
                      fixedoutputvelocity='-1',fixedinputvelocity='-1',fixedoutputnote='-1')
        ET.SubElement(inst,'fxchain',enabled='0',numofeffects='0')
        plugin=ET.SubElement(inst,'instrument',name='bbysfizz')
        ET.SubElement(plugin,'bbysfizz',file=str(instrument_file))
        pattern=ET.SubElement(track,'pattern',type='1',muted='0',pos='0',steps='16',len=str(score_end+8*192),name=label)
        for n in sorted(notes,key=lambda n:(n['tick'],n['pitch'])):
            ET.SubElement(pattern,'note',pos=str(n['tick']),len=str(n['duration']),key=str(n['pitch']),vol=str(n['velocity']),pan='0')
    tr=ET.SubElement(container,'track',type='5',muted='0',solo='0',name='Tempo')
    ET.SubElement(tr,'automationtrack')
    ap=ET.SubElement(tr,'automationpattern',pos='0',len=str(score_end+8*192),prog='0',mute='0',name='Audition tempo')
    for tick,bpm in tempos:ET.SubElement(ap,'time',pos=str(tick),value=str(bpm))
    ET.SubElement(ap,'object',id='9001')
    ET.indent(root)
    work=OUT/'native'/name;work.mkdir(parents=True,exist_ok=True)
    project=work/'project.mmp';ET.ElementTree(root).write(project,encoding='utf-8',xml_declaration=True)
    return project, {'Dry probes':len(dry),'A1 X phrase':len(phrase)}


def render(project,counts):
    work=project.parent
    data=ROOT/'.tools/lmms-root/usr/share/lmms'
    config=work/'lmmsrc.xml'
    config.write_text(f'<lmms><paths artwork="{data}/themes/default/" factorysamples="{data}/samples/" '
                      f'factorypresets="{data}/presets/" workingdir="{work}/"/>'
                      '<mixer audiodev="Dummy" mididev="Dummy" framesperaudiobuffer="512"/></lmms>\n')
    raw=work/'raw-float.wav'
    command=[str(ROOT/'.tools/lmms-app/lmms'),'-c',str(config),'render',str(project),'-o',str(raw),
             '-s','48000','-a','-i','sincbest','-x','1']
    log=work/'lmms.log'
    with log.open('w') as stream:subprocess.run(command,stdout=stream,stderr=subprocess.STDOUT,env=environment(work),check=True,timeout=180)
    text=log.read_text(errors='replace')
    stats=re.findall(r'BBY SFZ events: track=(.*?); note_on=(\d+); note_off=(\d+); rendered_frames=(\d+); active_voices=(\d+)',text)
    assert len(stats)==len(counts)
    for label,on,off,frames,voices in stats:assert int(on)==int(off)==counts[label] and int(voices)==0
    assert 'unsupported opcodes' not in text and text.count('BBY SFZ loaded:')==2
    audio,rate=sf.read(raw,dtype='float64',always_2d=True)
    assert rate==48000 and np.isfinite(audio).all() and np.max(np.abs(audio[-rate:]))<1e-6
    return audio,dict(command=command,native_events=stats,source_sha256=sha256(project),raw_sha256=sha256(raw))


def equal_level(clips):
    values=[float(np.sqrt(np.mean(x*x))) for x in clips]
    assert min(values)>1e-8
    target=10**(-23/20)
    gains=[target/r for r in values]
    peak=max(np.max(np.abs(x))*g for x,g in zip(clips,gains))
    common=min(1,10**(-3/20)/peak)
    return [x*g*common for x,g in zip(clips,gains)], [20*math.log10(g*common) for g in gains]


def deliver(name,audio,chapters):
    path=OUT/f'{name}.wav';sf.write(path,audio,48000,subtype='PCM_24')
    mp3=path.with_suffix('.mp3')
    subprocess.run(['ffmpeg','-nostdin','-y','-v','error','-i',str(path),'-c:a','libmp3lame','-b:a','320k',str(mp3)],check=True)
    return dict(wav=str(path.relative_to(OUT)),mp3=str(mp3.relative_to(OUT)),duration_seconds=len(audio)/48000,
                peak_dbfs=20*math.log10(float(np.max(np.abs(audio)))),wav_sha256=sha256(path),mp3_sha256=sha256(mp3),chapters=chapters)


def main():
    OUT.mkdir(parents=True,exist_ok=True)
    protected=[ROOT/'compose/bby_a1_x/bby_a1_x.ly',ROOT/'compose/bby_a1_x/bby_a1_x.performance.json',
               ROOT/'compose/bby_a1_x/render.py',ROOT/'compose/bby_a1_x/clarity_profile.py',
               ROOT/'instruments/piano-in-162/mf-cap-resonance/PianoIn162-Calibrated.sfz',
               ROOT/'build/audio/bby_a1_x-clarity-v2.mp3']
    before={str(p):sha256(p) for p in protected}
    data=json.loads(protected[1].read_text())
    metadata={}
    for m in json.loads((SOURCE/'manifest.json').read_text())['samples']:
        family,layer,key=Path(m['file']).stem.split('-');metadata[family,layer,int(key)]=m
    phrase_keys={n['pitch'] for part in data['tracks'] for n in part['notes'] if PHRASE_START<=n['tick']<PHRASE_END}
    keys=sorted(phrase_keys|set(PROBE_KEYS)|{p for _,ps,_ in CHORDS for p in ps})
    samples=make_banks(keys,metadata)
    print(f'Created {len(samples)} audition waveforms across {len(keys)} pitches.',flush=True)
    rendered=[];native=[]
    for name,_ in CASES:
        project,counts=make_project(name,data,keys,metadata)
        audio,report=render(project,counts)
        rendered.append(audio);native.append(dict(case=name,**report))
        print(f'Rendered and verified {name}.',flush=True)
    deliveries=[];gap=np.zeros((24000,2))
    pieces=[];chapters=[];position=0.
    for i,key in enumerate(PROBE_KEYS):
        clips=[a[round(i*2.5*48000):round((i+1)*2.5*48000)] for a in rendered]
        clips,gains=equal_level(clips)
        for (name,_),x,gain in zip(CASES,clips,gains):
            chapters.append(dict(seconds=position,pitch=key,case=name,level_gain_db=gain));pieces.extend([x,gap]);position+=len(x)/48000+.5
    deliveries.append(deliver('01-single-note-ladder',np.concatenate(pieces),chapters))
    for title,start,end in [('02-chord-and-repetition-ladder',11,18),('03-a1x-lyrical-phrase',20,36)]:
        clips,gains=equal_level([a[round(start*48000):round(end*48000)] for a in rendered])
        pieces=[];chapters=[];position=0.
        for (name,_),x,gain in zip(CASES,clips,gains):
            chapters.append(dict(seconds=position,case=name,level_gain_db=gain));pieces.extend([x,gap]);position+=len(x)/48000+.5
            if title.startswith('03'):
                deliveries.append(deliver(f'phrase-{name}',x,[dict(seconds=0,case=name)]))
        deliveries.append(deliver(title,np.concatenate(pieces),chapters))
    assert before=={str(p):sha256(p) for p in protected}
    report=dict(status='experimental auditions only; no adoption or listening approval',
      method='Linear amplitude blend of mp/mf waveforms after their recorded start offsets; endpoints and every blend matched over the first 250 ms. No phase alignment or physical modeling.',
      blend_weights=dict(CASES),sample_rate=44100,sample_duration_seconds=8,sample_format='24-bit stereo WAV',
      output_rate=48000,case_order=[n for n,_ in CASES],keys=keys,samples=samples,native_renders=native,deliveries=deliveries,
      phrase='A1 X bars 111-116, original note velocities and local tempo; final holds clipped at excerpt boundary',
      resonance='Dry for notes/chords; identical fixed mf pedal-down resonance in all phrase cases: -18 dB, 300 ms skipped, 80 ms fade-in, 1.2 s release.',
      level_matching='Constant gain per comparable clip to equal stereo RMS; shared headroom adjustment, no compression or limiting.',
      engine_hashes={name:sha256(ROOT/path) for name,path in [('lmms','.tools/lmms-app/lmms'),('adapter','.tools/lmms-plugin-dir/libbbysfizz.so'),('sfizz','.tools/sfizz/lib/libsfizz.so')]},
      protected_unchanged=before)
    write_json(OUT/'manifest.json',report)
    compact={k:v for k,v in report.items() if k not in ('samples','native_renders')}
    write_json(ROOT/'notes/intermediate-attack-auditions.json',compact)
    print('Finished audition-only package; production files are unchanged.',flush=True)


if __name__=='__main__':main()
