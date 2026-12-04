"""Installs the chosen Turkish letter takes into assets/audio/tr/letters/.

    python -I tools/basamak/install_letter_takes.py picks.json

picks.json: {"<slug>_<which|selected>": "<take file stem>"}. Takes live in
artifacts/basamak-art/letter-takes/ (letter_takes.py, letter_redo.py);
generated_voice_manifest.json gets each clip's text, model, size and hash.
"""
import datetime
import hashlib
import json
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TAKES = ROOT / 'artifacts/basamak-art/letter-takes'
MANIFEST = ROOT / 'assets/content/generated_voice_manifest.json'


def main():
    picks = json.loads(Path(sys.argv[1]).read_text(encoding='utf-8'))
    info = {Path(t['path']).stem: t for t in json.loads((TAKES / 'takes.json').read_text(encoding='utf-8'))}
    manifest = json.loads(MANIFEST.read_text(encoding='utf-8-sig'))
    for key, stem in sorted(picks.items()):
        t = info[stem]
        dest = f'assets/audio/tr/letters/{key}.mp3'
        shutil.copy2(ROOT / t['path'], ROOT / dest)
        audio = (ROOT / dest).read_bytes()
        e = manifest['clips'].setdefault(dest, {'path': dest, 'language': 'tr', 'voice_id': 'uvU9jrgGLWNPeNA4NgNT',
                                                'voice_name': 'İrem'})
        e.update({'bytes': len(audio), 'characters': len(t['text']), 'text': t['text'], 'model_id': t['model'],
                  'sha256': hashlib.sha256(audio).hexdigest(),
                  'requested_at': datetime.datetime.now(datetime.timezone.utc).isoformat(),
                  'voice_settings': {**e.get('voice_settings', {}), 'speed': t['speed']},
                  'note': f"Basamak update (Dec 2026), letter take {stem} chosen by Yunus, loudness-normalized."})
        print(dest, '<-', stem, t['text'])
    MANIFEST.write_text(json.dumps(manifest, ensure_ascii=False, indent=1, sort_keys=True), encoding='utf-8')


if __name__ == '__main__':
    main()
