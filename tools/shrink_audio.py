"""Re-encodes the spoken clips (assets/audio/tr, assets/audio/en) from 64 to
48 kbps mono MP3 (Yunus, 6 Dec 2026: the app must stay between 150 and
200 MB). Speech sounds the same; each clip is about a quarter smaller.
generated_voice_manifest.json and tools/stories/voice_manifest.json get the
new size and hash of every clip they list.

    python -I tools/shrink_audio.py
"""
import hashlib
import json
import os
import subprocess
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BITRATE = '48k'
MANIFESTS = [ROOT / 'assets/content/generated_voice_manifest.json', ROOT / 'tools/stories/voice_manifest.json']


def shrink(path):
    tmp = path.with_suffix('.tmp.mp3')
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', str(path), '-map_metadata', '-1', '-ac', '1', '-ar', '44100',
                    '-c:a', 'libmp3lame', '-b:a', BITRATE, str(tmp)], check=True,
                   creationflags=getattr(subprocess, 'CREATE_NO_WINDOW', 0))
    old = path.stat().st_size
    if tmp.stat().st_size < old:
        os.replace(tmp, path)
    else:
        tmp.unlink()
    return old, path.stat().st_size


def main():
    clips = sorted((ROOT / 'assets/audio').rglob('*.mp3'))
    with ThreadPoolExecutor(8) as pool:
        sizes = list(pool.map(shrink, clips))
    print(f'{len(clips)} clips: {sum(a for a, _ in sizes) / 1e6:.1f} MB -> {sum(b for _, b in sizes) / 1e6:.1f} MB')
    for manifest in MANIFESTS:
        raw = manifest.read_text(encoding='utf-8-sig')
        data = json.loads(raw)
        entries = data['clips'].values() if 'clips' in data else data.values()
        n = 0
        for e in entries:
            f = ROOT / e.get('path', '')
            if e.get('path') and f.is_file():
                audio = f.read_bytes()
                e['bytes'] = len(audio)
                e['sha256'] = hashlib.sha256(audio).hexdigest()
                n += 1
        if 'clips' not in data:  # keyed by path
            for path, e in data.items():
                f = ROOT / path
                if f.is_file() and 'path' not in e:
                    audio = f.read_bytes()
                    e['bytes'] = len(audio)
                    e['sha256'] = hashlib.sha256(audio).hexdigest()
                    n += 1
        indent = 1 if manifest.name == 'generated_voice_manifest.json' else 2
        manifest.write_text(json.dumps(data, ensure_ascii=False, indent=indent, sort_keys=True), encoding='utf-8')
        print(manifest.relative_to(ROOT), n, 'entries updated')


if __name__ == '__main__':
    main()
