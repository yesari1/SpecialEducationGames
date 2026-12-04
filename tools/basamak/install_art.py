"""Installs Codex pictures of the Basamak update into the app.

    python -I tools/basamak/install_art.py <src.png> <dest> [size] [--webp]

Clears the faint alpha halo image generation leaves around objects (alpha
below 24 becomes 0, fully transparent pixels lose their colour), trims to
the object with an even margin and scales to a square of [size] (default
512). PNG unless --webp (quality 90, alpha kept).
"""
import sys
from pathlib import Path

from PIL import Image


def clean(im, margin=0.06):
    im = im.convert('RGBA')
    px = im.load()
    w, h = im.size
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            if a < 24:
                px[x, y] = (0, 0, 0, 0)
    box = im.getbbox()
    if box:
        im = im.crop(box)
    side = int(max(im.size) / (1 - 2 * margin))
    canvas = Image.new('RGBA', (side, side), (0, 0, 0, 0))
    canvas.paste(im, ((side - im.width) // 2, (side - im.height) // 2))
    return canvas


def install(src, dest, size=512, webp=False, margin=0.06):
    im = clean(Image.open(src), margin)
    im = im.resize((size, size), Image.LANCZOS)
    dest = Path(dest)
    dest.parent.mkdir(parents=True, exist_ok=True)
    if webp:
        im.save(dest, 'WEBP', quality=90, method=6)
    else:
        im.save(dest, 'PNG', optimize=True)


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    install(args[0], args[1], int(args[2]) if len(args) > 2 else 512, '--webp' in sys.argv)
