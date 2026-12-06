"""Installs the game card icons (Yunus, 6 Dec 2026) and the new clock-game
pictures drawn by artifacts/basamak-art/icon_runner.py, and makes one contact
sheet of all icons.

    python -I tools/basamak/install_icons.py [sheet.png]

icons/icon_<G..>.png -> assets/images/game_icons/<G..>.webp (512 px, the
drawing trimmed and centred with the same margin on every icon);
time_*, meal_* -> assets/images/time/, assets/images/meal/.
"""
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
ART = ROOT / 'artifacts/basamak-art/icons'
IMG = ROOT / 'assets/images'


def fitted(src, size, margin=.06):
    im = Image.open(src).convert('RGBA')
    a = im.getchannel('A').point(lambda v: 0 if v < 24 else v)
    im.putalpha(a)
    im = im.crop(a.getbbox())
    inner = round(size * (1 - 2 * margin))
    k = inner / max(im.size)
    im = im.resize((max(1, round(im.width * k)), max(1, round(im.height * k))), Image.LANCZOS)
    out = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    # Standing on the bottom like the other card pictures.
    out.alpha_composite(im, ((size - im.width) // 2, size - round(size * margin) - im.height))
    return out


def save(im, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    im.save(path, 'WEBP', quality=85, method=6, alpha_quality=90)


def main():
    done = []
    for f in sorted(ART.glob('icon_G*.png')):
        gid = f.stem.split('_', 1)[1]
        save(fitted(f, 512), IMG / f'game_icons/{gid}.webp')
        done.append(gid)
    for f in sorted(ART.glob('time_*.png')):
        save(fitted(f, 512, 0), IMG / f'time/{f.stem[5:]}.webp')
    for f in sorted(ART.glob('meal_*.png')):
        save(fitted(f, 512), IMG / f'meal/{f.stem[5:]}.webp')
    print('icons', len(done))
    if len(sys.argv) > 1:
        sheet(done, Path(sys.argv[1]))


def sheet(gids, out):
    import json
    names = {g['id']: g['name']['tr'] for g in json.loads((ROOT / 'assets/content/games.json').read_text('utf-8'))}
    cols, cell = 10, 220
    rows = (len(gids) + cols - 1) // cols
    im = Image.new('RGB', (cols * cell, rows * (cell + 40)), (246, 241, 232))
    try:
        font = ImageFont.truetype(str(ROOT / 'assets/fonts/Nunito.ttf'), 20)
    except OSError:
        font = ImageFont.load_default()
    d = ImageDraw.Draw(im)
    for i, gid in enumerate(sorted(gids, key=lambda g: int(g[1:]))):
        x, y = i % cols * cell, i // cols * (cell + 40)
        d.rounded_rectangle((x + 6, y + 6, x + cell - 6, y + cell + 34), 18, fill=(255, 255, 255))
        icon = Image.open(IMG / f'game_icons/{gid}.webp').convert('RGBA').resize((cell - 30, cell - 30), Image.LANCZOS)
        im.paste(icon, (x + 15, y + 12), icon)
        label = names.get(gid, gid)
        w = d.textlength(label, font=font)
        d.text((x + (cell - w) / 2, y + cell - 10), label, fill=(40, 40, 60), font=font)
    im.save(out)
    print('sheet', out)


if __name__ == '__main__':
    main()
