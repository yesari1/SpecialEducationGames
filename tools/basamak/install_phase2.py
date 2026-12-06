"""Installs the Phase 2/3 pictures drawn by artifacts/basamak-art/runner.py.

    python -I tools/basamak/install_phase2.py

Game pictures: 1024 WebP like the others; theme covers and Play Park
tiles: 512 PNG. Ayşe's versions (<name>_girl) go beside Ali's. The ball in
the box pictures of "Kutunun Neresinde?" is put in place here.
"""
import sys
from pathlib import Path

from PIL import Image

sys.path.insert(0, str(Path(__file__).resolve().parent))
from install_art import clean, install  # noqa: E402

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'artifacts/basamak-art/out'
IMG = ROOT / 'assets/images'

MAP = {}
for n in ('hot cold full empty open closed big small long short fast slow soft hard many few').split():
    MAP[f'concept_{n}'] = f'concepts/{n}.webp'
for n in ('block ice globe marble').split():
    MAP[f'shape3d_{n}'] = f'shape3d/{n}.webp'
for n in ('eat drink sleep run wash read draw brush jump wave clap sit swim ride sing arms_up hands_head '
          'touch_nose stomp').split():
    MAP[f'act_{n}'] = f'actions/{n}.webp'
    MAP[f'act_{n}_girl'] = f'actions/{n}_girl.webp'
for n in ('left up_left down_left').split():
    MAP[f'gaze_{n}'] = f'gaze/{n}.webp'
    MAP[f'gaze_{n}_girl'] = f'gaze/{n}_girl.webp'
for n in ('happy sad angry scared surprised sleepy laughing calm').split():
    MAP[f'emoji_{n}'] = f'emoji/{n}.webp'
for n in ('cake_1 cake_3 cake_4 plate_2 sandwich_1 sandwich_2 sandwich_3 egg_1 egg_2 egg_3 butterfly_1 '
          'butterfly_2 butterfly_3').split():
    MAP[f'seq_{n}'] = f'seq/{n}.webp'
for n in ('kitchen bathroom bedroom living').split():
    MAP[f'room_{n}'] = f'room/{n}.webp'
for n in ('socket stove medicine matches iron knife').split():
    MAP[f'danger_{n}'] = f'danger/{n}.webp'
MAP['safe_ok'] = 'answer/yes.webp'
MAP['safe_no'] = 'answer/no.webp'
COVERS = {f'cover_{n}': f'assets/illustrations/themes/cover_{n}.png'
          for n in ('school', 'concepts', 'actions', 'money', 'letters')}
TILES = {f'tile_{n}': f'assets/illustrations/park/tile_{n}.png' for n in ('draw', 'busy', 'calm', 'mypuzzle')}


def tall_crate(crate, factor=2.4):
    """The crate on longer legs, so a ball fits under it."""
    a = crate.getchannel('A')
    widths = [sum(1 for x in range(crate.width) if a.getpixel((x, y)) > 128) for y in range(crate.height)]
    body = max(widths)
    legs = next(y for y in range(crate.height // 2, crate.height) if widths[y] < body * .6)
    top, bottom = crate.crop((0, 0, crate.width, legs)), crate.crop((0, legs, crate.width, crate.height))
    bottom = bottom.resize((crate.width, int(bottom.height * factor)), Image.LANCZOS)
    out = Image.new('RGBA', (crate.width, top.height + bottom.height), (0, 0, 0, 0))
    out.paste(bottom, (0, top.height))
    out.alpha_composite(top, (0, 0))
    return out, top.height


def front_lip(crate):
    """The row where the front wall's lip starts: below the dark inside of
    the open top, along the middle column of the crate."""
    x = crate.width // 2
    seen_dark = False
    for y in range(crate.height):
        r, g, b, a = crate.getpixel((x, y))
        if a < 200:
            continue
        dark = g < 140
        if dark:
            seen_dark = True
        elif seen_dark:
            return y
    raise ValueError('no lip')


def box_pictures():
    """The crate with the ball in, on, under and next to it (1024 WebP),
    all at the same scale and place."""
    S = 1024
    crate = clean(Image.open(OUT / 'box_crate.png'), 0)
    # Only the solid wood: the faint glow around it would leave gaps.
    crate = crate.crop(crate.getchannel('A').point(lambda v: 255 if v > 128 else 0).getbbox())
    crate, body = tall_crate(crate)
    ball = clean(Image.open(IMG / 'grow/ball.webp'), 0)
    ball = ball.crop(ball.getchannel('A').point(lambda v: 255 if v > 128 else 0).getbbox())
    cw = int(S * .5)
    k = cw / crate.width
    crate = crate.resize((cw, int(crate.height * k)), Image.LANCZOS)
    body = int(body * k)
    bw = int(S * .2)
    ball = ball.resize((bw, int(ball.height * bw / ball.width)), Image.LANCZOS)
    cx = (S - cw) // 2 - int(S * .08)
    cy = S - int(S * .1) - crate.height
    floor = cy + crate.height
    mid = cx + (cw - bw) // 2
    for name in ('in', 'on', 'under', 'next'):
        im = Image.new('RGBA', (S, S), (0, 0, 0, 0))
        if name == 'in':
            # The ball sits down in the box: it covers the dark inside and the
            # back rim, and only the front wall (from the lip down) hides its
            # lower half (Yunus, 6 Dec: drawn behind the inside it looked as
            # if it were behind the box).
            lip = cy + front_lip(crate)
            im.alpha_composite(crate, (cx, cy))
            top = lip - int(ball.height * .58)
            part = ball.crop((0, 0, ball.width, lip - top))
            im.alpha_composite(part, (mid, top))
        elif name == 'under':
            # Smaller, on the floor between the legs: the legs stand in front
            # of it, so it reads as under the box, not in front of it.
            small = ball.resize((int(bw * .78), int(ball.height * .78)), Image.LANCZOS)
            im.alpha_composite(small, (cx + (cw - small.width) // 2, floor - small.height))
            im.alpha_composite(crate, (cx, cy))
        elif name == 'on':
            im.alpha_composite(crate, (cx, cy))
            im.alpha_composite(ball, (mid, cy + int(body * .17) - ball.height))
        else:
            im.alpha_composite(crate, (cx, cy))
            im.alpha_composite(ball, (cx + cw + int(S * .06), floor - ball.height))
        im.save(IMG / f'concepts/box_{name}.webp', 'WEBP', quality=90, method=6)


if __name__ == '__main__':
    done = 0
    for src, dest in MAP.items():
        if (OUT / f'{src}.png').exists():
            install(OUT / f'{src}.png', IMG / dest, 1024, webp=True)
            done += 1
    for src, dest in {**COVERS, **TILES}.items():
        if (OUT / f'{src}.png').exists():
            install(OUT / f'{src}.png', ROOT / dest)
            done += 1
    (IMG / 'concepts').mkdir(parents=True, exist_ok=True)
    box_pictures()
    print('installed', done)
