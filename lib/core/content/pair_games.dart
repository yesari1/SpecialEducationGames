/// Games that pair something shown or heard with one of the theme's cards:
/// "What colour is the banana?", "Which one is like a circle?", "How does
/// Ali feel?" (a small scene), "What do we see with?". Each game is data in
/// assets/content/pair_games.json, so new rounds need no code (Nov 2026).
library;

class PairRound {
  /// The card or extra picture shown next to the question; null when the
  /// round is only heard (a sound or a spoken question).
  final String? stimulus;

  /// The right card (an item of the game's theme).
  final String target;

  /// Other cards that would also be right; never offered as wrong choices.
  final List<String> alsoRight;

  /// Sound played before the question (e.g. a laugh), if any.
  final String? sound;

  /// The picture shown large after the right answer (Ali combs his hair...)
  /// and the sentence said with it, if any.
  final String? result;
  final Map<String, String> resultAudio;
  final Map<String, String> text, audio;

  /// Which child the round is about ('boy' or 'girl'); null fits both.
  final String? who;

  /// Cards never offered in this round, not even as wrong ones.
  final List<String> avoid;

  /// The only cards of this round (a sequence's steps, one object in four
  /// places); empty uses the game's pool.
  final List<String> choices;

  /// The theme this round belongs to when one game is a card of several
  /// themes ("Evet mi Hayır mı?" in Animals and in Vehicles); null fits all.
  final String? theme;

  /// Asked only when at least this many cards are offered (the harder steps:
  /// "Saat Kaç?" asks half past only with four clocks).
  final int? minChoices;
  const PairRound({
    required this.stimulus,
    required this.target,
    required this.text,
    required this.audio,
    this.alsoRight = const [],
    this.sound,
    this.result,
    this.resultAudio = const {},
    this.who,
    this.avoid = const [],
    this.choices = const [],
    this.theme,
    this.minChoices,
  });

  factory PairRound.fromJson(Map<String, dynamic> j) => PairRound(
    stimulus: j['stimulus'] as String?,
    target: j['target'] as String,
    alsoRight: List<String>.from((j['alsoRight'] ?? const []) as List),
    sound: j['sound'] as String?,
    result: j['result'] as String?,
    resultAudio: Map<String, String>.from(
      (j['resultAudio'] ?? const {}) as Map,
    ),
    text: Map<String, String>.from(j['text'] as Map),
    audio: Map<String, String>.from((j['audio'] ?? const {}) as Map),
    who: j['who'] as String?,
    avoid: List<String>.from((j['avoid'] ?? const []) as List),
    choices: List<String>.from((j['choices'] ?? const []) as List),
    theme: j['theme'] as String?,
    minChoices: j['minChoices'] as int?,
  );

  String textFor(String locale) => text[locale] ?? text['tr'] ?? '';
}

class PairGame {
  final String id, theme;

  /// "object" (plain cards) or "basket" (the shown thing is put into one
  /// of the baskets).
  final String look;

  /// Where wrong choices come from: the theme's own cards (default) or an
  /// explicit list of card ids.
  final List<String> choicePool;

  /// Clip played after a right answer instead of the card's name.
  final Map<String, String> successAudio;
  final List<PairRound> rounds;
  const PairGame({
    required this.id,
    required this.theme,
    required this.rounds,
    this.look = 'object',
    this.choicePool = const [],
    this.successAudio = const {},
  });

  factory PairGame.fromJson(String id, Map<String, dynamic> j) => PairGame(
    id: id,
    theme: j['theme'] as String,
    look: (j['look'] ?? 'object') as String,
    choicePool: List<String>.from((j['choicePool'] ?? const []) as List),
    successAudio: Map<String, String>.from(
      (j['successAudio'] ?? const {}) as Map,
    ),
    rounds: [
      for (final r in j['rounds'] as List)
        PairRound.fromJson(r as Map<String, dynamic>),
    ],
  );

  /// Every target in this game shown with [stimulus] (they are all right).
  Set<String> rightFor(PairRound round) => {
    round.target,
    ...round.alsoRight,
    // A round with cards of its own ("Is this a cat?" yes / no) asks its
    // own question: only its own target is right.
    if (round.choices.isEmpty)
      for (final other in rounds)
        if (round.stimulus != null && other.stimulus == round.stimulus)
          other.target,
  };
}
