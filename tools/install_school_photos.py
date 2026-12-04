"""Install reviewed School & Toys photos and the drink/food additions with full provenance.

Inputs are numbered attempt folders (artifacts/school-photos-attempt-NN,
artifacts/drink-photos-attempt-NN) holding chosen.json (source metadata
captured at download: Pixabay or Wikimedia Commons), originals/ and outputs/
made by the cutout step (rembg mask or the upload's own alpha, alpha hardened
at threshold 140 + 1 px erode + 0.6 px blur) and tools/adapt_cutout_photo.py,
exported as WebP. Only the items listed in ACCEPTED are installed; each gets:
the WebP under assets/images/<theme>/, an imageProvenance entry on its catalog
item, an entry in real_photo_manifest.json and a section in REAL_PHOTOS.md.

    python -I tools/install_school_photos.py
then
    python -I tools/build_photo_bounds.py
"""
import hashlib
import json
import shutil
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
VERIFIED_ON = '2026-12-04'
PIXABAY_LICENSE_URL = 'https://pixabay.com/service/license-summary/'

# item id -> (attempt folder whose original/output was reviewed and accepted, short description).
ACCEPTED = {
    'school.ball': ('school-photos-attempt-03', 'A classic black-and-white stitched football.'),
    'school.doll': ('school-photos-attempt-03', 'A soft knitted doll.'),
    'school.teddy_bear': ('school-photos-attempt-03', 'A brown teddy bear.'),
    'school.toy_car': ('school-photos-attempt-03', 'A yellow toy pedal car.'),
    'school.blocks': ('school-photos-attempt-18', 'A tower of coloured wooden building blocks.'),
    'school.balloon': ('school-photos-attempt-09', 'A red balloon.'),
    'school.pencil': ('school-photos-attempt-03', 'A yellow wooden pencil (side without lettering).'),
    'school.book': ('school-photos-attempt-09', 'A blue hardcover book.'),
    'school.swing': ('school-photos-attempt-03', 'A wooden swing frame with a bench seat.'),
    'school.puzzle': ('school-photos-attempt-09', 'Five white jigsaw puzzle pieces.'),
    'school.kite': ('school-photos-attempt-03', 'A striped kite with its tail.'),
    'school.eraser': ('school-photos-attempt-03', 'A red and blue eraser.'),
    'school.sharpener': ('school-photos-attempt-03', 'A metal pencil sharpener.'),
    'school.notebook': ('school-photos-attempt-03', 'An open lined notebook.'),
    'school.scissors': ('school-photos-attempt-03', "Children's zigzag craft scissors."),
    'school.ruler': ('school-photos-attempt-12', 'A 30 cm steel ruler.'),
    'school.board': ('school-photos-attempt-14', 'A small slate board in a wooden frame.'),
    'school.jump_rope': ('school-photos-attempt-09', 'A skipping rope with wooden handles.'),
    'school.seesaw': ('school-photos-attempt-03', 'A log seesaw with handles.'),
    'school.sandbox': ('school-photos-attempt-13', 'A wooden-framed sandbox with sand and a few sand toys.'),
    'school.bucket_spade': ('school-photos-attempt-14', 'A blue sand bucket with two spades in it.'),
    'school.play_dough': ('school-photos-attempt-09', 'Coloured modelling clay bars with a modelling tool.'),
    'school.paintbrush': ('school-photos-attempt-03', 'A flat paintbrush.'),
    'school.whistle': ('school-photos-attempt-06', 'A pink plastic whistle.'),
    'school.watercolor': ('school-photos-attempt-13', 'A watercolour paint box with three brushes.'),
    'school.chalk': ('school-photos-attempt-17', 'A pile of coloured chalk sticks.'),
    'school.pencil_case': ('school-photos-attempt-07', 'A zipped polka-dot pencil case.'),
    'school.globe': ('school-photos-attempt-03', 'A world globe on a stand.'),
    'school.school_desk': ('school-photos-attempt-03', 'An old wooden school desk with its seat.'),
    'school.school_bell': ('school-photos-attempt-11', 'A brass hand bell with a strap handle.'),
    'school.computer': ('school-photos-attempt-03', 'An open laptop computer.'),
    'school.spinning_top': ('school-photos-attempt-03', 'A striped spinning top.'),
    'school.yoyo': ('school-photos-attempt-03', 'A striped yo-yo with its string.'),
    'school.marbles': ('school-photos-attempt-03', 'Five glass marbles.'),
    'school.toy_robot': ('school-photos-attempt-11', 'A white and blue toy robot.'),
    'school.dominoes': ('school-photos-attempt-03', 'Three domino tiles.'),
    'school.slide': ('school-photos-attempt-20', 'A metal playground slide with its ladder.'),
    'school.climbing_frame': ('school-photos-attempt-21', 'A free-standing playground climbing wall with climbing holds.'),
    'food.milk': ('drink-photos-attempt-09', 'A glass of milk.'),
    'food.water': ('drink-photos-attempt-10', 'A glass of water.'),
    'food.juice': ('drink-photos-attempt-05', 'A glass of orange juice with an orange and an orange wedge.'),
    'food.lemonade': ('drink-photos-attempt-06', 'A glass of lemonade with a lemon slice and a straw.'),
    'food.salad': ('drink-photos-attempt-06', 'A green salad with tomatoes and lemon.'),
    'food.meatball': ('drink-photos-attempt-06', 'Grilled meatballs (kofte).'),
    'food.chocolate': ('drink-photos-attempt-06', 'A milk chocolate bar.'),
    'food.sandwich': ('drink-photos-attempt-11', 'A filled sandwich roll.'),
    'food.ayran': ('drink-photos-attempt-02', 'A glass of homemade ayran in a traditional Turkish glass.'),
}

PROCESS = ('alpha hardened (threshold 140, 1 px erode, 0.6 px blur), original RGB retained; '
           'alpha-bound crop, aspect-preserving Lanczos resize to a 912 px maximum subject '
           'extent, centered 1024x1024 RGBA export and 4 px white outer outline '
           '(tools/adapt_cutout_photo.py), WebP export. No generative editing.')

LICENSE_URLS = {
    'CC0': 'https://creativecommons.org/publicdomain/zero/1.0/',
    'CC BY 2.0': 'https://creativecommons.org/licenses/by/2.0/',
    'CC BY 3.0': 'https://creativecommons.org/licenses/by/3.0/',
    'CC BY 4.0': 'https://creativecommons.org/licenses/by/4.0/',
    'CC BY-SA 2.0': 'https://creativecommons.org/licenses/by-sa/2.0/',
    'CC BY-SA 3.0': 'https://creativecommons.org/licenses/by-sa/3.0/',
    'CC BY-SA 4.0': 'https://creativecommons.org/licenses/by-sa/4.0/',
}


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def changes_text(desc, meta):
    p = meta.get('params', {})
    steps = []
    if p.get('crop'):
        steps.append('cropped to the one object')
    if p.get('inpaint'):
        steps.append('printed lettering and maker marks removed by OpenCV Telea inpainting (non-generative)')
    if p.get('rotate'):
        steps.append(f"rotated {p['rotate']} degrees")
    if meta['mask'] == 'existing alpha':
        mask = 'Existing transparent cutout of the source upload retained'
    else:
        mask = f"Foreground alpha with {meta['mask']}"
    extra = []
    comp = p.get('component', 'largest')
    if comp == 'largest':
        extra.append('largest region kept')
    elif comp.startswith('largestN:'):
        extra.append(f"largest {comp.split(':')[1]} regions kept")
    elif comp == 'big':
        extra.append('small stray regions removed')
    if p.get('pale'):
        extra.append('pale cast-shadow pixels removed')
    if p.get('clear'):
        extra.append(p.get('clearNote', 'an unwanted region removed from the mask'))
    if p.get('hull'):
        extra.append('mask closed to its convex outline')
    if p.get('fill'):
        extra.append('enclosed holes filled')
    lead = mask + (' (' + ', '.join(extra) + ')' if extra else '')
    joined = ', '.join(steps)
    pre = (joined[:1].upper() + joined[1:] + '; ') if steps else ''
    return f'{desc} {pre}{lead}; {PROCESS}'


def entry_for(item_id, attempt, desc):
    theme, slug = item_id.split('.', 1)
    folder = ROOT / 'artifacts' / attempt
    meta = json.loads((folder / 'chosen.json').read_text(encoding='utf-8'))[item_id]
    original = folder / 'originals' / meta['originalFile']
    output = folder / 'outputs' / f'{slug}_real.webp'
    target = ROOT / 'assets/images' / theme / f'{slug}_real.webp'
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(output, target)
    path = target.relative_to(ROOT).as_posix()
    if meta['source'] == 'pixabay':
        author = f"{meta['author']} (Pixabay)"
        license_name = 'Pixabay Content License'
        license_url = PIXABAY_LICENSE_URL
    else:
        author = (meta['author'] or 'Unknown (see source page)').removeprefix('Foto: ').strip()
        license_name = meta['license']
        license_url = LICENSE_URLS.get(license_name) or meta['licenseUrl'] or meta['page']
        if license_url.startswith('//'):
            license_url = 'https:' + license_url
        license_url = license_url.replace('http://', 'https://')
    entry = {
        'id': item_id,
        'path': path,
        'author': author,
        'source': meta['page'],
        'original': original.relative_to(ROOT).as_posix(),
        'originalSha256': sha(original),
        'license': license_name,
        'licenseUrl': license_url,
        'adaptationLicense': license_name,
        'changes': changes_text(desc, meta),
        'licenseVerified': True,
        'licenseVerifiedOn': VERIFIED_ON,
        'processing': ('rembg + ' if meta['mask'] != 'existing alpha' else '') + 'tools/adapt_cutout_photo.py',
        'whiteOutlinePixels': 4,
        'sha256': sha(target),
    }
    credit = (f"## {item_id}\n\nFile: `{path}`\nPhoto author: {author}\n"
              f"Source: {entry['source']}\n"
              f"Source and adaptation license: {license_name} - {license_url}\n"
              f"Original: `{entry['original']}` (SHA-256 `{entry['originalSha256']}`).\n"
              f"Adapted WebP SHA-256: `{entry['sha256']}`.\n"
              f"Changes: {entry['changes']}\n")
    return entry, credit


def load_items(path):
    raw = path.read_text(encoding='utf-8')
    newline = '\r\n' if '\r\n' in raw else '\n'
    return [*json.loads(raw)], newline


def save_items(path, items, newline):
    text = json.dumps(items, ensure_ascii=False, indent=2) + '\n'
    path.write_text(text.replace('\n', newline), encoding='utf-8', newline='')


def main():
    manifest_path = ROOT / 'assets/content/real_photo_manifest.json'
    manifest = json.loads(manifest_path.read_text(encoding='utf-8'))
    by_theme = {}
    for item_id in ACCEPTED:
        by_theme.setdefault(item_id.split('.', 1)[0], []).append(item_id)
    credits = []
    for theme, ids in by_theme.items():
        items_path = ROOT / 'assets/content/items' / f'{theme}.json'
        items, newline = load_items(items_path)
        index = {item['id']: item for item in items}
        for item_id in ids:
            attempt, desc = ACCEPTED[item_id]
            entry, credit = entry_for(item_id, attempt, desc)
            item = index[item_id]
            item['images'] = [entry['path']]
            item['imageProvenance'] = {entry['path']: entry}
            manifest['assets'] = [a for a in manifest['assets'] if a.get('path') != entry['path']] + [entry]
            credits.append(credit)
            print(item_id, entry['path'], entry['license'], entry['author'])
        save_items(items_path, items, newline)
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
    credits_path = ROOT / 'assets/content/REAL_PHOTOS.md'
    text = credits_path.read_text(encoding='utf-8')
    start, end = '\n<!-- school-drink-photos -->\n', '\n<!-- /school-drink-photos -->\n'
    if start in text and end in text:
        text = text[:text.index(start)] + text[text.index(end) + len(end):]
    block = start + '\n' + '\n'.join(credits) + end
    credits_path.write_text(text.rstrip('\n') + '\n' + block, encoding='utf-8', newline='\n')


if __name__ == '__main__':
    main()
