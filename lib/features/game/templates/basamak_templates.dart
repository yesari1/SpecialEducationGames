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
    return Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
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
