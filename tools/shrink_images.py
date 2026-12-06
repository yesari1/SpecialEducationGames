"""Turns the app's PNG pictures into WebP (Yunus, 6 Dec 2026: the app must
stay between 150 and 200 MB). Transparency is kept; quality 85 looks the
same on a phone and is about a fifth of the size. Every reference to a
converted file in lib/, test/, tools/ and assets/content/ is updated.

    python -I tools/shrink_images.py

Left as PNG: the colouring pages (their region maps must stay exact) and the
app logo (also used by the platform icons).
"""
import re
import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
KEEP = ('assets/coloring/', 'assets/images/app_logo.png')
TEXT_DIRS = ['lib', 'test', 'tools', 'assets/content']
TEXT_EXT = {'.dart', '.json', '.py'}


def main():
    pngs = sorted(p for p in (ROOT / 'assets').rglob('*.png')
                  if not any(p.relative_to(ROOT).as_posix().startswith(k) for k in KEEP))
    before = after = 0
    done = []
    for p in pngs:
        rel = p.relative_to(ROOT).as_posix()
        out = p.with_suffix('.webp')
        if out.exists():
            print('SKIP, webp exists:', rel)
            continue
        im = Image.open(p)
        im = im.convert('RGBA') if im.mode in ('RGBA', 'LA', 'P') else im.convert('RGB')
        im.save(out, 'WEBP', quality=85, method=6, alpha_quality=90)
        before += p.stat().st_size
        after += out.stat().st_size
        p.unlink()
        done.append(rel)
    print(f'{len(done)} pictures: {before / 1e6:.1f} MB -> {after / 1e6:.1f} MB')
    # Exact path references.
    paths = {d: d[:-4] + '.webp' for d in done}
    pattern = re.compile('|'.join(re.escape(d) for d in sorted(paths, key=len, reverse=True))) if paths else None
    changed = 0
    for d in TEXT_DIRS:
        for f in (ROOT / d).rglob('*'):
            if f.suffix not in TEXT_EXT or not f.is_file() or f.name == 'shrink_images.py':
                continue
            with open(f, encoding='utf-8', newline='') as fh:
                text = fh.read()
            new = pattern.sub(lambda m: paths[m.group(0)], text) if pattern else text
            if new != text:
                with open(f, 'w', encoding='utf-8', newline='') as fh:
                    fh.write(new)
                changed += 1
    print(changed, 'files with references updated')


if __name__ == '__main__':
    sys.exit(main())
