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


def provenance(iid, image, made='2026-12-04'):
    """Where a picture drawn for this update comes from (sha of the file)."""
    if not image or not exists(image):
        return {}
    import hashlib
    return {image: {'id': iid, 'path': image, 'kind': 'illustration', 'author': 'Yes Studio',
                    'source': 'ChatGPT image generation (Codex), SEG soft clay style',
                    'license': 'Created for this app', 'licenseVerified': False, 'createdOn': made,
                    'sha256': hashlib.sha256((ROOT / image).read_bytes()).hexdigest()}}


def card(theme_id, slug, tier, tr, en, which_tr, which_en, tags=(), image=None, word=True, en_said=None):
    """A card of a theme: its picture, name clip and "Hangisi ...?" clip."""
    iid = f'{theme_id}.{slug}'
    image = image or f'assets/images/{theme_id}/{slug}.webp'
    end_tr = '!' if word else '.'
    name = say(f'{theme_id}/{slug}_selected', tr + end_tr, (en_said or en) + '.', 'word' if word else 'sentence')
    which = say(f'{theme_id}/{slug}_which', which_tr, which_en)
    return {'id': iid, 'theme': theme_id, 'tier': tier, 'chapter': 1, 'tags': list(tags),
            'name': {'tr': tr, 'en': en}, 'images': [image] if exists(image) else [],
            'audio': name, 'sfx': None, 'whichAudio': which,
            'imageProvenance': provenance(iid, image)}


def new_theme(tid, tr, en, hero, palette, games_list):
    entry = {'id': tid, 'name': {'tr': tr, 'en': en}, 'palette': palette, 'hero': hero,
             'active': True, 'games': list(games_list)}
    for i, t in enumerate(themes):
        if t['id'] == tid:
            themes[i] = entry
            return
    themes.append(entry)


def has_image(iid):
    theme_id, slug = iid.split('.', 1)
    pool = extra if theme_id not in {t['id'] for t in themes} else load(C / f'items/{theme_id}.json')
    return any(x['id'] == iid and x['images'] for x in pool)


def tr_lower(text):
    return text.replace('İ', 'i').replace('I', 'ı').lower()


def soru(word):
    """The Turkish question particle that follows [word] (mı/mi/mu/mü)."""
    for ch in reversed(tr_lower(word)):
        if ch in 'aı':
            return 'mı'
        if ch in 'ei':
            return 'mi'
        if ch in 'ou':
            return 'mu'
        if ch in 'öü':
            return 'mü'
    return 'mi'


GIRL = {}  # the boy's clip or sentence -> the girl's (girl_variants.json)


def girl_line(boy_audio, tr_girl, en_girl):
    """The girl's version of a line that names Ali (Leo)."""
    for lang, text in (('tr', tr_girl), ('en', en_girl)):
        path = boy_audio[lang].replace('.mp3', '_girl.mp3')
        line(lang, path, text)
        GIRL[boy_audio[lang]] = path


# ------------------------------------------------------------- Phase 1 --

# Kart listeleri: mevcut şablonlar yeni temalarda.
add_cards('food', 'G04', 'G23')
add_cards('cleaning', 'G01', 'G15')
add_cards('clothes', 'G01', 'G14', 'G15')
add_cards('kitchen', 'G01', 'G15', 'G17')
add_cards('jobs', 'G01', 'G14')
add_cards('nature', 'G01', 'G14', 'G17')
add_cards('music', 'G14')

# Okul ve Oyuncaklar: on now that the clean photos are in.
t = theme('school')
t['active'] = True
t['games'] = ['G02', 'G01', 'G14', 'G15', 'G17', 'G33'] + [g for g in t['games'] if g not in
                                                          ('G02', 'G01', 'G14', 'G15', 'G17', 'G33')]
for key in ('school_G02', 'school_G01', 'school_G14'):
    if key not in config['freeGames']:
        config['freeGames'].append(key)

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
FEELING_NAMES = {x['id'].split('.', 1)[1]: x['name'] for x in load(C / 'items/emotions.json')}
for f in FEELINGS:
    # The names are for screen readers; the card shows only the emoji.
    name = FEELING_NAMES.get(f, {'tr': '', 'en': ''})
    extra_item(f'emoji.{f}', name['tr'], name['en'], f'assets/images/emoji/{f}.webp',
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

# ------------------------------------------------------------- Phase 2 --

def pair_round(stimulus, target, tr, en, audio, result_audio=None, **more):
    r = {'stimulus': stimulus, 'target': target, 'text': {'tr': tr, 'en': en}, 'audio': audio}
    if result_audio:
        r['resultAudio'] = result_audio
    r.update({k: v for k, v in more.items() if v})
    return r


def any_image(iid):
    if iid in NEW_ITEMS:
        return bool(NEW_ITEMS[iid]['images'])
    theme_id = iid.split('.', 1)[0]
    if theme_id in {t['id'] for t in themes} and (C / f'items/{theme_id}.json').exists():
        return any(x['id'] == iid and x['images'] for x in load(C / f'items/{theme_id}.json'))
    return any(x['id'] == iid and x['images'] for x in extra)


NEW_ITEMS = {}


def write_items(theme_id, items):
    for x in items:
        NEW_ITEMS[x['id']] = x
    save(C / f'items/{theme_id}.json', items)


# Kavramlar (concepts): one picture per word, pairs of opposites.
CONCEPTS = [
    # slug, tr, en, which tr, which en, opposite, genitive (for "...in tersi")
    ('hot', 'Sıcak', 'Hot', 'Hangisi sıcak?', 'Which one is hot?', 'cold', 'Sıcağın'),
    ('cold', 'Soğuk', 'Cold', 'Hangisi soğuk?', 'Which one is cold?', 'hot', 'Soğuğun'),
    ('full', 'Dolu', 'Full', 'Hangisi dolu?', 'Which one is full?', 'empty', 'Dolunun'),
    ('empty', 'Boş', 'Empty', 'Hangisi boş?', 'Which one is empty?', 'full', 'Boşun'),
    ('open', 'Açık', 'Open', 'Hangisi açık?', 'Which one is open?', 'closed', 'Açığın'),
    ('closed', 'Kapalı', 'Closed', 'Hangisi kapalı?', 'Which one is closed?', 'open', 'Kapalının'),
    ('big', 'Büyük', 'Big', 'Hangisi büyük?', 'Which one is big?', 'small', 'Büyüğün'),
    ('small', 'Küçük', 'Small', 'Hangisi küçük?', 'Which one is small?', 'big', 'Küçüğün'),
    ('long', 'Uzun', 'Long', 'Hangisi uzun?', 'Which one is long?', 'short', 'Uzunun'),
    ('short', 'Kısa', 'Short', 'Hangisi kısa?', 'Which one is short?', 'long', 'Kısanın'),
    ('fast', 'Hızlı', 'Fast', 'Hangisi hızlı?', 'Which one is fast?', 'slow', 'Hızlının'),
    ('slow', 'Yavaş', 'Slow', 'Hangisi yavaş?', 'Which one is slow?', 'fast', 'Yavaşın'),
    ('soft', 'Yumuşak', 'Soft', 'Hangisi yumuşak?', 'Which one is soft?', 'hard', 'Yumuşağın'),
    ('hard', 'Sert', 'Hard', 'Hangisi sert?', 'Which one is hard?', 'soft', 'Sertin'),
    ('many', 'Çok', 'Many', 'Hangisinde çok elma var?', 'Which one has many apples?', None, None),
    ('few', 'Az', 'Few', 'Hangisinde az elma var?', 'Which one has few apples?', None, None),
]
EASY_CONCEPTS = {'hot', 'cold', 'big', 'small', 'full', 'empty', 'open', 'closed'}
concept_items = [card('concepts', slug, 'easy' if slug in EASY_CONCEPTS else 'medium', tr, en, wtr, wen)
                 for slug, tr, en, wtr, wen, *_ in CONCEPTS]
write_items('concepts', concept_items)
new_theme('concepts', 'Kavramlar', 'Opposites', 'concepts.big',
          {'bg': '#F3F0FA', 'accent': '#8A7BD6', 'deep': '#6656B4'}, ['G02', 'G92', 'G93', 'G83'])
EN_OF = {slug: en.lower() for slug, _, en, *_ in CONCEPTS}
TR_OF = {slug: tr_lower(tr) for slug, tr, *_ in CONCEPTS}

# G92 Zıtları Bul: "Sıcağın tersi hangisi?"
game('G92', 'Zıtları Bul', 'Find the Opposite', 'pair')
rounds = []
for slug, tr, en, _, _, opp, gen in CONCEPTS:
    if not opp:
        continue
    q = say(f'pairs/G92_{slug}', f'{gen} tersi hangisi?', f'What is the opposite of {EN_OF[slug]}?')
    done = say(f'pairs/G92_{slug}_done', f'Evet, {tr_lower(gen)} tersi {TR_OF[opp]}.',
               f'Yes, the opposite of {EN_OF[slug]} is {EN_OF[opp]}.')
    rounds.append(pair_round(f'concepts.{slug}', f'concepts.{opp}', f'{gen} tersi hangisi?',
                             f'What is the opposite of {EN_OF[slug]}?', q, done, avoid=[f'concepts.{slug}']))
pairs['G92'] = {'theme': 'concepts', 'choicePool': [f'concepts.{c[0]}' for c in CONCEPTS if c[5]], 'rounds': rounds}

# G93 Nasıl Bir?: "Dondurma sıcak mı, soğuk mu?"
game('G93', 'Nasıl Bir?', 'What Is It Like?', 'pair')
LIKE = [
    ('food.ice_cream', 'cold', 'hot', 'Dondurma', 'ice cream'),
    ('food.soup', 'hot', 'cold', 'Çorba', 'soup'),
    ('nature.snow', 'cold', 'hot', 'Kar', 'snow'),
    ('nature.sun', 'hot', 'cold', 'Güneş', 'the sun'),
    ('animals.elephant', 'big', 'small', 'Fil', 'an elephant'),
    ('animals.mouse', 'small', 'big', 'Fare', 'a mouse'),
    ('animals.rabbit', 'fast', 'slow', 'Tavşan', 'a rabbit'),
    ('animals.turtle', 'slow', 'fast', 'Kaplumbağa', 'a turtle'),
    ('home.pillow', 'soft', 'hard', 'Yastık', 'a pillow'),
    ('animals.giraffe', 'long', 'short', 'Zürafanın boynu', "a giraffe's neck"),
]
rounds = []
for i, (stim, right, other, tr_name, en_name) in enumerate(LIKE, 1):
    a, b = sorted([right, other], key=lambda c: [x[0] for x in CONCEPTS].index(c))
    tr_q = f'{tr_name} {TR_OF[a]} {soru(TR_OF[a])}, {TR_OF[b]} {soru(TR_OF[b])}?'
    en_subject = en_name
    en_q = f'Is {en_subject} {EN_OF[a]} or {EN_OF[b]}?'
    q = say(f'pairs/G93_{i}', tr_q, en_q)
    done = say(f'pairs/G93_{i}_done', f'Evet, {tr_lower(tr_name[0]) + tr_name[1:]} {TR_OF[right]}.',
               f'Yes, {en_subject} is {EN_OF[right]}.')
    rounds.append(pair_round(stim, f'concepts.{right}', tr_q, en_q, q, done,
                             choices=[f'concepts.{right}', f'concepts.{other}']))
pairs['G93'] = {'theme': 'concepts', 'rounds': rounds}

# G83 Kutunun Neresinde?: the ball in, on, under, next to the box.
game('G83', 'Kutunun Neresinde?', 'Where Is the Ball?', 'pair')
PLACES = [
    ('in', 'İçinde', 'In', 'Hangisinde top kutunun içinde?', 'Which one shows the ball in the box?',
     'Evet, top kutunun içinde.', 'Yes, the ball is in the box.'),
    ('on', 'Üstünde', 'On', 'Hangisinde top kutunun üstünde?', 'Which one shows the ball on the box?',
     'Evet, top kutunun üstünde.', 'Yes, the ball is on the box.'),
    ('under', 'Altında', 'Under', 'Hangisinde top kutunun altında?', 'Which one shows the ball under the box?',
     'Evet, top kutunun altında.', 'Yes, the ball is under the box.'),
    ('next', 'Yanında', 'Next to', 'Hangisinde top kutunun yanında?', 'Which one shows the ball next to the box?',
     'Evet, top kutunun yanında.', 'Yes, the ball is next to the box.'),
]
rounds = []
for slug, tr, en, qtr, qen, dtr, den in PLACES:
    image = f'assets/images/concepts/box_{slug}.webp'
    extra_item(f'place_box.{slug}', tr, en, image,
               say(f'concepts/box_{slug}_selected', tr + '!', en + '.', 'word'))
    q = say(f'pairs/G83_{slug}', qtr, qen)
    done = say(f'pairs/G83_{slug}_done', dtr, den)
    rounds.append(pair_round(None, f'place_box.{slug}', qtr, qen, q, done,
                             choices=[f'place_box.{p[0]}' for p in PLACES]))
pairs['G83'] = {'theme': 'concepts', 'rounds': rounds}

# Evet / Hayır answers (G81) and Güvenli mi? (G87): the same two signs.
extra_item('answer.yes', 'Evet', 'Yes', 'assets/images/answer/yes.webp',
           say('answer/yes', 'Evet!', 'Yes.', 'word'))
extra_item('answer.no', 'Hayır', 'No', 'assets/images/answer/no.webp',
           say('answer/no', 'Hayır!', 'No.', 'word'))

# G81 Evet mi Hayır mı?: "Bu bir kedi mi?" Each card is asked about itself
# (yes) and about a clearly different card of the theme (no).
game('G81', 'Evet mi Hayır mı?', 'Yes or No?', 'pair')
YES_NO = {
    'animals': ['cat', 'dog', 'bird', 'fish', 'rabbit', 'cow', 'horse', 'sheep', 'elephant', 'lion', 'duck', 'monkey'],
    'produce': ['apple', 'banana', 'strawberry', 'grape', 'watermelon', 'pear', 'carrot', 'tomato', 'potato',
                'cucumber', 'lemon', 'cherry'],
    'vehicles': ['car', 'bus', 'truck', 'train', 'airplane', 'ship', 'bicycle', 'motorcycle', 'ambulance',
                 'helicopter', 'tractor', 'fire_truck'],
    'colors': ['red', 'blue', 'yellow', 'green', 'purple', 'orange', 'pink', 'brown'],
}


def a_an(word):
    return ('an ' if word[0].lower() in 'aeiou' else 'a ') + word


G81 = []
for theme_id, slugs in YES_NO.items():
    cards = {x['id']: x for x in load(C / f'items/{theme_id}.json')}
    colour = theme_id == 'colors'
    asked = {}
    for slug in slugs:
        x = cards[f'{theme_id}.{slug}']
        tr, en = tr_lower(x['name']['tr']), x['name']['en'].lower()
        if colour:
            q = (f'Bu {tr} {soru(tr)}?', f'Is this {en}?')
            res = (f'Bu {tr}.', f'This is {en}.')
        else:
            q = (f'Bu bir {tr} {soru(tr)}?', f'Is this {a_an(en)}?')
            res = (f'Bu bir {tr}.', f'This is {a_an(en)}.')
        asked[slug] = (q, say(f'pairs/G81_{theme_id}_{slug}', *q), say(f'pairs/G81_{theme_id}_{slug}_is', *res))
    half = len(slugs) // 2
    for i, slug in enumerate(slugs):
        other = slugs[(i + half) % len(slugs)]
        (qtr, qen), qa, res = asked[slug]
        G81.append(pair_round(f'{theme_id}.{slug}', 'answer.yes', qtr, qen, qa, res,
                              choices=['answer.yes', 'answer.no'], theme=theme_id))
        (otr, oen), oa, _ = asked[other]
        G81.append(pair_round(f'{theme_id}.{slug}', 'answer.no', otr, oen, oa, res,
                              choices=['answer.yes', 'answer.no'], theme=theme_id))
pairs['G81'] = {'theme': 'animals', 'rounds': G81}

# G82 Önce Hangisi? (Kıyafetler, Mutfak, Doğa): the steps of one thing; the
# first one is right, then the sentence that tells the order.
game('G82', 'Önce Hangisi?', 'What Comes First?', 'pair')
FIRST_Q = ('Önce hangisi olur?', 'Which one comes first?')
first_q = say('pairs/G82_first', *FIRST_Q)
SEQ_ART = {  # extra card -> picture
    'seq.cake_1': 'assets/images/seq/cake_1.webp', 'seq.cake_3': 'assets/images/seq/cake_3.webp',
    'seq.cake_4': 'assets/images/seq/cake_4.webp', 'seq.plate_2': 'assets/images/seq/plate_2.webp',
    'seq.sandwich_1': 'assets/images/seq/sandwich_1.webp', 'seq.sandwich_2': 'assets/images/seq/sandwich_2.webp',
    'seq.sandwich_3': 'assets/images/seq/sandwich_3.webp', 'seq.egg_1': 'assets/images/seq/egg_1.webp',
    'seq.egg_2': 'assets/images/seq/egg_2.webp', 'seq.egg_3': 'assets/images/seq/egg_3.webp',
    'seq.butterfly_1': 'assets/images/seq/butterfly_1.webp', 'seq.butterfly_2': 'assets/images/seq/butterfly_2.webp',
    'seq.butterfly_3': 'assets/images/seq/butterfly_3.webp',
    'seq.grow_1': 'assets/images/play/grow_1.webp', 'seq.grow_2': 'assets/images/play/grow_2.webp',
}
for who in ('boy', 'girl'):
    for step in ('winter_2', 'winter_3', 'park_2', 'park_3', 'park_4', 'rain_1', 'rain_2', 'sleep_2', 'sleep_3',
                 'sport_2', 'sport_3'):
        path = f'assets/images/wear/{who}_{step}.webp'
        if exists(path):
            SEQ_ART[f'seq.{who}_{step}'] = path
SEQ_NAMES = {  # for screen readers
    'cake_1': ('Kek malzemeleri', 'Cake ingredients'), 'cake_3': ('Fırındaki kek', 'Cake in the oven'),
    'cake_4': ('Kek', 'Cake'), 'plate_2': ('Tabağı yıkıyoruz', 'Washing the plate'),
    'sandwich_1': ('Ekmek', 'Bread'), 'sandwich_2': ('Domatesli ekmek', 'Bread with tomato'),
    'sandwich_3': ('Sandviç', 'Sandwich'), 'egg_1': ('Yumurta', 'Egg'), 'egg_2': ('Civciv', 'Chick'),
    'egg_3': ('Tavuk', 'Hen'), 'butterfly_1': ('Tırtıl', 'Caterpillar'), 'butterfly_2': ('Koza', 'Cocoon'),
    'butterfly_3': ('Kelebek', 'Butterfly'), 'grow_1': ('Tohum', 'Seed'), 'grow_2': ('Filiz', 'Shoot'),
    'winter_2': ('Pantolon', 'Trousers'), 'winter_3': ('Mont', 'Coat'), 'rain_1': ('Tişört', 'T-shirt'),
    'rain_2': ('Yağmurluk', 'Raincoat'), 'sleep_2': ('Pijama', 'Pyjamas'), 'sleep_3': ('Terlik', 'Slippers'),
    'sport_2': ('Eşofman', 'Tracksuit'), 'sport_3': ('Ayakkabı', 'Shoes'),
    'boy_park_2': ('Şort', 'Shorts'), 'boy_park_3': ('Çorap', 'Socks'), 'boy_park_4': ('Ayakkabı', 'Shoes'),
    'girl_park_2': ('Çorap', 'Socks'), 'girl_park_3': ('Ayakkabı', 'Shoes'), 'girl_park_4': ('Şapka', 'Hat'),
}
for iid, image in SEQ_ART.items():
    slug = iid.split('.', 1)[1]
    tr, en = SEQ_NAMES.get(slug) or SEQ_NAMES.get(slug.split('_', 1)[1], ('', ''))
    extra_item(iid, tr, en, image)
SEQUENCES = [
    # theme, who, steps (first is right), tr, en
    ('clothes', 'boy', ['winter_2', 'winter_3'], 'Evet, önce pantolonu giyeriz, sonra montu.',
     'Yes, first the trousers, then the coat.'),
    ('clothes', 'girl', ['winter_2', 'winter_3'], 'Evet, önce pantolonu giyeriz, sonra montu.',
     'Yes, first the trousers, then the coat.'),
    ('clothes', 'boy', ['park_3', 'park_4'], 'Evet, önce çorabı giyeriz, sonra ayakkabıyı.',
     'Yes, first the socks, then the shoes.'),
    ('clothes', 'girl', ['park_2', 'park_3'], 'Evet, önce çorabı giyeriz, sonra ayakkabıyı.',
     'Yes, first the socks, then the shoes.'),
    ('clothes', 'boy', ['sport_2', 'sport_3'], 'Evet, önce eşofmanı giyeriz, sonra ayakkabıyı.',
     'Yes, first the tracksuit, then the shoes.'),
    ('clothes', 'boy', ['rain_1', 'rain_2'], 'Evet, önce tişörtü giyeriz, sonra yağmurluğu.',
     'Yes, first the T-shirt, then the raincoat.'),
    ('clothes', 'girl', ['rain_1', 'rain_2'], 'Evet, önce tişörtü giyeriz, sonra yağmurluğu.',
     'Yes, first the T-shirt, then the raincoat.'),
    ('clothes', 'boy', ['sleep_2', 'sleep_3'], 'Evet, önce pijamayı giyeriz, sonra terlikleri.',
     'Yes, first the pyjamas, then the slippers.'),
    ('clothes', 'girl', ['sleep_2', 'sleep_3'], 'Evet, önce pijamayı giyeriz, sonra terlikleri.',
     'Yes, first the pyjamas, then the slippers.'),
    ('kitchen', None, ['seq.cake_1', 'seq.cake_3', 'seq.cake_4'],
     'Evet, önce malzemeleri hazırlarız. Sonra fırında pişiririz, kek olur.',
     'Yes, first we get everything ready. Then we bake it, and we have a cake.'),
    ('kitchen', None, ['seq.sandwich_1', 'seq.sandwich_2', 'seq.sandwich_3'],
     'Evet, önce ekmek. Sonra üstüne domates koyarız, en son kapatırız.',
     'Yes, first the bread. Then tomato on top, and last we close it.'),
    ('kitchen', None, ['put.dirty_plate', 'seq.plate_2', 'put.clean_plate'],
     'Evet, önce tabak kirli. Sonra yıkarız, tertemiz olur.',
     'Yes, first the plate is dirty. Then we wash it, and it is clean.'),
    ('nature', None, ['seq.egg_1', 'seq.egg_2', 'seq.egg_3'],
     'Evet, önce yumurta. Sonra civciv çıkar, büyüyünce tavuk olur.',
     'Yes, first the egg. Then a chick comes out and grows into a hen.'),
    ('nature', None, ['seq.butterfly_1', 'seq.butterfly_2', 'seq.butterfly_3'],
     'Evet, önce tırtıl. Sonra koza olur, en son kelebek.',
     'Yes, first the caterpillar. Then a cocoon, and at last a butterfly.'),
    ('nature', None, ['seq.grow_1', 'seq.grow_2'],
     'Evet, önce tohumu ekeriz, sonra filiz çıkar.',
     'Yes, first we plant the seed, then a little shoot comes up.'),
]
rounds = []
said = {}
for n, (theme_id, who, steps, tr, en) in enumerate(SEQUENCES, 1):
    cards = [s if '.' in s else f'seq.{who}_{s}' for s in steps]
    if not all(c in SEQ_ART or c.startswith('put.') for c in cards):
        continue
    # Ali's and Ayşe's rounds of one order share the sentence.
    done = said.get(tr) or said.setdefault(tr, say(f'pairs/G82_{n}_done', tr, en))
    rounds.append(pair_round(None, cards[0], *FIRST_Q, first_q, done, choices=cards, theme=theme_id, who=who))
pairs['G82'] = {'theme': 'kitchen', 'rounds': rounds}

# G86 Odalara Yerleştir (Evimiz): "Yatak hangi odada olur?"
game('G86', 'Odalara Yerleştir', 'Which Room?', 'pair')
ROOMS = {
    'kitchen': ('Mutfak', 'Kitchen', 'mutfakta', 'the kitchen'),
    'bathroom': ('Banyo', 'Bathroom', 'banyoda', 'the bathroom'),
    'bedroom': ('Yatak odası', 'Bedroom', 'yatak odasında', 'the bedroom'),
    'living': ('Salon', 'Living room', 'salonda', 'the living room'),
}
for slug, (tr, en, _, _) in ROOMS.items():
    extra_item(f'room.{slug}', tr, en, f'assets/images/room/{slug}.webp',
               say(f'home/room_{slug}_selected', tr + '!', en + '.', 'word'))
IN_ROOM = [
    ('bed', 'bedroom'), ('pillow', 'bedroom'), ('blanket', 'bedroom'), ('wardrobe', 'bedroom'),
    ('sofa', 'living'), ('television', 'living'),
    ('fridge', 'kitchen'), ('oven', 'kitchen'), ('stove', 'kitchen'), ('pot', 'kitchen'), ('teapot', 'kitchen'),
    ('toothbrush', 'bathroom'), ('towel', 'bathroom'), ('bathtub', 'bathroom'), ('toilet', 'bathroom'),
    ('washing_machine', 'bathroom'),
]
home_cards = {x['id']: x for x in load(C / 'items/home.json')}
rounds = []
for slug, room in IN_ROOM:
    x = home_cards[f'home.{slug}']
    tr, en = x['name']['tr'], x['name']['en'].lower()
    qtr, qen = f'{tr} hangi odada olur?', f'Which room does the {en} go in?'
    q = say(f'pairs/G86_{slug}', qtr, qen)
    sep = ',' if room == 'bedroom' and slug == 'bed' else ''
    done = say(f'pairs/G86_{slug}_done', f'Evet, {tr_lower(tr)}{sep} {ROOMS[room][2]} olur.',
               f'Yes, the {en} goes in {ROOMS[room][3]}.')
    rounds.append(pair_round(f'home.{slug}', f'room.{room}', qtr, qen, q, done))
pairs['G86'] = {'theme': 'home', 'look': 'drop', 'choicePool': [f'room.{r}' for r in ROOMS], 'rounds': rounds}

# G87 Güvenli mi? (Evimiz): "Bununla oynayabilir miyiz?" Yes or no.
game('G87', 'Güvenli mi?', 'Is It Safe?', 'pair')
DANGER = [
    ('socket', 'Priz', 'Socket', 'Hayır! Prize asla dokunmayız.', 'No! We never touch a socket.'),
    ('stove', 'Ocak', 'Stove', 'Hayır! Ocak sıcaktır, eli yakar.', 'No! The stove is hot. It can burn us.'),
    ('medicine', 'İlaç', 'Medicine', 'Hayır! İlacı sadece büyükler verir.', 'No! Only a grown-up gives us medicine.'),
    ('matches', 'Kibrit', 'Matches', 'Hayır! Kibritle oynamayız.', 'No! We never play with matches.'),
    ('iron', 'Ütü', 'Iron', 'Hayır! Ütü sıcaktır, eli yakar.', 'No! The iron is hot. It can burn us.'),
    ('knife', 'Bıçak', 'Knife', 'Hayır! Bıçak keskindir, eli keser.', 'No! A knife is sharp. It can cut us.'),
]
SAFE = [
    ('animals.cat', 'Evet, kediyi yavaşça sevebiliriz.', 'Yes, we can gently pet the cat.'),
    ('home.pillow', 'Evet, yastıkla oynayabiliriz.', 'Yes, we can play with a pillow.'),
    ('produce.apple', 'Evet, elmayı yiyebiliriz.', 'Yes, we can eat an apple.'),
    ('school.ball', 'Evet, topla oynayabiliriz.', 'Yes, we can play with a ball.'),
    ('school.teddy_bear', 'Evet, ayıcıkla oynayabiliriz.', 'Yes, we can play with a teddy bear.'),
    ('school.blocks', 'Evet, bloklarla oynayabiliriz.', 'Yes, we can play with blocks.'),
]
SAFE_Q = ('Buna dokunabilir miyiz?', 'Can we touch this?')
safe_q = say('pairs/G87_ask', *SAFE_Q)
rounds = []
for slug, tr, en, dtr, den in DANGER:
    extra_item(f'danger.{slug}', tr, en, f'assets/images/danger/{slug}.webp')
    rounds.append(pair_round(f'danger.{slug}', 'answer.no', *SAFE_Q, safe_q, say(f'pairs/G87_{slug}_done', dtr, den)))
for iid, dtr, den in SAFE:
    if any_image(iid):
        slug = iid.replace('.', '_')
        rounds.append(pair_round(iid, 'answer.yes', *SAFE_Q, safe_q, say(f'pairs/G87_{slug}_done', dtr, den)))
pairs['G87'] = {'theme': 'home', 'look': 'drop', 'choicePool': ['answer.yes', 'answer.no'], 'rounds': rounds}

# G90 Küp mü Küre mi? (Şekiller)
game('G90', 'Küp mü Küre mi?', 'Cube or Sphere?', 'pair')
SOLID_Q = ('Bu küp mü, küre mi?', 'Is it a cube or a sphere?')
solid_q = say('pairs/G90_ask', *SOLID_Q)
SOLIDS = [
    ('shape3d.block', 'Oyun bloğu', 'Toy block', 'cube', 'Evet, oyun bloğu bir küp.', 'Yes, the toy block is a cube.'),
    ('shape3d.ice', 'Buz küpü', 'Ice cube', 'cube', 'Evet, buz küpü de bir küp.', 'Yes, an ice cube is a cube too.'),
    ('shape3d.globe', 'Dünya küresi', 'Globe', 'sphere', 'Evet, dünya küresi bir küre.', 'Yes, a globe is a sphere.'),
    ('shape3d.marble', 'Bilye', 'Marble', 'sphere', 'Evet, bilye bir küre.', 'Yes, a marble is a sphere.'),
    ('school.ball', None, None, 'sphere', 'Evet, top bir küre.', 'Yes, a ball is a sphere.'),
    ('produce.orange', None, None, 'sphere', 'Evet, portakal küre gibi yuvarlak.', 'Yes, an orange is round like a sphere.'),
]
rounds = []
for iid, tr, en, solid, dtr, den in SOLIDS:
    if tr:
        extra_item(iid, tr, en, f'assets/images/shape3d/{iid.split(".")[1]}.webp')
    elif not any_image(iid):
        continue
    rounds.append(pair_round(iid, f'shapes.{solid}', *SOLID_Q, solid_q,
                             say(f'pairs/G90_{iid.replace(".", "_")}_done', dtr, den)))
pairs['G90'] = {'theme': 'shapes', 'look': 'drop', 'choicePool': ['shapes.cube', 'shapes.sphere'], 'rounds': rounds}

# Ne Yapıyor? (actions): Ali does it; Ayşe's pictures are edits of his.
ACTIONS = [
    # slug, tier, tr, en, which tr, which en
    ('eat', 'easy', 'Yemek yiyor', 'Eating', 'Hangisi yemek yiyor?', 'Who is eating?'),
    ('drink', 'easy', 'Su içiyor', 'Drinking', 'Hangisi su içiyor?', 'Who is drinking?'),
    ('sleep', 'easy', 'Uyuyor', 'Sleeping', 'Hangisi uyuyor?', 'Who is sleeping?'),
    ('run', 'easy', 'Koşuyor', 'Running', 'Hangisi koşuyor?', 'Who is running?'),
    ('wash', 'easy', 'Elini yıkıyor', 'Washing hands', 'Hangisi elini yıkıyor?', 'Who is washing hands?'),
    ('brush', 'easy', 'Dişini fırçalıyor', 'Brushing teeth', 'Hangisi dişini fırçalıyor?', 'Who is brushing teeth?'),
    ('jump', 'easy', 'Zıplıyor', 'Jumping', 'Hangisi zıplıyor?', 'Who is jumping?'),
    ('sit', 'easy', 'Oturuyor', 'Sitting', 'Hangisi oturuyor?', 'Who is sitting?'),
    ('wave', 'medium', 'El sallıyor', 'Waving', 'Hangisi el sallıyor?', 'Who is waving?'),
    ('clap', 'medium', 'El çırpıyor', 'Clapping', 'Hangisi el çırpıyor?', 'Who is clapping?'),
    ('read', 'medium', 'Kitap okuyor', 'Reading', 'Hangisi kitap okuyor?', 'Who is reading?'),
    ('draw', 'medium', 'Resim yapıyor', 'Drawing', 'Hangisi resim yapıyor?', 'Who is drawing?'),
    ('swim', 'medium', 'Yüzüyor', 'Swimming', 'Hangisi yüzüyor?', 'Who is swimming?'),
    ('ride', 'medium', 'Bisiklet sürüyor', 'Riding a bike', 'Hangisi bisiklet sürüyor?', 'Who is riding a bike?'),
    ('sing', 'medium', 'Şarkı söylüyor', 'Singing', 'Hangisi şarkı söylüyor?', 'Who is singing?'),
    ('arms_up', 'hard', 'Kollarını kaldırıyor', 'Arms up', '', '', ),
    ('hands_head', 'hard', 'Ellerini başına koyuyor', 'Hands on head', '', ''),
    ('touch_nose', 'hard', 'Burnuna dokunuyor', 'Touching nose', '', ''),
    ('stomp', 'hard', 'Ayağını yere vuruyor', 'Stamping', '', ''),
]
action_items = []
for slug, tier, tr, en, wtr, wen in ACTIONS:
    one_word = ' ' not in tr
    if wtr:
        x = card('actions', slug, tier, tr, en, wtr, wen, word=one_word)
    else:
        x = card('actions', slug, tier, tr, en, 'x', 'x', tags=['only_imitate'], word=one_word)
        lines.pop()
        lines.pop()
        x['whichAudio'] = {}
    action_items.append(x)
    if x['images']:
        GIRL[x['images'][0]] = x['images'][0].replace('.webp', '_girl.webp')
write_items('actions', action_items)
new_theme('actions', 'Ne Yapıyor?', 'What Are They Doing?', 'actions.run',
          {'bg': '#EEF6FB', 'accent': '#4D9DD6', 'deep': '#2F7AB0'}, ['G02', 'G01', 'G85', 'G94'])

# G85 Sen de Yap: the movement, then "Hadi, sen de yap."
game('G85', 'Sen de Yap', 'Copy Me', 'imitate')
MOVES = {
    'wave': ('El salla! Hadi, sen de yap.', 'Wave hello! Now you do it.'),
    'clap': ('Ellerini çırp! Hadi, sen de yap.', 'Clap your hands! Now you do it.'),
    'arms_up': ('Kollarını kaldır! Hadi, sen de yap.', 'Arms up high! Now you do it.'),
    'hands_head': ('Ellerini başına koy! Hadi, sen de yap.', 'Hands on your head! Now you do it.'),
    'touch_nose': ('Burnuna dokun! Hadi, sen de yap.', 'Touch your nose! Now you do it.'),
    'stomp': ('Ayağını yere vur! Hadi, sen de yap.', 'Stamp your foot! Now you do it.'),
    'jump': ('Zıpla! Hadi, sen de yap.', 'Jump! Now you do it.'),
}
for slug, (tr, en) in MOVES.items():
    say(f'actions/{slug}_imitate', tr, en)

# G94 Neyle Yapıyor?: "Ali dişlerini neyle fırçalıyor?"
game('G94', 'Neyle Yapıyor?', 'What Do They Use?', 'pair')
WITH = [
    ('eat', 'kitchen.spoon', 'Ali yemeğini neyle yiyor?', 'Ayşe yemeğini neyle yiyor?',
     'What is Leo eating with?', 'What is Mia eating with?', 'Evet, kaşıkla yiyor.', 'Yes, with a spoon.'),
    ('drink', 'kitchen.glass', 'Ali suyunu neyle içiyor?', 'Ayşe suyunu neyle içiyor?',
     'What is Leo drinking from?', 'What is Mia drinking from?', 'Evet, bardakla içiyor.', 'Yes, from a glass.'),
    ('brush', 'cleaning.toothbrush', 'Ali dişlerini neyle fırçalıyor?', 'Ayşe dişlerini neyle fırçalıyor?',
     'What is Leo brushing his teeth with?', 'What is Mia brushing her teeth with?',
     'Evet, diş fırçasıyla fırçalıyor.', 'Yes, with a toothbrush.'),
    ('wash', 'cleaning.soap', 'Ali ellerini neyle yıkıyor?', 'Ayşe ellerini neyle yıkıyor?',
     'What is Leo washing his hands with?', 'What is Mia washing her hands with?',
     'Evet, sabunla yıkıyor.', 'Yes, with soap.'),
    ('ride', 'vehicles.bicycle', 'Ali neye biniyor?', 'Ayşe neye biniyor?',
     'What is Leo riding?', 'What is Mia riding?', 'Evet, bisiklete biniyor.', 'Yes, a bike.'),
    ('sleep', 'home.bed', 'Ali nerede uyuyor?', 'Ayşe nerede uyuyor?',
     'Where is Leo sleeping?', 'Where is Mia sleeping?', 'Evet, yatağında uyuyor.', 'Yes, in bed.'),
    ('read', 'school.book', 'Ali ne okuyor?', 'Ayşe ne okuyor?',
     'What is Leo reading?', 'What is Mia reading?', 'Evet, kitap okuyor.', 'Yes, a book.'),
    ('draw', 'school.crayon', 'Ali neyle resim yapıyor?', 'Ayşe neyle resim yapıyor?',
     'What is Leo drawing with?', 'What is Mia drawing with?', 'Evet, boya kalemiyle çiziyor.', 'Yes, with a crayon.'),
]
rounds = []
for slug, target, tr, trg, en, eng, dtr, den in WITH:
    if not any_image(target):
        continue
    q = say(f'pairs/G94_{slug}', tr, en)
    girl_line(q, trg, eng)
    GIRL[tr], GIRL[en] = trg, eng
    rounds.append(pair_round(f'actions.{slug}', target, tr, en, q, say(f'pairs/G94_{slug}_done', dtr, den)))
pairs['G94'] = {'theme': 'actions', 'choicePool': [r['target'] for r in rounds], 'rounds': rounds}

# G84 Nereye Bakıyor? (Duygular) and the clips of the other new templates.
game('G84', 'Nereye Bakıyor?', 'Where Is He Looking?', 'gaze')
GIRL['Where Is He Looking?'] = 'Where Is She Looking?'
for i, look in enumerate(('up_left', 'left', 'down_left')):
    GIRL[f'assets/images/gaze/{look}.webp'] = f'assets/images/gaze/{look}_girl.webp'
say('prompts/gaze_boy', 'Ali neye bakıyor?', 'What is Leo looking at?')
say('prompts/gaze_girl', 'Ayşe neye bakıyor?', 'What is Mia looking at?')
game('G79', 'Eşini Bul', 'Memory', 'memory')
say('prompts/memory', 'Eşini bul!', 'Find the pairs!')
game('G80', 'Diğer Yarısı Nerede?', 'Find the Other Half', 'halves')
say('prompts/halves', 'Diğer yarısı hangisi?', 'Where is the other half?')
game('G88', 'Çizgiyi Takip Et', 'Follow the Line', 'trace')
say('prompts/trace_line', 'Parmağınla çizginin üstünden geç.', 'Trace the line with your finger.')
game('G89', 'Rakamı Çiz', 'Draw the Number', 'trace')
say('prompts/trace_digit', 'Parmağınla rakamın üstünden geç.', 'Trace the number with your finger.')
game('G91', 'Büyükten Küçüğe', 'Biggest to Smallest', 'size_order')
say('prompts/size_order', 'Büyükten küçüğe sırala.', 'Put them in order, biggest to smallest.')

# Cards of the themes (Phase 2).
add_cards('animals', 'G79', 'G80', 'G81')
add_cards('produce', 'G79', 'G80', 'G81')
add_cards('vehicles', 'G79', 'G80', 'G81')
add_cards('home', 'G80', 'G86', 'G87')
add_cards('school', 'G79')
add_cards('clothes', 'G82')
add_cards('kitchen', 'G82')
add_cards('nature', 'G82')
add_cards('colors', 'G81')
add_cards('shapes', 'G79', 'G90', 'G88')
add_cards('numbers', 'G89', 'G91')
add_cards('emotions', 'G84')

# Free cards of the new themes: Öğren and two more (Yunus: 3 per theme).
for key in ('concepts_G02', 'concepts_G92', 'concepts_G93', 'actions_G02', 'actions_G01', 'actions_G85'):
    if key not in config['freeGames']:
        config['freeGames'].append(key)

# The girl's counterparts.
variants_path = C / 'girl_variants.json'
variants = load(variants_path)
variants.update(GIRL)
save(variants_path, dict(sorted(variants.items())))

# ------------------------------------------------------------- Phase 3 --

# Para ve Saat: example money (tools/basamak/money_art.py) and the clock.
MONEY = [
    # slug, tag, tier, tr, en
    ('coin_1tl', 'coin', 'easy', '1 lira', '1 lira'),
    ('coin_50kr', 'coin', 'easy', '50 kuruş', '50 kuruş'),
    ('coin_25kr', 'coin', 'medium', '25 kuruş', '25 kuruş'),
    ('coin_10kr', 'coin', 'medium', '10 kuruş', '10 kuruş'),
    ('coin_5kr', 'coin', 'hard', '5 kuruş', '5 kuruş'),
    ('coin_1kr', 'coin', 'hard', '1 kuruş', '1 kuruş'),
    ('note_5', 'note', 'easy', '5 lira', '5 lira'),
    ('note_10', 'note', 'easy', '10 lira', '10 lira'),
    ('note_20', 'note', 'easy', '20 lira', '20 lira'),
    ('note_50', 'note', 'medium', '50 lira', '50 lira'),
    ('note_100', 'note', 'medium', '100 lira', '100 lira'),
    ('note_200', 'note', 'medium', '200 lira', '200 lira'),
]
VALUE = {'coin_1tl': 100, 'coin_50kr': 50, 'coin_25kr': 25, 'coin_10kr': 10, 'coin_5kr': 5, 'coin_1kr': 1,
         'note_5': 500, 'note_10': 1000, 'note_20': 2000, 'note_50': 5000, 'note_100': 10000, 'note_200': 20000}
money_items = []
# The English voice stumbles over digits before "lira" and over "kuruş":
# it reads the words instead (the card still shows the number).
EN_SAID = {'1': 'One', '5': 'Five', '10': 'Ten', '20': 'Twenty', '25': 'Twenty-five', '50': 'Fifty',
           '100': 'A hundred', '200': 'Two hundred'}


def en_words(en):
    number, unit = en.split(' ', 1)
    return f"{EN_SAID[number]} {'kurush' if unit == 'kuruş' else unit}"


for slug, tag, tier, tr, en in MONEY:
    said = en_words(en)
    x = card('money', slug, tier, tr, en, f'{tr} hangisi?', f'Which one is {said[0].lower() + said[1:]}?',
             tags=[tag], word=False, en_said=said)
    x['imageProvenance'] = {}
    if x['images']:
        x['imageProvenance'] = {x['images'][0]: {
            'id': x['id'], 'path': x['images'][0], 'kind': 'illustration', 'author': 'Yes Studio',
            'source': 'Drawn with code (tools/basamak/money_art.py): a simple example, marked ÖRNEK, '
                      'no portrait or security marks', 'license': 'Created for this app',
            'licenseVerified': True, 'createdOn': '2026-12-04'}}
    money_items.append(x)
write_items('money', money_items)
new_theme('money', 'Para ve Saat', 'Money and Time', 'money.coin_1tl',
          {'bg': '#FBF6E9', 'accent': '#D9A23A', 'deep': '#A97716'}, ['G02', 'G95', 'G96', 'G97', 'G98'])
game('G95', 'Paraları Tanıyalım', 'Coins', 'money_coin')
game('G96', 'Kâğıt Paralar', 'Banknotes', 'money_note')

# G97 Hangisi Daha Çok?
game('G97', 'Hangisi Daha Çok?', 'Which Is More?', 'pair')
MORE_Q = ('Hangisi daha çok para?', 'Which one is more money?')
more_q = say('pairs/G97_ask', *MORE_Q)
names = {slug: (tr, en) for slug, _, _, tr, en in MONEY}


def ablative(tr):
    return tr + ('dan' if tr.endswith('lira') else 'tan')


rounds = []
for big, small in [('note_20', 'note_10'), ('note_50', 'note_5'), ('note_100', 'note_20'), ('note_200', 'note_50'),
                   ('note_10', 'note_5'), ('coin_1tl', 'coin_25kr'), ('coin_50kr', 'coin_10kr'),
                   ('note_5', 'coin_1tl')]:
    (btr, ben), (str_, sen) = names[big], names[small]
    done = say(f'pairs/G97_{big}_{small}', f'Evet, {btr}, {ablative(str_)} daha çok.', f'Yes, {ben} is more than {sen}.')
    rounds.append(pair_round(None, f'money.{big}', *MORE_Q, more_q, done, choices=[f'money.{big}', f'money.{small}']))
pairs['G97'] = {'theme': 'money', 'rounds': rounds}

# G98 Saati Kuralım: "Saati üçe kur."
game('G98', 'Saati Kuralım', 'Set the Clock', 'clock')
TO_HOUR = ['bire', 'ikiye', 'üçe', 'dörde', 'beşe', 'altıya', 'yediye', 'sekize', 'dokuza', 'ona', 'on bire', 'on ikiye']
EN_HOUR = ['one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'eleven', 'twelve']
for h in range(1, 13):
    say(f'prompts/clock_{h}', f'Saati {TO_HOUR[h - 1]} kur.', f"Set the clock to {EN_HOUR[h - 1]} o'clock.")

# Saat (Yunus, 6 Dec 2026: one clock game was not enough and Öğren did not
# teach the clock). Clock pictures are put together by
# tools/basamak/clock_art.py from a drawn face and two drawn hands, so every
# time is exact.
HOUR_TR = ['bir', 'iki', 'üç', 'dört', 'beş', 'altı', 'yedi', 'sekiz', 'dokuz', 'on', 'on bir', 'on iki']
AT_TR = ['birde', 'ikide', 'üçte', 'dörtte', 'beşte', 'altıda', 'yedide', 'sekizde', 'dokuzda', 'onda', 'on birde',
         'on ikide']

# Öğren: the clock, its two hands and four full hours, in the money cards.
CLOCK_CARDS = [
    # slug, tr name, en name, tr said, en said, which tr, which en
    ('clock', 'Saat', 'Clock', 'Saat. Saatin kaç olduğunu gösterir.', 'A clock. It shows us the time.',
     'Saat hangisi?', 'Which one is the clock?'),
    ('hour_hand', 'Akrep', 'Hour hand', 'Akrep. Kısa kol saati gösterir.', 'The hour hand. The short hand shows the hour.',
     'Akrep hangisi?', 'Which one is the hour hand?'),
    ('minute_hand', 'Yelkovan', 'Minute hand', 'Yelkovan. Uzun kol dakikayı gösterir.',
     'The minute hand. The long hand shows the minutes.', 'Yelkovan hangisi?', 'Which one is the minute hand?'),
]
for h in (3, 6, 9):
    CLOCK_CARDS.append((f'clock_{h}', f'Saat {HOUR_TR[h - 1]}', f"{EN_HOUR[h - 1].capitalize()} o'clock",
                        f'Saat {HOUR_TR[h - 1]}. Akrep {AT_TR[h - 1]}, yelkovan on ikide.',
                        f"{EN_HOUR[h - 1].capitalize()} o'clock. The short hand points to {EN_HOUR[h - 1]}, "
                        f'the long hand to twelve.',
                        f'Saat {HOUR_TR[h - 1]} hangisi?', f"Which one says {EN_HOUR[h - 1]} o'clock?"))
CLOCK_CARDS.append(('clock_12', 'Saat on iki', "Twelve o'clock", 'Saat on iki. Akrep de yelkovan da on ikide.',
                    "Twelve o'clock. Both hands point to twelve.", 'Saat on iki hangisi?',
                    "Which one says twelve o'clock?"))
for slug, tr, en, said_tr, said_en, which_tr, which_en in CLOCK_CARDS:
    image = f'assets/images/money/{slug}.webp'
    money_items.append({
        'id': f'money.{slug}', 'theme': 'money', 'tier': 'easy', 'chapter': 1, 'tags': ['clock'],
        'name': {'tr': tr, 'en': en}, 'images': [image] if exists(image) else [],
        'audio': say(f'money/{slug}_selected', said_tr, said_en), 'sfx': None,
        'whichAudio': say(f'money/{slug}_which', which_tr, which_en),
        'imageProvenance': provenance(f'money.{slug}', image, '2026-12-06')})
# Öğren shows the first 5 / 10 cards of this list: money and clock take turns,
# so the clock is taught on every level.
FIRST = ['coin_1tl', 'clock', 'note_5', 'hour_hand', 'minute_hand', 'coin_50kr', 'clock_3', 'note_10', 'clock_6',
         'note_20', 'clock_9', 'clock_12']
rank = {f'money.{x}': i for i, x in enumerate(FIRST)}
money_items.sort(key=lambda x: rank.get(x['id'], len(FIRST)))
write_items('money', money_items)

# G102 Saat Kaç?: "Hangisinde saat üç?" Full hours; half past only when
# four clocks are offered (the harder steps).
game('G102', 'Saat Kaç?', 'What Time Is It?', 'pair')
rounds = []
full_pool = []
for h in range(1, 13):
    n_tr, n_en = HOUR_TR[h - 1], EN_HOUR[h - 1]
    for half in (False, True):
        iid = f'clock.h{h}' + ('_30' if half else '')
        image = f'assets/images/clock/h{h}' + ('_30' if half else '') + '.webp'
        tr = f'Saat {n_tr} buçuk' if half else f'Saat {n_tr}'
        en = f'Half past {n_en}' if half else f"{n_en.capitalize()} o'clock"
        extra_item(iid, tr, en, image if exists(image) else None,
                   say(f'clock/h{h}' + ('_30' if half else ''), tr + '.', en + '.'), tags=['clock'])
        ask = (f'Hangisinde saat {n_tr} buçuk?', f'Which clock says half past {n_en}?') if half else \
              (f'Hangisinde saat {n_tr}?', f"Which clock says {n_en} o'clock?")
        audio = say(f'pairs/G102_h{h}' + ('_30' if half else ''), *ask)
        if half:
            other = lambda k: (h + k - 1) % 12 + 1  # noqa: E731
            rounds.append(pair_round(None, iid, *ask, audio, choices=[
                iid, f'clock.h{h}', f'clock.h{other(6)}_30', f'clock.h{other(3)}'], minChoices=4))
        else:
            full_pool.append(iid)
            rounds.append(pair_round(None, iid, *ask, audio))
pairs['G102'] = {'theme': 'money', 'choicePool': full_pool, 'rounds': rounds}

# G103 Ne Zaman Yaparız?: a daily thing and the time of day it happens.
game('G103', 'Ne Zaman Yaparız?', 'When Do We Do It?', 'pair')
TIMES = [('morning', 'Sabah', 'Morning'), ('noon', 'Öğlen', 'Midday'), ('evening', 'Akşam', 'Evening'),
         ('night', 'Gece', 'Night')]
for slug, tr, en in TIMES:
    image = f'assets/images/time/{slug}.webp'
    extra_item(f'time.{slug}', tr, en, image if exists(image) else None, say(f'time/{slug}', tr + '!', en + '.', 'word'))
MEALS = [('breakfast', 'Kahvaltı', 'Breakfast'), ('lunch', 'Öğle yemeği', 'Lunch'), ('dinner', 'Akşam yemeği', 'Dinner')]
for slug, tr, en in MEALS:
    image = f'assets/images/meal/{slug}.webp'
    extra_item(f'meal.{slug}', tr, en, image if exists(image) else None,
               say(f'meal/{slug}', tr + ('!' if ' ' not in tr else '.'), en + '.', 'word' if ' ' not in tr else 'sentence'))
WHEN = [
    # stimulus, time, question tr, en, answer tr, en
    ('meal.breakfast', 'morning', 'Kahvaltıyı ne zaman yaparız?', 'When do we have breakfast?',
     'Sabah kahvaltı yaparız.', 'We have breakfast in the morning.'),
    ('meal.lunch', 'noon', 'Öğle yemeğini ne zaman yeriz?', 'When do we have lunch?',
     'Öğlen öğle yemeği yeriz.', 'We have lunch at midday.'),
    ('meal.dinner', 'evening', 'Akşam yemeğini ne zaman yeriz?', 'When do we have dinner?',
     'Akşam yemeğini akşam yeriz.', 'We have dinner in the evening.'),
    ('actions.sleep', 'night', 'Ne zaman uyuruz?', 'When do we go to sleep?', 'Gece uyuruz.', 'We sleep at night.'),
    ('nature.moon', 'night', 'Ay ile yıldızları ne zaman görürüz?', 'When do we see the moon and the stars?',
     'Ay ile yıldızları gece görürüz.', 'We see the moon and the stars at night.'),
]
rounds = []
for stimulus, slug, q_tr, q_en, a_tr, a_en in WHEN:
    key = stimulus.split('.', 1)[1]
    rounds.append(pair_round(stimulus, f'time.{slug}', q_tr, q_en, say(f'pairs/G103_{key}', q_tr, q_en),
                             say(f'pairs/G103_{key}_done', a_tr, a_en)))
pairs['G103'] = {'theme': 'money', 'choicePool': [f'time.{s}' for s, _, _ in TIMES], 'rounds': rounds}
add_cards('money', 'G102', 'G103')

# Harfler: the alphabet of the app's language (Turkish 29, English 26).
LETTERS = [
    # slug, TR letter, TR said, EN letter (None: Turkish only), tier
    ('a', 'A', 'A', 'A', 'easy'), ('b', 'B', 'Be', 'B', 'easy'), ('c', 'C', 'Ce', 'C', 'medium'),
    ('cc', 'Ç', 'Çe', None, 'medium'), ('d', 'D', 'De', 'D', 'easy'), ('e', 'E', 'E', 'E', 'easy'),
    ('f', 'F', 'Fe', 'F', 'medium'), ('g', 'G', 'Ge', 'G', 'medium'), ('gg', 'Ğ', 'Yumuşak ge', None, 'hard'),
    ('h', 'H', 'He', 'H', 'medium'), ('ii', 'I', 'I', None, 'medium'), ('i', 'İ', 'İ', 'I', 'easy'),
    ('j', 'J', 'Je', 'J', 'hard'), ('k', 'K', 'Ke', 'K', 'easy'), ('l', 'L', 'Le', 'L', 'medium'),
    ('m', 'M', 'Me', 'M', 'easy'), ('n', 'N', 'Ne', 'N', 'medium'), ('o', 'O', 'O', 'O', 'easy'),
    ('oo', 'Ö', 'Ö', None, 'medium'), ('p', 'P', 'Pe', 'P', 'medium'), ('r', 'R', 'Re', 'R', 'medium'),
    ('s', 'S', 'Se', 'S', 'medium'), ('ss', 'Ş', 'Şe', None, 'medium'), ('t', 'T', 'Te', 'T', 'medium'),
    ('u', 'U', 'U', 'U', 'easy'), ('uu', 'Ü', 'Ü', None, 'medium'), ('v', 'V', 'Ve', 'V', 'hard'),
    ('y', 'Y', 'Ye', 'Y', 'medium'), ('z', 'Z', 'Ze', 'Z', 'medium'),
    ('q', None, None, 'Q', 'hard'), ('w', None, None, 'W', 'hard'), ('x', None, None, 'X', 'hard'),
]
letter_items = []
for slug, tr, tr_said, en, tier in LETTERS:
    iid = f'letters.{slug}'
    audio, which = {}, {}
    if tr:
        # A letter's name alone was misheard ("Be!" -> "Ve"); with "harfi" it is clear.
        audio['tr'] = line('tr', f'assets/audio/tr/letters/{slug}_selected.mp3', f'{tr_said} harfi.')
        which['tr'] = line('tr', f'assets/audio/tr/letters/{slug}_which.mp3', f'{tr_said} harfi hangisi?')
    if en:
        audio['en'] = line('en', f'assets/audio/en/letters/{slug}_selected.mp3', f'The letter {en}.')
        which['en'] = line('en', f'assets/audio/en/letters/{slug}_which.mp3', f'Which one is the letter {en}?')
    tags = [] if tr and en else ['only_tr' if tr else 'only_en']
    letter_items.append({'id': iid, 'theme': 'letters', 'tier': tier, 'chapter': 1, 'tags': tags,
                         'name': {'tr': tr or en, 'en': en or tr}, 'images': [], 'audio': audio, 'sfx': None,
                         'whichAudio': which})
write_items('letters', letter_items)
t = theme('letters')
t['active'] = True
for gid in ('G02', 'G99', 'G100', 'G101'):
    if gid not in t['games']:
        t['games'].append(gid)
game('G99', 'Harfi Bul', 'Find the Letter', 'identify')
game('G100', 'Harfi Çiz', 'Draw the Letter', 'trace')
game('G101', 'Kelimeyi Diz', 'Build the Word', 'word_build')
say('prompts/trace_letter', 'Parmağınla harfin üstünden geç.', 'Trace the letter with your finger.')
say('prompts/word_build', 'Harfleri sırayla diz.', 'Put the letters in order.')

for key in ('money_G02', 'money_G95', 'money_G96', 'letters_G02', 'letters_G99', 'letters_G100'):
    if key not in config['freeGames']:
        config['freeGames'].append(key)

# Oyun Parkı, Sakin Köşe: the first breaths are said.
say('prompts/breathe_in', 'Derin bir nefes al.', 'Breathe in slowly.')
say('prompts/breathe_out', 'Şimdi yavaşça ver.', 'Now breathe out slowly.')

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
