"""Draws the example money of "Para ve Saat" (Basamak update, Dec 2026).

    python -I tools/basamak/money_art.py

Coins and notes are simple drawings, not copies: no portraits, no
signatures, no security marks, a different size and look from the real
ones and "ÖRNEK" on every one (TCMB: a picture of money must not be
mistaken for the real thing). Only the value and the main colour are kept,
so a child learns to tell them apart. Writes
assets/images/money/{coin_*,note_*}.webp (512 square, transparent).
"""
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / 'assets/images/money'
FONT = str(ROOT / 'assets/fonts/Nunito.ttf')
S = 1024  # drawn at twice the size, saved at 512


def font(size, weight=900):
    f = ImageFont.truetype(FONT, size)
    try:
        f.set_variation_by_axes([weight])
    except Exception:
        pass
    return f


def shadow(im, radius=18, offset=(0, 14), alpha=70):
    a = im.getchannel('A').filter(ImageFilter.GaussianBlur(radius))
    sh = Image.new('RGBA', im.size, (60, 40, 20, 0))
    sh.putalpha(a.point(lambda v: v * alpha // 255))
    base = Image.new('RGBA', im.size, (0, 0, 0, 0))
    base.alpha_composite(sh, offset)
    base.alpha_composite(im)
    return base


def shade(im, box, light, dark):
    """A soft top-left light over the shape (the clay look)."""
    w, h = im.size
    grad = Image.new('RGBA', (w, h))
    d = ImageDraw.Draw(grad)
    x0, y0, x1, y1 = box
    for i in range(y1 - y0):
        t = i / max(1, y1 - y0)
        c = tuple(int(light[k] * (1 - t) + dark[k] * t) for k in range(3))
        d.line([(x0, y0 + i), (x1, y0 + i)], fill=c + (255,))
    mask = im.getchannel('A')
    out = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    out.paste(grad, (0, 0), mask)
    return out


def centred(d, xy, text, f, fill):
    l, t, r, b = d.textbbox((0, 0), text, font=f)
    d.text((xy[0] - (r - l) / 2 - l, xy[1] - (b - t) / 2 - t), text, font=f, fill=fill)


def sample(d, xy, angle_img, colour):
    """The small "ÖRNEK" mark."""
    centred(d, xy, 'ÖRNEK', font(54, 800), colour)


def mix(a, b, t):
    return tuple(int(a[i] * (1 - t) + b[i] * t) for i in range(3))


def coin(name, value, unit, metal, size):
    """[metal]: 'gold', 'silver' or 'both' (a silver middle in a gold ring)."""
    gold = ((255, 214, 120), (205, 150, 48))
    silver = ((236, 238, 242), (166, 172, 184))
    outer = silver if metal == 'silver' else gold
    im = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    r = int(S * .42 * size)
    c = S // 2
    d = ImageDraw.Draw(im)
    d.ellipse([c - r, c - r, c + r, c + r], fill=(255, 255, 255, 255))
    im = shade(im, (c - r, c - r, c + r, c + r), *outer)
    d = ImageDraw.Draw(im)
    rim = int(r * .1)
    d.ellipse([c - r + rim, c - r + rim, c + r - rim, c + r - rim],
              outline=mix(outer[1], (255, 255, 255), .35) + (255,), width=max(6, rim // 2))
    if metal == 'both':
        inner = Image.new('RGBA', (S, S), (0, 0, 0, 0))
        ri = int(r * .68)
        ImageDraw.Draw(inner).ellipse([c - ri, c - ri, c + ri, c + ri], fill=(255, 255, 255, 255))
        inner = shade(inner, (c - ri, c - ri, c + ri, c + ri), *silver)
        im.alpha_composite(inner)
        d = ImageDraw.Draw(im)
    ink = mix(outer[1] if metal != 'both' else silver[1], (60, 40, 20), .55) + (255,)
    if metal == 'both':  # everything inside the silver middle
        centred(d, (c, c - r * .14), str(value), font(int(r * .6)), ink)
        centred(d, (c, c + r * .3), unit, font(int(r * .15), 800), ink)
        centred(d, (c, c + r * .5), 'ÖRNEK', font(int(r * .09), 800), ink)
    else:
        centred(d, (c, c - r * .12), str(value), font(int(r * (.78 if value < 10 else .62))), ink)
        centred(d, (c, c + r * .42), unit, font(int(r * .2), 800), ink)
        centred(d, (c, c + r * .7), 'ÖRNEK', font(int(r * .12), 800), ink)
    im = shadow(im)
    im.resize((512, 512), Image.LANCZOS).save(OUT / f'{name}.webp', 'WEBP', quality=92, method=6)


def note(name, value, colour):
    im = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    w, h = int(S * .86), int(S * .46)
    x0, y0 = (S - w) // 2, (S - h) // 2
    d = ImageDraw.Draw(im)
    d.rounded_rectangle([x0, y0, x0 + w, y0 + h], radius=46, fill=(255, 255, 255, 255))
    light = mix(colour, (255, 255, 255), .45)
    im = shade(im, (x0, y0, x0 + w, y0 + h), light, colour)
    d = ImageDraw.Draw(im)
    inset = 34
    d.rounded_rectangle([x0 + inset, y0 + inset, x0 + w - inset, y0 + h - inset], radius=28,
                        outline=mix(colour, (255, 255, 255), .7) + (255,), width=8)
    # A plain round sun mark instead of a portrait.
    cx, cy, rr = x0 + w * .74, y0 + h * .48, h * .26
    d.ellipse([cx - rr, cy - rr, cx + rr, cy + rr], fill=mix(colour, (255, 255, 255), .55) + (255,))
    ink = mix(colour, (30, 20, 30), .55) + (255,)
    size = {1: .52, 2: .52, 3: .38}[len(str(value))]
    centred(d, (x0 + w * .3, y0 + h * .44), str(value), font(int(h * size)), (255, 255, 255, 255))
    centred(d, (x0 + w * .3, y0 + h * .78), 'LİRA', font(int(h * .13), 800), (255, 255, 255, 255))
    centred(d, (cx, cy), 'ÖRNEK', font(int(h * .1), 800), ink)
    im = shadow(im)
    im.resize((512, 512), Image.LANCZOS).save(OUT / f'{name}.webp', 'WEBP', quality=92, method=6)


COINS = [('coin_1kr', 1, 'KURUŞ', 'gold', .62), ('coin_5kr', 5, 'KURUŞ', 'gold', .7),
         ('coin_10kr', 10, 'KURUŞ', 'gold', .76), ('coin_25kr', 25, 'KURUŞ', 'gold', .82),
         ('coin_50kr', 50, 'KURUŞ', 'silver', .9), ('coin_1tl', 1, 'LİRA', 'both', 1.0)]
NOTES = [('note_5', 5, (142, 104, 150)), ('note_10', 10, (214, 84, 84)), ('note_20', 20, (82, 164, 104)),
         ('note_50', 50, (236, 140, 60)), ('note_100', 100, (70, 132, 206)), ('note_200', 200, (196, 110, 170))]

if __name__ == '__main__':
    OUT.mkdir(parents=True, exist_ok=True)
    for args in COINS:
        coin(*args)
    for args in NOTES:
        note(*args)
    print('money pictures:', len(COINS) + len(NOTES))
