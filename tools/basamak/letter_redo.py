"""Third round of Turkish letter takes (Yunus, 4 Dec 22:03): He, I, İ, Ke,
Re and Ze were read as "Ki", "Ri", "Zi" or sounded like thinking ("Hee").
Three new ways each, added to artifacts/basamak-art/letter-takes/takes.json.

    python -I tools/basamak/letter_redo.py
"""
import json
import os
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import voice as V  # noqa: E402

OUT = V.ROOT / 'artifacts/basamak-art/letter-takes'
# slug -> name; which lines to redo
REDO = {'h': ('He', ['which', 'selected']), 'ii': ('I', ['which']), 'i': ('İ', ['which']),
        'k': ('Ke', ['which', 'selected']), 'r': ('Re', ['which', 'selected']), 'z': ('Ze', ['which', 'selected'])}
STYLES = {
    'r3_v4_sade': ('eleven_v4', 0.85, lambda n: n),
    'r3_v4_virgul': ('eleven_v4', 0.9, lambda n: n + ','),
    'r3_turbo_sade': ('eleven_turbo_v2_5', 0.85, lambda n: n),
}


def main():
    takes = OUT / 'takes.json'
    done = json.loads(takes.read_text(encoding='utf-8'))
    for slug, (name, kinds) in REDO.items():
        for style, (model, speed, say) in STYLES.items():
            for kind in kinds:
                text = f'{say(name)} harfi hangisi?' if kind == 'which' else f'{say(name)} harfi.'
                V.SETTINGS['speed'] = speed
                audio = V.tts(text, {'voice_id': V.IREM, 'model_id': model, 'language_code': 'tr'})
                path = OUT / f'{slug}_{kind}_{style}.mp3'
                path.write_bytes(audio)
                heard = V.stt.stt(path, 'tr', os.environ['ELEVENLABS_API_KEY'])
                done = [d for d in done if Path(d['path']).name != path.name]
                done.append({'path': str(path.relative_to(V.ROOT)).replace('\\', '/'), 'text': text,
                             'style': style, 'model': model, 'speed': speed, 'heard': heard})
                print(path.name, text, '->', heard, flush=True)
        # İ: one more plain retake of the chosen style (the earlier one crackled).
    V.SETTINGS['speed'] = 0.9
    text = 'İi harfi hangisi?'
    audio = V.tts(text, {'voice_id': V.IREM, 'model_id': 'eleven_v4', 'language_code': 'tr'})
    path = OUT / 'i_which_r3_v4_az_uzun.mp3'
    path.write_bytes(audio)
    heard = V.stt.stt(path, 'tr', os.environ['ELEVENLABS_API_KEY'])
    done = [d for d in done if Path(d['path']).name != path.name]
    done.append({'path': str(path.relative_to(V.ROOT)).replace('\\', '/'), 'text': text, 'style': 'r3_v4_az_uzun',
                 'model': 'eleven_v4', 'speed': 0.9, 'heard': heard})
    print(path.name, text, '->', heard, flush=True)
    takes.write_text(json.dumps(done, ensure_ascii=False, indent=1), encoding='utf-8')


if __name__ == '__main__':
    main()
