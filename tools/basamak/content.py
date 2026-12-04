"""Content of the Basamak update (Dec 2026): new games, theme cards, extra
pictures and the voice lines they need. Idempotent: run it again after
pictures or rounds change.

    python -I tools/basamak/content.py

Writes assets/content/{games,themes,extra_items,pair_games}.json,
assets/content/items/food.json (food/drink tags), assets/config_defaults.json
(free cards of new themes) and tools/basamak/lines.json (the voice lines;
record the missing ones with tools/basamak/voice.py).

Turkish lines are written the way a Turkish parent says them to a child,
never translated from the English (Yunus, 8 Nov 2026).
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
C = ROOT / 'assets/content'


def load(path):
    return json.loads(Path(path).read_text(encoding='utf-8-sig'))


def save(path, data):
    Path(path).write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')


games = load(C / 'games.json')
themes = load(C / 'themes.json')
extra = load(C / 'extra_items.json')
pairs = load(C / 'pair_games.json')
config = load(ROOT / 'assets/config_defaults.json')
lines = []


def line(lang, path, text, kind='sentence'):
    lines.append({'path': path, 'lang': lang, 'text': text, 'kind': kind})
    return path


def say(stem, tr, en, kind='sentence'):
    """A line in both languages at assets/audio/<lang>/<stem>.mp3."""
    return {
        'tr': line('tr', f'assets/audio/tr/{stem}.mp3', tr, kind),
        'en': line('en', f'assets/audio/en/{stem}.mp3', en, kind),
    }


def game(gid, tr, en, template):
    entry = {'id': gid, 'name': {'tr': tr, 'en': en}, 'template': template, 'phase': 1}
    for i, g in enumerate(games):
        if g['id'] == gid:
            games[i] = entry
            return
    games.append(entry)


def theme(tid):
    return next(t for t in themes if t['id'] == tid)


def add_cards(tid, *ids):
    t = theme(tid)
    for gid in ids:
        if gid not in t['games']:
            t['games'].append(gid)


def extra_item(iid, tr, en, image, audio=None, tags=()):
    entry = {'id': iid, 'theme': 'extra', 'tier': 'easy', 'name': {'tr': tr, 'en': en},
             'images': [image] if image else [], 'audio': audio or {}, 'tags': list(tags)}
    for i, x in enumerate(extra):
        if x['id'] == iid:
            extra[i] = entry
            return
    extra.append(entry)


def exists(rel):
    return (ROOT / rel).exists()


# ------------------------------------------------------------- Phase 1 --

# Kart listeleri: mevcut şablonlar yeni temalarda.
add_cards('food', 'G04', 'G23')
add_cards('cleaning', 'G01', 'G15')
add_cards('clothes', 'G01', 'G14', 'G15')
add_cards('kitchen', 'G01', 'G15', 'G17')
add_cards('jobs', 'G01', 'G14')
add_cards('nature', 'G01', 'G14', 'G17')
add_cards('music', 'G14')

# Yiyecek mi, içecek mi? (G04 / G23 in food): every food without the drink
# tag is something we eat; the explanation after a right answer.
food_path = C / 'items/food.json'
food = load(food_path)
for item in food:
    tags = item['tags']
    if 'icecek' not in tags and 'yiyecek' not in tags:
        tags.insert(0, 'yiyecek')
save(food_path, food)
# "Evet, ekmeği yeriz." / "Yes, we eat bread." (written per food, so the
# Turkish suffix is right).
EAT = {
    'bread': ('ekmeği', 'bread'), 'egg': ('yumurtayı', 'eggs'), 'cheese': ('peyniri', 'cheese'),
    'yogurt': ('yoğurdu', 'yogurt'), 'cake': ('keki', 'cake'), 'ice_cream': ('dondurmayı', 'ice cream'),
    'pasta': ('makarnayı', 'pasta'), 'soup': ('çorbayı', 'soup'), 'rice': ('pilavı', 'rice'),
    'cookie': ('kurabiyeyi', 'cookies'), 'simit': ('simidi', 'simit'), 'honey': ('balı', 'honey'),
    'olive': ('zeytini', 'olives'), 'jam': ('reçeli', 'jam'), 'butter': ('tereyağını', 'butter'),
    'sandwich': ('sandviçi', 'sandwiches'), 'pizza': ('pizzayı', 'pizza'), 'meatball': ('köfteyi', 'meatballs'),
    'salad': ('salatayı', 'salad'), 'french_fries': ('patates kızartmasını', 'french fries'),
    'chocolate': ('çikolatayı', 'chocolate'), 'birthday_cake': ('pastayı', 'birthday cake'),
    'pancake': ('krebi', 'pancakes'), 'cereal': ('mısır gevreğini', 'cereal'), 'borek': ('böreği', 'börek'),
    'manti': ('mantıyı', 'mantı'), 'dolma': ('dolmayı', 'dolma'), 'lahmacun': ('lahmacunu', 'lahmacun'),
    'menemen': ('menemeni', 'menemen'), 'raisin': ('kuru üzümü', 'raisins'), 'hazelnut': ('fındığı', 'hazelnuts'),
    'walnut': ('cevizi', 'walnuts'), 'peanut': ('fıstığı', 'peanuts'), 'popcorn': ('patlamış mısırı', 'popcorn'),
    'sucuk': ('sucuğu', 'sucuk'), 'lentil': ('mercimeği', 'lentils'), 'pudding': ('pudingi', 'pudding'),
}
DRINK = {
    'milk': ('sütü', 'milk'), 'water': ('suyu', 'water'), 'juice': ('meyve suyunu', 'juice'),
    'ayran': ('ayranı', 'ayran'), 'lemonade': ('limonatayı', 'lemonade'),
}
for item in food:
    if not item['images']:
        continue
    slug = item['id'].split('.', 1)[1]
    drink = 'icecek' in item['tags']
    tr, en = (DRINK if drink else EAT)[slug]
    tag = 'icecek' if drink else 'yiyecek'
    line('tr', f'assets/audio/tr/explain/food_{slug}_{tag}.mp3',
         f'Evet, {tr} {"içeriz" if drink else "yeriz"}.')
    line('en', f'assets/audio/en/explain/food_{slug}_{tag}.mp3',
         f'Yes, we {"drink" if drink else "eat"} {en}.')

# G77 Emojisini Bul (Duygular): the face, then the matching emoji.
FEELINGS = ['happy', 'sad', 'angry', 'scared', 'surprised', 'sleepy', 'laughing', 'calm']
game('G77', 'Emojisini Bul', 'Find the Emoji', 'pair')
for f in FEELINGS:
    extra_item(f'emoji.{f}', '', '', f'assets/images/emoji/{f}.webp',
               {'tr': f'assets/audio/tr/emotions/{f}_selected.mp3',
                'en': f'assets/audio/en/emotions/{f}_selected.mp3'})
g77 = say('pairs/G77_find', 'Bu yüze uyan emojiyi bul.', 'Find the emoji that matches this face.')
pairs['G77'] = {
    'theme': 'emotions',
    'choicePool': [f'emoji.{f}' for f in FEELINGS],
    'rounds': [{'stimulus': f'emotions.{f}', 'target': f'emoji.{f}',
                'text': {'tr': 'Bu yüze uyan emojiyi bul.', 'en': 'Find the emoji that matches this face.'},
                'audio': g77} for f in FEELINGS],
}
add_cards('emotions', 'G77')

# G78 Birlikte Sayalım (Sayılar): count along, no wrong answers.
game('G78', 'Birlikte Sayalım', 'Count Together', 'count_along')
say('prompts/count_along', 'Hadi birlikte sayalım! Her birine dokun.', "Let's count together! Touch each one.")
add_cards('numbers', 'G78')

# ---------------------------------------------------------------- save --
save(C / 'games.json', games)
save(C / 'themes.json', themes)
save(C / 'extra_items.json', extra)
save(C / 'pair_games.json', pairs)
save(ROOT / 'assets/config_defaults.json', config)
seen = set()
unique = [l for l in lines if not (l['path'] in seen or seen.add(l['path']))]
save(ROOT / 'tools/basamak/lines.json', unique)
missing = [l for l in unique if not exists(l['path'])]
print('games', len(games), 'lines', len(unique), 'missing audio', len(missing),
      'chars', sum(len(l['text']) for l in missing))
