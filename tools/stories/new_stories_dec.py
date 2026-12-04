"""Adds the eight social stories of the Basamak update (Dec 2026) to
tools/stories/stories_source.json (idempotent: replaces them by id).

    python -I tools/stories/new_stories_dec.py

Told in the first person, like a social story: "Çişim geldi. Tuvalete
gidiyorum." So the same words fit Ali and Ayşe; only the pictures differ.
Every question has one plainly right and one plainly wrong choice, and the
choice pictures show the action with its setting (Yunus, 6 Nov 2026).
Turkish is written in Turkish first, never translated (Yunus, 8 Nov 2026).
"""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / 'tools/stories/stories_source.json'


def page(tr, en):
    return {'tr': tr, 'en': en}


def ask(tr, en, right, wrong):
    """[right] / [wrong]: (key, result tr, result en)."""
    return {'tr': tr, 'en': en, 'choices': [
        {'key': right[0], 'correct': True, 'result': {'tr': right[1], 'en': right[2]}},
        {'key': wrong[0], 'result': {'tr': wrong[1], 'en': wrong[2]}},
    ]}


STORIES = [
    {'id': 'toilet', 'title': {'tr': 'Tuvaleti kullanıyorum', 'en': 'I use the toilet'}, 'pages': [
        page('Çişim geldi. Hemen tuvalete gidiyorum.', 'I need to pee. I go to the toilet right away.'),
        page('Klozetin kapağını açıyorum ve oturuyorum.', 'I lift the lid and sit on the toilet.'),
        ask('İşim bitti. Şimdi ne yapıyorum?', "I'm done. What do I do now?",
            ('flush', 'Evet, sifonu çekiyorum.', 'Yes, I flush the toilet.'),
            ('paper', 'Tuvalet kâğıdıyla oynamayız. Sifonu çekeriz.', "We don't play with the toilet paper. We flush.")),
        page('Şimdi lavaboya gidiyorum.', 'Now I go to the sink.'),
        ask('Ellerimi nasıl temizlerim?', 'How do I clean my hands?',
            ('soap', 'Evet, ellerimi sabunla yıkıyorum.', 'Yes, I wash my hands with soap.'),
            ('wipe', 'Ellerimizi pantolona silmeyiz. Sabunla yıkarız.', "We don't wipe our hands on our trousers. We wash them with soap.")),
        page('Ellerimi havluyla kuruladım. Ellerim tertemiz oldu!', 'I dry my hands with the towel. They are nice and clean!'),
    ], 'praise': {'tr': 'Aferin sana! Tuvaleti kendin kullandın.', 'en': 'Well done! You used the toilet all by yourself.'}},
    {'id': 'share', 'title': {'tr': 'Oyuncağımı paylaşıyorum', 'en': 'I share my toy'}, 'pages': [
        page('Bloklarla oynuyorum. Çok eğlenceli!', "I'm playing with my blocks. It's so much fun!"),
        page('Elif yanıma geldi. O da oynamak istiyor.', 'Elif comes over. She wants to play too.'),
        ask('Ne yapayım?', 'What should I do?',
            ('give', 'Evet, Elif’e de blok veriyorum.', 'Yes, I give Elif some blocks too.'),
            ('grab', 'Hepsini kapmayız. Paylaşırsak ikimiz de oynarız.', "We don't grab them all. If we share, we can both play.")),
        page('Birlikte kocaman bir kule yaptık.', 'We built a big tower together.'),
        ask('Eyvah, kule yıkıldı! Şimdi ne yapalım?', 'Oh no, the tower fell down! What do we do now?',
            ('build', 'Evet, gülüyoruz ve yeniden yapıyoruz.', 'Yes, we laugh and build it again.'),
            ('throw', 'Blokları fırlatmayız. Yeniden yaparız.', "We don't throw the blocks. We build it again.")),
        page('Paylaşınca oyun daha eğlenceli oluyor.', 'Playing is more fun when we share.'),
    ], 'praise': {'tr': 'Aferin sana! Paylaşmayı öğrendin.', 'en': 'Well done! You learned to share.'}},
    {'id': 'newfood', 'title': {'tr': 'Yeni bir yemek deniyorum', 'en': 'I try a new food'}, 'pages': [
        page('Akşam yemeği vakti. Masaya oturdum.', "It's dinner time. I sit down at the table."),
        page('Tabağımda yeni bir yemek var: brokoli.', "There's a new food on my plate: broccoli."),
        ask('Ne yapayım?', 'What should I do?',
            ('bite', 'Evet, küçük bir parça alıp tadına bakıyorum.', 'Yes, I take a tiny piece and taste it.'),
            ('throw', 'Yemeği yere atmayız. Küçük bir parça deneriz.', "We don't throw food on the floor. We try a tiny piece.")),
        page('Önce kokladım, sonra tadına baktım.', 'First I smell it, then I taste it.'),
        ask('Pek sevmedim. Ne derim?', "I don't really like it. What do I say?",
            ('polite', 'Evet, "Hayır, teşekkür ederim." diyorum.', 'Yes, I say, "No, thank you."'),
            ('scream', 'Bağırmayız. "Hayır, teşekkür ederim." deriz.', 'We don\'t scream. We say, "No, thank you."')),
        page('Yeni bir şey denedim. Belki bir dahakine severim!', 'I tried something new. Maybe I will like it next time!'),
    ], 'praise': {'tr': 'Aferin sana! Yeni bir tat denedin.', 'en': 'Well done! You tried a new taste.'}},
    {'id': 'barber', 'title': {'tr': 'Berbere gidiyorum', 'en': 'I get a haircut'}, 'pages': [
        page('Saçlarım uzadı. Annemle saçımı kestirmeye gidiyoruz.', 'My hair has grown long. Mum and I go to get a haircut.'),
        page('Büyük koltuğa oturdum. Üstüme bir önlük taktılar.', 'I sit in the big chair. They put a cape on me.'),
        ask('Makas çıt çıt ses çıkarıyor. Ne yaparım?', 'The scissors go snip, snip. What do I do?',
            ('still', 'Evet, kıpırdamadan oturuyorum.', 'Yes, I sit nice and still.'),
            ('run', 'Koltuktan inip koşmayız. Kıpırdamadan otururuz.', "We don't jump down and run. We sit still.")),
        page('Makine vızz diye ses çıkarıyor. Biraz gıdıklıyor ama acıtmıyor.', "The clippers go buzz. It tickles a little, but it doesn't hurt."),
        ask('Saçım kesildi. Aynaya bakıyorum. Nasıl hissediyorum?', 'My haircut is done. I look in the mirror. How do I feel?',
            ('happy', 'Evet, çok mutluyum. Saçım ne güzel oldu!', 'Yes, I feel very happy. My hair looks great!'),
            ('sad', 'Bak, gülümsüyorum. Saçım ne güzel oldu!', "Look, I'm smiling. My hair looks great!")),
        page('"Teşekkür ederim!" dedim ve eve döndük.', 'I said, "Thank you!" and we went home.'),
    ], 'praise': {'tr': 'Aferin sana! Çok sakin oturdun.', 'en': 'Well done! You sat so calmly.'}},
    {'id': 'school', 'title': {'tr': 'Okula gidiyorum', 'en': 'I go to school'}, 'pages': [
        page('Günaydın! Bugün okula gidiyorum.', "Good morning! Today I'm going to school."),
        page('Çantamı sırtıma taktım. Annemle okula yürüyoruz.', 'I put on my backpack. Mum and I walk to school.'),
        ask('Okulun kapısına geldik. Ne yaparım?', "We're at the school door. What do I do?",
            ('wave', 'Evet, anneme sarılıp el sallıyorum. Annem beni sonra alacak.', 'Yes, I hug Mum and wave goodbye. She will pick me up later.'),
            ('cry', 'Yere yatıp ağlamayız. Annem beni sonra alacak.', "We don't lie on the floor and cry. Mum will pick me up later.")),
        page('Öğretmenim beni gülümseyerek karşıladı.', 'My teacher welcomes me with a big smile.'),
        ask('Arkadaşlarım oyun oynuyor. Ne yaparım?', 'My friends are playing. What do I do?',
            ('join', 'Evet, "Ben de oynayabilir miyim?" diyorum.', 'Yes, I ask, "Can I play too?"'),
            ('knock', 'Oyunlarını bozmayız. "Ben de oynayabilir miyim?" deriz.', 'We don\'t knock over their game. We ask, "Can I play too?"')),
        page('Okulda çok eğlendim. Annem beni almaya geldi!', 'I had lots of fun at school. Mum came to pick me up!'),
    ], 'praise': {'tr': 'Aferin sana! Okul gününü çok güzel geçirdin.', 'en': 'Well done! You had a great day at school.'}},
    {'id': 'hand', 'title': {'tr': 'Konuşmak için elimi kaldırırım', 'en': 'I raise my hand to talk'}, 'pages': [
        page('Sınıftayız. Öğretmenim bize hikâye okuyor.', "We're in class. My teacher is reading us a story."),
        page('Benim de söylemek istediğim bir şey var.', 'I have something I want to say too.'),
        ask('Ne yaparım?', 'What do I do?',
            ('raise', 'Evet, sessizce elimi kaldırıyorum.', 'Yes, I quietly raise my hand.'),
            ('shout', 'Bağırmayız. Elimizi kaldırırız.', "We don't shout. We raise our hand.")),
        page('Öğretmenim beni gördü. "Söyle bakalım." dedi.', 'My teacher sees me. She says, "Go ahead."'),
        ask('Şimdi arkadaşım konuşuyor. Ne yaparım?', 'Now my friend is talking. What do I do?',
            ('listen', 'Evet, sessizce dinliyorum.', 'Yes, I listen quietly.'),
            ('interrupt', 'Arkadaşımızın sözünü kesmeyiz. Sessizce dinleriz.', "We don't talk over our friend. We listen quietly.")),
        page('Sıramı bekledim. Herkes beni dinledi.', 'I waited my turn, and everyone listened to me.'),
    ], 'praise': {'tr': 'Aferin sana! Sıranı güzelce bekledin.', 'en': 'Well done! You waited for your turn so nicely.'}},
    {'id': 'seatbelt', 'title': {'tr': 'Arabada kemerimi takarım', 'en': 'I wear my seat belt in the car'}, 'pages': [
        page('Annemle arabayla gezmeye gidiyoruz.', "Mum and I are going for a ride in the car."),
        page('Arkadaki çocuk koltuğuma oturdum.', 'I sit in my car seat in the back.'),
        ask('Araba yola çıkmadan ne yaparım?', 'Before the car goes, what do I do?',
            ('buckle', 'Evet, kemerimi takıyorum. Klik!', 'Yes, I buckle my seat belt. Click!'),
            ('stand', 'Arabada ayağa kalkmayız. Kemerimizi takarız.', "We don't stand up in the car. We buckle our seat belt.")),
        page('Annem de kemerini taktı. Hadi yola çıkalım!', "Mum buckles her seat belt too. Off we go!"),
        ask('Yol uzun sürüyor, biraz sıkıldım. Ne yaparım?', 'The ride is long and I feel a bit bored. What do I do?',
            ('book', 'Evet, kitabıma bakıyorum.', 'Yes, I look at my book.'),
            ('unbuckle', 'Kemerimizi asla çıkarmayız. Kitaba bakabiliriz.', 'We never take off our seat belt. We can look at a book.')),
        page('Geldik! Araba durunca kemerimi çıkardım.', "We're here! The car stops, and I take off my seat belt."),
    ], 'praise': {'tr': 'Aferin sana! Yolda hep kemerin takılıydı.', 'en': 'Well done! You kept your seat belt on the whole way.'}},
    {'id': 'market', 'title': {'tr': 'Markette sakin kalırım', 'en': 'I stay calm at the supermarket'}, 'pages': [
        page('Annemle markete gidiyoruz.', 'Mum and I go to the supermarket.'),
        page('Arabayı birlikte itiyoruz. Annem listeye bakıyor.', 'We push the trolley together. Mum looks at her list.'),
        ask('Rafta şeker gördüm. Çok istiyorum! Ne yaparım?', 'I see sweets on the shelf. I really want some! What do I do?',
            ('ask', 'Evet, anneme sakince soruyorum.', 'Yes, I ask Mum calmly.'),
            ('tantrum', 'Yere yatıp bağırmayız. Anneme sakince sorarız.', "We don't lie on the floor and scream. We ask Mum calmly.")),
        page('Annem "Bugün değil." dedi. Derin bir nefes aldım.', 'Mum says, "Not today." I take a deep breath.'),
        ask('Anneme nasıl yardım ederim?', 'How can I help Mum?',
            ('help', 'Evet, elmaları arabaya koyuyorum.', 'Yes, I put the apples in the trolley.'),
            ('runaway', 'Annemizden uzaklaşmayız. Ona yardım ederiz.', "We don't run away from Mum. We help her.")),
        page('Kasada sıramızı bekledik ve eve döndük.', 'We waited our turn at the checkout and went home.'),
    ], 'praise': {'tr': 'Aferin sana! Markette çok sakin kaldın.', 'en': 'Well done! You stayed so calm at the supermarket.'}},
]

if __name__ == '__main__':
    source = json.loads(SOURCE.read_text(encoding='utf-8'))
    ids = {s['id'] for s in STORIES}
    source = [s for s in source if s['id'] not in ids] + STORIES
    SOURCE.write_text(json.dumps(source, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
    print('stories:', len(source))
