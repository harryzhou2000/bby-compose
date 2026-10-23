"""Select clearer Piano in 162 attacks at A1 X's deliberately quiet velocities.

The accepted A1 instrument and recordings are read-only inputs. This local
profile changes sample-selection thresholds, not score velocities, velocity
amplitude tracking, damping, resonance, or sample waveforms.
"""
from copy import deepcopy
from pathlib import Path
import hashlib
import json
import re

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / 'instruments/piano-in-162/mf-cap-resonance'
DESTINATION = ROOT / 'build/instruments/bby_a1_x-clarity-v2'
BANDS = {(1,21):(1,12), (22,38):(13,22), (39,56):(23,38), (57,127):(39,127)}


def build_profile():
    source = SOURCE / 'PianoIn162-Calibrated.sfz'
    original = source.read_text()
    manifest = json.loads((SOURCE/'manifest.json').read_text())
    if manifest['settings']['maximum_sample_dynamic'] != 'mezzoforte':
        raise ValueError('Clarity profile requires the accepted mf-capped A1 instrument')
    counts = {band:0 for band in BANDS}

    def replace(match):
        old = int(match[1]),int(match[2])
        if old not in BANDS:
            raise ValueError(f'Unexpected original velocity band: {old}')
        counts[old] += 1
        low,high = BANDS[old]
        return f'<group> lovel={low} hivel={high}'

    revised = re.sub(r'<group> lovel=(\d+) hivel=(\d+)',replace,original)
    # Four dynamics, each with close, pedal-down, and resonance groups.
    if set(counts.values()) != {3}:
        raise ValueError(f'Unexpected sample bank layout: {counts}')
    # Exhaustive coverage: exactly one dynamic selected at every MIDI velocity.
    for velocity in range(1,128):
        if sum(lo<=velocity<=hi for lo,hi in BANDS.values()) != 1:
            raise ValueError('Overlapping or missing velocity selection')
    if re.findall(r'^<region>.*$',original,re.M) != re.findall(r'^<region>.*$',revised,re.M):
        raise ValueError('Clarity adjustment must not change sample regions')
    DESTINATION.mkdir(parents=True,exist_ok=True)
    sfz = DESTINATION/'PianoIn162-Clarity.sfz'
    sfz.write_text(revised)
    result = deepcopy(manifest)
    result['profile']='bby-a1-x-clarity-v2-mf-cap'
    result['base_profile']=str(source)
    result['base_profile_sha256']=hashlib.sha256(source.read_bytes()).hexdigest()
    result['sfz_sha256']=hashlib.sha256(sfz.read_bytes()).hexdigest()
    result['settings']['velocity_band_upper_limits']=[12,22,38,127]
    result['settings']['sample_selection_note']=(
        'Earlier access to the same mp/mf recordings used by A1. Score touch '
        'and amp_veltrack=50 remain unchanged; no forte recordings or EQ.')
    result['differences'].append(
        'A1 X clarity v2 selects pp/p/mp/mf at 1-12/13-22/23-38/39-127; '
        'all other accepted A1 SFZ settings and sample regions are unchanged.')
    (DESTINATION/'manifest.json').write_text(json.dumps(result,indent=2)+'\n')
    return sfz


if __name__=='__main__':
    print(build_profile())
