"""Trial takes of Turkish letter names (Yunus, 4 Dec 2026: "Fe" is said too
fast, it should be drawn out). Writes artifacts/basamak-art/letter-takes/.

    python -I tools/basamak/letter_takes.py [letter-slug ...]
"""
import json
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import voice as V  # noqa: E402

OUT = V.ROOT / 'artifacts/basamak-art/letter-takes'
# slug: (spoken name, drawn-out spelling)
NAMES = [('a', 'A'), ('b', 'Be'), ('c', 'Ce'), ('cc', 'Çe'), ('d', 'De'), ('e', 'E'), ('f', 'Fe'), ('g', 'Ge'),
         ('gg', 'Yumuşak ge'), ('h', 'He'), ('ii', 'I'), ('i', 'İ'), ('j', 'Je'), ('k', 'Ke'), ('l', 'Le'), ('m', 'Me'),
         ('n', 'Ne'), ('o', 'O'), ('oo', 'Ö'), ('p', 'Pe'), ('r', 'Re'), ('s', 'Se'), ('ss', 'Şe'), ('t', 'Te'),
         ('u', 'U'), ('uu', 'Ü'), ('v', 'Ve'), ('y', 'Ye'), ('z', 'Ze')]


def long(name):
    """The name with its last vowel drawn out: Fe -> Feee, I -> Iıı."""
    last = name[-1]
    return name + {'I': 'ı', 'İ': 'i'}.get(last, last.lower())


LETTERS = {slug: (name, long(name)) for slug, name in NAMES}
STYLES = {
    # Second round (Yunus, 4 Dec 21:31): a little less drawn out ("Hee", "He..").
    'v4_az_uzun': ('eleven_v4', 0.9, lambda n, l: l),
    'v4_az_duraklı': ('eleven_v4', 0.9, lambda n, l: n + '..'),
}


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    only = sys.argv[1:] or list(LETTERS)
    takes = OUT / 'takes.json'
    done = json.loads(takes.read_text(encoding='utf-8')) if takes.exists() else []
    for slug in only:
        name, long = LETTERS[slug]
        for style, (model, speed, say) in STYLES.items():
            spoken = say(name, long)
            for kind, text in (('which', f'{spoken} harfi hangisi?'), ('selected', f'{spoken} harfi.')):
                V.SETTINGS['speed'] = speed
                audio = V.tts(text, {'voice_id': V.IREM, 'model_id': model, 'language_code': 'tr'})
                path = OUT / f'{slug}_{kind}_{style}.mp3'
                path.write_bytes(audio)
                heard = V.stt.stt(path, 'tr', os.environ['ELEVENLABS_API_KEY'])
                done = [d for d in done if Path(d['path']).name != path.name]
                done.append({'path': str(path.relative_to(V.ROOT)).replace('\\', '/'), 'text': text,
                             'style': style, 'model': model, 'speed': speed, 'heard': heard})
                print(path.name, text, '->', heard, flush=True)
    (OUT / 'takes.json').write_text(json.dumps(done, ensure_ascii=False, indent=1), encoding='utf-8')


if __name__ == '__main__':
    main()
