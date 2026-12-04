"""Installs the pictures of the eight December stories (Basamak update).

    python -I tools/basamak/install_stories.py

Copies artifacts/basamak-art/stories/<id>/*.png into assets/stories/<id>/,
runs tools/stories/prepare_pictures.py on them (scenes become 1200x800
JPEGs, cards 640 px squares) and adds every girl picture to
assets/content/girl_variants.json (the boy's path -> the girl's), so Ayşe's
profile sees Ayşe. Missing pictures are listed, nothing else is touched.
"""
import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
ART = ROOT / 'artifacts/basamak-art/stories'
STORIES = ['toilet', 'share', 'newfood', 'barber', 'school', 'hand', 'seatbelt', 'market']
VARIANTS = ROOT / 'assets/content/girl_variants.json'


def main():
    for sid in STORIES:
        dest = ROOT / 'assets/stories' / sid
        dest.mkdir(parents=True, exist_ok=True)
        for f in sorted((ART / sid).glob('*.png')):
            shutil.copy2(f, dest / f.name)
    subprocess.run([sys.executable, '-I', str(ROOT / 'tools/stories/prepare_pictures.py'), *STORIES], check=True)
    variants = json.loads(VARIANTS.read_text(encoding='utf-8'))
    stories = json.loads((ROOT / 'assets/content/stories.json').read_text(encoding='utf-8'))
    stories = stories['stories'] if isinstance(stories, dict) else stories
    missing = []
    for story in stories:
        if story['id'] not in STORIES:
            continue
        paths = [story['cover']]
        for page in story['pages']:
            if page.get('image'):
                paths.append(page['image'])
            for choice in page.get('choices', []):
                for key in ('image', 'resultImage'):
                    if choice.get(key):
                        paths.append(choice[key])
        for path in paths:
            if not (ROOT / path).exists():
                missing.append(path)
                continue
            p = Path(path)
            girl = str(p.with_name(p.stem + '_girl' + p.suffix)).replace('\\', '/')
            if (ROOT / girl).exists():
                variants[path] = girl
            else:
                missing.append(girl)
    VARIANTS.write_text(json.dumps(dict(sorted(variants.items())), ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
    print('missing:', len(missing))
    for m in missing:
        print(' ', m)


if __name__ == '__main__':
    main()
