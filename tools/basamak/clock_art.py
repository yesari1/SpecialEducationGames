"""Clock pictures of "Para ve Saat" (Yunus, 6 Dec 2026), put together from a
drawn clock face and two drawn hands (artifacts/basamak-art/icons/clock_*.png,
SEG soft clay), so every time shown is exact.

    python -I tools/basamak/clock_art.py

Writes assets/images/clock/h<1-12>[_30].webp ("Saat Kaç?") and the Öğren
cards assets/images/money/{clock,hour_hand,minute_hand,clock_3,6,9,12}.webp.
"""
from pathlib import Path

from PIL import Image, ImageFilter

ROOT = Path(__file__).resolve().parents[2]
ART = ROOT / 'artifacts/basamak-art/icons'
IMG = ROOT / 'assets/images'
S = 1024


def clean(im):
    im = im.convert('RGBA')
    a = im.getchannel('A').point(lambda v: 0 if v < 40 else v)
    im.putalpha(a)
    return im.crop(a.getbbox())


def pivot(hand):
    """Centre of the round disc at the bottom end of a hand pointing up."""
    a = hand.getchannel('A')
    w, h = hand.size
    best, best_y = 0, h - 1
    for y in range(int(h * .55), h):
        xs = [x for x in range(w) if a.getpixel((x, y)) > 128]
        if xs and xs[-1] - xs[0] > best:
            best, best_y = xs[-1] - xs[0], y
            cx = (xs[0] + xs[-1]) / 2
    return cx, best_y


def placed(hand, length, angle, fade=1.0, glow=False):
    """The hand on an S x S canvas, its disc on the centre, its tip `length`
    px away, turned `angle` degrees clockwise from twelve."""
    px, py = pivot(hand)
    k = length / py  # from the disc centre to the tip
    hand = hand.resize((round(hand.width * k), round(hand.height * k)), Image.LANCZOS)
    px, py = px * k, py * k
    layer = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    layer.alpha_composite(hand, (round(S / 2 - px), round(S / 2 - py)))
    layer = layer.rotate(-angle, resample=Image.BICUBIC, center=(S / 2, S / 2))
    if fade < 1:
        layer.putalpha(layer.getchannel('A').point(lambda v: int(v * fade)))
    if glow:
        halo = Image.new('RGBA', (S, S), (255, 214, 90, 0))
        halo.putalpha(layer.getchannel('A').filter(ImageFilter.MaxFilter(41)).filter(ImageFilter.GaussianBlur(14))
                      .point(lambda v: int(min(255, int(v * 1.3)))))
        halo.alpha_composite(layer)
        layer = halo
    return layer


def clock(hour, minute, size, hour_look=None, minute_look=None):
    face = clean(Image.open(ART / 'clock_face.png'))
    face = face.resize((round(S * .94), round(S * .94 * face.height / face.width)), Image.LANCZOS)
    out = Image.new('RGBA', (S, S), (0, 0, 0, 0))
    out.alpha_composite(face, ((S - face.width) // 2, (S - face.height) // 2))
    r = face.width / 2 * .86  # inside the rim
    out.alpha_composite(placed(clean(Image.open(ART / 'clock_minute_hand.png')), r * .74, minute * 6,
                               **(minute_look or {})))
    out.alpha_composite(placed(clean(Image.open(ART / 'clock_hour_hand.png')), r * .55,
                               (hour % 12 + minute / 60) * 30, **(hour_look or {})))
    return out.resize((size, size), Image.LANCZOS)


def save(im, path):
    path.parent.mkdir(parents=True, exist_ok=True)
    im.save(path, 'WEBP', quality=85, method=6, alpha_quality=90)


def main():
    for h in range(1, 13):
        save(clock(h, 0, 512), IMG / f'clock/h{h}.webp')
        save(clock(h, 30, 512), IMG / f'clock/h{h}_30.webp')
    save(clock(10, 10, 768), IMG / 'money/clock.webp')
    save(clock(3, 0, 768, hour_look={'glow': True}, minute_look={'fade': .3}), IMG / 'money/hour_hand.webp')
    save(clock(3, 0, 768, hour_look={'fade': .3}, minute_look={'glow': True}), IMG / 'money/minute_hand.webp')
    for h in (3, 6, 9, 12):
        save(clock(h, 0, 768), IMG / f'money/clock_{h}.webp')
    print('clock pictures written')


if __name__ == '__main__':
    main()
