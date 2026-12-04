part of 'game_template.dart';

// Games of the Basamak update (Yunus, 4 December 2026).

/// G78 "Birlikte Sayalım": the objects are touched one by one and every
/// touch says the next number. Nothing can be wrong: the last touch ends the
/// round ("Üç! Aferin!").
class CountAlongTemplate extends GameTemplate {
  const CountAlongTemplate();
  @override
  String get id => 'count_along';

  static const _objectThemes = {'produce', 'animals', 'vehicles'};

  @override
  RoundSpec buildRound(ModeContext ctx) {
    final maximum = ctx.countableMax([3, 5, 10]).clamp(2, 10);
    final numbers = ctx.content.items
        .where(
          (x) =>
              x.theme == 'numbers' &&
              (int.tryParse(x.slug) ?? 0) >= 2 &&
              int.parse(x.slug) <= maximum,
        )
        .toList();
    if (numbers.isEmpty) throw StateError('No numbers to count');
    final target = ctx.scheduler.next(numbers, ctx.struggle);
    final count = int.parse(target.slug);
    final objects = ctx.content.items
        .where(
          (x) =>
              _objectThemes.contains(x.theme) &&
              x.images.isNotEmpty &&
              x.tier == 'easy',
        )
        .toList();
    if (objects.isEmpty) throw StateError('Nothing to count');
    final object = objects[ctx.scheduler.random.nextInt(objects.length)];
    List<String> clips(String lang) => [
      for (var n = 1; n <= count; n++)
        ctx.content.items
                .where((x) => x.id == 'numbers.$n')
                .firstOrNull
                ?.audioFor(lang) ??
            '',
    ];
    return RoundSpec(
      target: target,
      choices: [target],
      count: count,
      stimulus: object,
      fullStage: true,
      promptTr: 'Hadi birlikte sayalım!',
      promptEn: "Let's count together!",
      promptCues: {
        'tr': const ['assets/audio/tr/prompts/count_along.mp3'],
        'en': const ['assets/audio/en/prompts/count_along.mp3'],
        // The numbers said while counting (1..count).
        'numbers_tr': clips('tr'),
        'numbers_en': clips('en'),
      },
    );
  }

  @override
  List<String> introCues(RoundSpec spec, ModeContext ctx, String locale) =>
      spec.promptCues[locale == 'en' ? 'en' : 'tr'] ?? const [];

  @override
  List<String> successCues(RoundSpec spec, String locale) {
    final numbers = spec.promptCues['numbers_${locale == 'en' ? 'en' : 'tr'}'];
    return [
      if (numbers != null && numbers.isNotEmpty && numbers.last.isNotEmpty)
        numbers.last,
      praiseCue(locale),
    ];
  }

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) {
    final numbers =
        spec.promptCues['numbers_${hint.locale == 'en' ? 'en' : 'tr'}'] ??
        const <String>[];
    // The objects are touched one by one, so they fill the stage instead of
    // staying small in its middle.
    return FractionallySizedBox(
      widthFactor: .86,
      heightFactor: .7,
      child: FittedBox(
        fit: BoxFit.contain,
        child: CountedObjects(
          key: ValueKey('count-along-${hint.generation}'),
          count: spec.count!,
          item: spec.stimulus,
          locale: hint.locale,
          enabled: !hint.celebrating,
          onCount: (number) {
            if (number >= spec.count!) {
              // The last number is said with the praise.
              callbacks.onSelect(spec.target);
            } else if (number - 1 < numbers.length &&
                numbers[number - 1].isNotEmpty) {
              callbacks.onSay?.call([numbers[number - 1]]);
            }
          },
        ),
      ),
    );
  }
}

/// Prompt clips of the Basamak games: `assets/audio/<lang>/prompts/<stem>.mp3`.
Map<String, List<String>> _cues(String stem) => {
  'tr': ['assets/audio/tr/prompts/$stem.mp3'],
  'en': ['assets/audio/en/prompts/$stem.mp3'],
};

/// Base of the Basamak games: the prompt is the round's own clip, a right
/// answer the praise and the object's name.
abstract class _CuedTemplate extends GameTemplate {
  const _CuedTemplate();
  @override
  List<String> introCues(RoundSpec spec, ModeContext ctx, String locale) =>
      spec.promptCues[locale == 'en' ? 'en' : 'tr'] ?? const [];
}

/// G80 "Diğer Yarısı Nerede?": half of an object is shown; the other half
/// is one of the cards. The object can be carried onto its half.
class HalvesTemplate extends _CuedTemplate {
  const HalvesTemplate();
  @override
  String get id => 'halves';
  @override
  RoundSpec buildRound(ModeContext ctx) {
    final pool = ctx.pool().where((x) => x.images.isNotEmpty).toList();
    if (pool.length < 2) throw StateError('Not enough objects to halve');
    final target = ctx.scheduler.next(pool, ctx.struggle);
    final others = pool.where((x) => x.id != target.id).toList()
      ..shuffle(ctx.scheduler.random);
    return RoundSpec(
      target: target,
      choices: [target, ...others.take(ctx.choiceCount - 1)]
        ..shuffle(ctx.scheduler.random),
      promptTr: 'Diğer yarısı hangisi?',
      promptEn: 'Where is the other half?',
      stimulus: target,
      look: ChoiceLook.half,
      dragStimulus: true,
      promptCues: _cues('halves'),
    );
  }
}

/// G79 "Eşini Bul": a board of open cards that turn; find the pairs. Two
/// pairs on the first steps, four, then six.
class MemoryTemplate extends _CuedTemplate {
  const MemoryTemplate();
  @override
  String get id => 'memory';
  @override
  int? get fixedRounds => 1;
  @override
  RoundSpec buildRound(ModeContext ctx) {
    final pool = ctx
        .pool()
        .where((x) => x.images.isNotEmpty || x.theme == 'shapes')
        .toList();
    final pairs = switch (ctx.choiceCount) {
      <= 2 => 2,
      3 => 4,
      _ => 6,
    };
    if (pool.length < 2) throw StateError('Not enough pictures for pairs');
    final picked = (List.of(
      pool,
    )..shuffle(ctx.scheduler.random)).take(pairs).toList();
    return RoundSpec(
      target: picked.first,
      choices: picked,
      promptTr: 'Eşini bul!',
      promptEn: 'Find the pairs!',
      fullStage: true,
      promptCues: _cues('memory'),
    );
  }

  @override
  List<String> successCues(RoundSpec spec, String locale) => [
    praiseCue(locale),
  ];

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => MemoryBoard(
    key: ValueKey('memory-${hint.generation}'),
    spec: spec,
    callbacks: callbacks,
    hint: hint,
  );
}

/// G84 "Nereye Bakıyor?": Ali (Ayşe) in the middle looks at one of the
/// objects around them.
class GazeTemplate extends _CuedTemplate {
  const GazeTemplate();
  @override
  String get id => 'gaze';

  /// Pictures look left: up, straight, down (slots 0–2); mirrored for 3–5.
  static const _looks = [
    'assets/images/gaze/up_left.webp',
    'assets/images/gaze/left.webp',
    'assets/images/gaze/down_left.webp',
  ];

  @override
  RoundSpec buildRound(ModeContext ctx) {
    final random = ctx.scheduler.random;
    final objects = ctx.content.items
        .where(
          (x) =>
              const {'animals', 'produce', 'vehicles'}.contains(x.theme) &&
              x.images.isNotEmpty &&
              x.tier == 'easy',
        )
        .toList();
    // Always two, one on each side: with two on one side a child could not
    // tell which one the eyes point at.
    const count = 2;
    if (objects.length < count) throw StateError('Not enough objects');
    final picked = (List.of(objects)..shuffle(random)).take(count).toList();
    // Different slots; with two objects one on each side, so the head's
    // turn alone tells which one.
    final slots = <int>[];
    final sides = [0, 1]..shuffle(random);
    for (var i = 0; i < count; i++) {
      final side = i < 2 ? sides[i] : random.nextInt(2);
      final free = [
        for (var row = 0; row < 3; row++)
          if (!slots.contains(side * 3 + row)) side * 3 + row,
      ];
      slots.add(free[random.nextInt(free.length)]);
    }
    final target = picked.first;
    final slot = slots.first;
    final who = ctx.who == 'girl' ? 'girl' : 'boy';
    return RoundSpec(
      target: target,
      choices: picked,
      promptTr: who == 'girl' ? 'Ayşe neye bakıyor?' : 'Ali neye bakıyor?',
      promptEn: who == 'girl'
          ? 'What is Mia looking at?'
          : 'What is Leo looking at?',
      fullStage: true,
      promptCues: _cues('gaze_$who'),
      extras: {
        'look': _looks[slot % 3],
        'mirror': slot >= 3,
        'slots': {for (var i = 0; i < count; i++) picked[i].id: slots[i]},
      },
    );
  }

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => GazeView(spec: spec, callbacks: callbacks, hint: hint);
}

/// G85 "Sen de Yap": Ali (Ayşe) shows a movement; the child does it too and
/// a grown-up taps "Yaptı!". Nothing is scored.
class ImitateTemplate extends _CuedTemplate {
  const ImitateTemplate();
  @override
  String get id => 'imitate';

  /// The actions a child can copy on the spot.
  static const moves = {
    'wave', 'clap', 'arms_up', 'hands_head', 'touch_nose', 'stomp', 'jump', //
  };

  @override
  RoundSpec buildRound(ModeContext ctx) {
    final pool = ctx.content.items
        .where((x) => x.theme == 'actions' && moves.contains(x.slug))
        .toList();
    if (pool.isEmpty) throw StateError('No movements');
    final target = ctx.scheduler.next(pool, ctx.struggle);
    return RoundSpec(
      target: target,
      choices: [target],
      promptTr: 'Sen de yap!',
      promptEn: 'Now you do it!',
      fullStage: true,
      promptCues: {
        for (final lang in const ['tr', 'en'])
          lang: ['assets/audio/$lang/actions/${target.slug}_imitate.mp3'],
      },
    );
  }

  @override
  List<String> successCues(RoundSpec spec, String locale) => [
    praiseCue(locale),
  ];

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => ImitateView(spec: spec, callbacks: callbacks, hint: hint);
}

/// G88 "Çizgiyi Takip Et" (shapes and lines), G89 "Rakamı Çiz" (digits),
/// G100 "Harfi Çiz" (letters): trace the faint guide with a finger.
class TraceTemplate extends _CuedTemplate {
  const TraceTemplate();
  @override
  String get id => 'trace';

  static const _traceText = {
    'trace_line': ('Parmağınla çizginin üstünden geç.', 'Trace the line with your finger.'),
    'trace_digit': ('Parmağınla rakamın üstünden geç.', 'Trace the number with your finger.'),
    'trace_letter': ('Parmağınla harfin üstünden geç.', 'Trace the letter with your finger.'),
  };

  static const _shapes = {
    'circle', 'oval', 'square', 'rectangle', 'triangle', 'rhombus', //
  };

  @override
  RoundSpec buildRound(ModeContext ctx) {
    final List<ContentItem> pool;
    final String stem;
    if (ctx.themeId == 'shapes') {
      pool = ctx.content.items
          .where((x) => x.theme == 'shapes' && _shapes.contains(x.slug))
          .toList();
      stem = 'trace_line';
    } else if (ctx.themeId == 'numbers') {
      final max = ctx.numberMax([5, 9, 9]).clamp(3, 9);
      pool = ctx.content.items
          .where(
            (x) =>
                x.theme == 'numbers' &&
                (int.tryParse(x.slug) ?? -1) >= 0 &&
                int.parse(x.slug) <= max,
          )
          .toList();
      stem = 'trace_digit';
    } else {
      pool = ctx.pool();
      stem = 'trace_letter';
    }
    if (pool.isEmpty) throw StateError('Nothing to trace');
    final target = ctx.scheduler.next(pool, ctx.struggle);
    return RoundSpec(
      target: target,
      choices: [target],
      promptTr: _traceText[stem]!.$1,
      promptEn: _traceText[stem]!.$2,
      fullStage: true,
      promptCues: _cues(stem),
      extras: {
        if (ctx.themeId == 'shapes')
          'path': target.slug
        else
          'glyph': ctx.themeId == 'numbers'
              ? target.slug
              : target.name(ctx.locale),
      },
    );
  }

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => TraceBoard(
    key: ValueKey('trace-${hint.generation}'),
    spec: spec,
    callbacks: callbacks,
    hint: hint,
  );
}

/// G91 "Büyükten Küçüğe": one object in three or four sizes; tap from the
/// biggest to the smallest.
class SizeOrderTemplate extends _CuedTemplate {
  const SizeOrderTemplate();
  @override
  String get id => 'size_order';
  @override
  RoundSpec buildRound(ModeContext ctx) {
    final objects = ctx.content.items
        .where(
          (x) =>
              const {'animals', 'produce', 'vehicles'}.contains(x.theme) &&
              x.images.isNotEmpty &&
              x.tier == 'easy',
        )
        .toList();
    if (objects.isEmpty) throw StateError('Nothing to order');
    final object = ctx.scheduler.next(objects, ctx.struggle);
    final count = ctx.choiceCount.clamp(3, 4);
    final sizes = count == 3 ? [1.0, .7, .45] : [1.0, .78, .58, .4];
    return RoundSpec(
      target: object,
      choices: [object],
      stimulus: object,
      promptTr: 'Büyükten küçüğe sırala.',
      promptEn: 'Put them in order, biggest to smallest.',
      fullStage: true,
      promptCues: _cues('size_order'),
      extras: {'sizes': sizes},
    );
  }

  @override
  List<String> successCues(RoundSpec spec, String locale) => [
    praiseCue(locale),
  ];

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => SizeOrderView(
    key: ValueKey('size-${hint.generation}'),
    spec: spec,
    callbacks: callbacks,
    hint: hint,
  );
}

/// G98 "Saati Kuralım": turn the hour hand to the asked full hour.
class ClockTemplate extends _CuedTemplate {
  const ClockTemplate();
  @override
  String get id => 'clock';

  /// "Saati 3'e kur.", "6'ya", "9'a": the ending each hour takes.
  static const _to = [
    'e', 'ye', 'e', 'e', 'e', 'ya', 'ye', 'e', 'a', 'a', 'e', 'ye', //
  ];
  @override
  RoundSpec buildRound(ModeContext ctx) {
    final hours = [for (var h = 1; h <= 12; h++) h];
    final fresh = ctx.scheduler.fresh(hours, (h) => 'hour:$h');
    final hour = fresh[ctx.scheduler.random.nextInt(fresh.length)];
    ctx.scheduler.used.add('hour:$hour');
    final target =
        ctx.content.anyItem('numbers.$hour') ??
        ctx.content.items.firstWhere((x) => x.theme == 'numbers');
    return RoundSpec(
      target: target,
      choices: [target],
      promptTr: 'Saati $hour\'${_to[hour - 1]} kur.',
      promptEn: 'Set the clock to $hour o\'clock.',
      fullStage: true,
      promptCues: _cues('clock_$hour'),
      extras: {'hour': hour},
    );
  }

  @override
  List<String> successCues(RoundSpec spec, String locale) => [
    praiseCue(locale),
  ];

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => ClockView(
    key: ValueKey('clock-${hint.generation}'),
    spec: spec,
    callbacks: callbacks,
    hint: hint,
  );
}

/// G101 "Kelimeyi Diz": a picture and its short name's letters, mixed;
/// put them in order.
class WordBuildTemplate extends _CuedTemplate {
  const WordBuildTemplate();
  @override
  String get id => 'word_build';

  static final _letter = RegExp(r'^[A-ZÇĞİÖŞÜ]+$');

  static String _upper(String word, String locale) => locale == 'tr'
      ? word.replaceAll('i', 'İ').replaceAll('ı', 'I').toUpperCase()
      : word.toUpperCase();

  @override
  RoundSpec buildRound(ModeContext ctx) {
    final maxLength = switch (ctx.choiceCount) {
      <= 2 => 3,
      3 => 4,
      _ => 5,
    };
    final words = ctx.content.items.where((x) {
      if (!const {
            'animals',
            'produce',
            'vehicles',
            'school',
          }.contains(x.theme) ||
          x.images.isEmpty ||
          x.audioFor(ctx.locale) == null) {
        return false;
      }
      final w = _upper(x.name(ctx.locale), ctx.locale);
      return w.length >= 2 && w.length <= maxLength && _letter.hasMatch(w);
    }).toList();
    if (words.isEmpty) throw StateError('No short words');
    final object = ctx.scheduler.next(words, ctx.struggle);
    final word = _upper(object.name(ctx.locale), ctx.locale);
    final letters = {
      for (final x in ctx.content.items.where((x) => x.theme == 'letters'))
        x.name(ctx.locale): x.audioFor(ctx.locale) ?? '',
    };
    return RoundSpec(
      target: object,
      choices: [object],
      stimulus: object,
      promptTr: 'Harfleri sırayla diz.',
      promptEn: 'Put the letters in order.',
      fullStage: true,
      promptCues: {
        for (final lang in const ['tr', 'en'])
          lang: [
            'assets/audio/$lang/prompts/word_build.mp3',
            ?object.audioFor(lang),
          ],
      },
      extras: {'word': word, 'letters': letters},
    );
  }

  @override
  Widget buildView(
    BuildContext context,
    RoundSpec spec,
    RoundCallbacks callbacks,
    HintViewState hint,
  ) => WordBuildView(
    key: ValueKey('word-${hint.generation}'),
    spec: spec,
    callbacks: callbacks,
    hint: hint,
  );
}

/// G95 "Paraları Tanıyalım" (coins) and G96 "Kâğıt Paralar" (notes): find
/// the money that is asked ("Hangisi bir lira?").
class MoneyFindTemplate extends IdentifyTemplate {
  final String tag;
  const MoneyFindTemplate(this.tag);
  @override
  String get id => 'money_$tag';
  @override
  RoundSpec buildRound(ModeContext ctx) {
    final pool = ctx.content.items
        .where((x) => x.theme == 'money' && x.tags.contains(tag))
        .toList();
    if (pool.length < 2) throw StateError('Not enough money');
    final target = ctx.scheduler.next(pool, ctx.struggle);
    final others = pool.where((x) => x.id != target.id).toList()
      ..shuffle(ctx.scheduler.random);
    return RoundSpec(
      target: target,
      choices: [target, ...others.take(ctx.choiceCount - 1)]
        ..shuffle(ctx.scheduler.random),
      promptTr: '${target.name('tr')} hangisi?',
      promptEn: 'Find ${target.name('en')}',
    );
  }

  @override
  List<String> introCues(RoundSpec spec, ModeContext ctx, String locale) => [
    ?spec.target.whichAudioFor(locale),
  ];
}
