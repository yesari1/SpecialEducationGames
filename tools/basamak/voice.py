"""Records the voice lines of the Basamak update (Dec 2026) that are not on
disk yet.

    python -I tools/basamak/voice.py [--dry] [path-substring ...]

Lines come from tools/basamak/lines.json (written by content.py):
[{"path": "assets/audio/tr/pairs/G77_find.mp3", "lang": "tr", "text": "...",
  "kind": "sentence" | "word"}]. Turkish sentences use Irem on eleven_v4
with language_code tr; Turkish single words use the Turkish-locked
eleven_turbo_v2_5 (a word with a period can be read as an abbreviation, so
words end with "!"). English uses Laura. Every clip is loudness-normalized,
checked with speech-to-text (up to 3 takes) and written to
generated_voice_manifest.json.
"""
import datetime
import hashlib
import json
import os
import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools'))
import check_voice_stt as stt  # noqa: E402

MANIFEST = ROOT / 'assets/content/generated_voice_manifest.json'
LINES = ROOT / 'tools/basamak/lines.json'
IREM, LAURA = 'uvU9jrgGLWNPeNA4NgNT', 'GZ4PpFJV8ikEGUtBrjK7'
SETTINGS = {'stability': 0.5, 'similarity_boost': 0.8, 'style': 0.3, 'speed': 0.95, 'use_speaker_boost': True}
FILTER = ('silenceremove=start_periods=1:start_threshold=-45dB:start_silence=0.05,'
          'areverse,silenceremove=start_periods=1:start_threshold=-45dB:start_silence=0.08,areverse,'
          'loudnorm=I=-16:TP=-1.5:LRA=11')


def voice(lang, kind, text=''):
    if lang == 'en':
        return {'voice_id': LAURA, 'voice_name': 'Laura', 'model_id': 'eleven_multilingual_v2'}
    # Short Turkish lines (one or two words: "Bu mavi.", "Be harfi.") take
    # the Turkish-locked turbo model too; eleven_v4 can give them an English
    # tune (Yunus, 4 Dec 2026). Longer sentences stay on eleven_v4.
    model = 'eleven_turbo_v2_5' if kind == 'word' or len(text.split()) <= 2 else 'eleven_v4'
    return {'voice_id': IREM, 'voice_name': 'İrem', 'model_id': model, 'language_code': 'tr'}


def tts(text, v):
    body = {'text': text, 'model_id': v['model_id'], 'voice_settings': SETTINGS}
    if 'language_code' in v:
        body['language_code'] = v['language_code']
    req = urllib.request.Request(
        f"https://api.elevenlabs.io/v1/text-to-speech/{v['voice_id']}?output_format=mp3_44100_128",
        data=json.dumps(body).encode('utf-8'), method='POST',
        headers={'xi-api-key': os.environ['ELEVENLABS_API_KEY'], 'Content-Type': 'application/json',
                 'Accept': 'audio/mpeg'})
    with urllib.request.urlopen(req, timeout=90) as r:
        raw = r.read()
    with tempfile.TemporaryDirectory() as tmp:
        src, dst = Path(tmp) / 'raw.mp3', Path(tmp) / 'out.mp3'
        src.write_bytes(raw)
        subprocess.run(['ffmpeg', '-hide_banner', '-loglevel', 'error', '-y', '-i', str(src), '-af', FILTER,
                        '-ar', '44100', '-ac', '1', '-b:a', '64k', str(dst)], check=True)
        return dst.read_bytes()


def main():
    dry = '--dry' in sys.argv
    only = [a for a in sys.argv[1:] if not a.startswith('--')]
    lines = json.loads(LINES.read_text(encoding='utf-8'))
    todo = [l for l in lines if not (ROOT / l['path']).exists() and (not only or any(o in l['path'] for o in only))]
    print('to record:', len(todo), 'characters:', sum(len(l['text']) for l in todo), flush=True)
    if dry:
        for l in todo:
            print(' ', l['path'], l['text'])
        return
    manifest = json.loads(MANIFEST.read_text(encoding='utf-8-sig'))
    review = []
    for l in todo:
        v = voice(l['lang'], l.get('kind', 'sentence'), l['text'])
        out = ROOT / l['path']
        out.parent.mkdir(parents=True, exist_ok=True)
        heard = ''
        for _ in range(3):
            audio = tts(l['text'], v)
            out.write_bytes(audio)
            heard = stt.stt(out, l['lang'], os.environ['ELEVENLABS_API_KEY'])
            if stt.matches(l['text'], heard, l['lang']):
                break
        else:
            review.append(f"{l['path']}: \"{l['text']}\" heard \"{heard}\"")
        manifest['clips'][l['path']] = {
            'bytes': len(audio), 'characters': len(l['text']), 'kind': l.get('kind', 'sentence'),
            'language': l['lang'], 'model_id': v['model_id'], 'path': l['path'],
            'requested_at': datetime.datetime.now(datetime.timezone.utc).isoformat(),
            'sha256': hashlib.sha256(audio).hexdigest(), 'text': l['text'],
            'voice_id': v['voice_id'], 'voice_name': v['voice_name'], 'voice_settings': SETTINGS,
            'note': 'Basamak update (Dec 2026), loudness-normalized.'}
        MANIFEST.write_text(json.dumps(manifest, ensure_ascii=False, indent=1, sort_keys=True), encoding='utf-8')
        print(l['path'], l['text'], flush=True)
    print('STT disagreements to review:', len(review))
    for line in review:
        print('  ' + line)


if __name__ == '__main__':
    main()
