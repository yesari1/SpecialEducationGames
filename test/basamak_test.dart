import 'package:flutter_test/flutter_test.dart';
import 'package:special_education_games/core/learning/policies.dart';

void main() {
  Map<String, dynamic> special(int u, int m, int i, int r, {int age = 5}) => {
    'ageYears': age,
    Basamak.purposeKey: 0,
    Basamak.understandKey: u,
    Basamak.matchKey: m,
    Basamak.imitateKey: i,
    Basamak.requestKey: r,
  };

  test('starting step from the first-run answers', () {
    // Understanding or matching not yet → 1.
    expect(Basamak.fromAnswers(special(0, 2, 2, 2)), 1);
    expect(Basamak.fromAnswers(special(2, 0, 2, 2)), 1);
    // Sometimes, or not everything yes → 2.
    expect(Basamak.fromAnswers(special(1, 1, 2, 2)), 2);
    expect(Basamak.fromAnswers(special(2, 2, 1, 2)), 2);
    expect(Basamak.fromAnswers(special(2, 2, 2, 1)), 2);
    // Everything yes → the age's step.
    expect(Basamak.fromAnswers(special(2, 2, 2, 2, age: 3)), 2);
    expect(Basamak.fromAnswers(special(2, 2, 2, 2, age: 5)), 3);
    expect(Basamak.fromAnswers(special(2, 2, 2, 2, age: 7)), 4);
    // General path: the age.
    expect(Basamak.fromAnswers({'ageYears': 4, Basamak.purposeKey: 2}), 3);
    expect(Basamak.fromAnswers({'ageYears': 2, Basamak.purposeKey: 3}), 2);
  });

  test(
    'older profiles keep their age band; a chosen step brings its table',
    () {
      final legacy = {'ageYears': 4};
      expect(Basamak.isSet(legacy), isFalse);
      expect(Basamak.of(legacy), 3);
      expect(Basamak.band(legacy), AgeBand.of(legacy));
      expect(Basamak.rounds(legacy), isNull);
      expect(Basamak.hintSeconds(legacy), isNull);

      final one = {'ageYears': 6, Basamak.key: 1};
      expect(Basamak.band(one), AgeBand.firstSteps);
      expect(Basamak.rounds(one), 3);
      expect(Basamak.hintSeconds(one), 1);
      expect(Basamak.discovery(one), isTrue);
      expect(Basamak.magnet({'ageYears': 6, Basamak.key: 2}), isTrue);
      expect(Basamak.band({'ageYears': 9, Basamak.key: 4}), AgeBand.practice);
    },
  );

  test('the counting answer lowers only numbers', () {
    final survey = {'ageYears': 5, Basamak.key: 3, 'counting': 0};
    expect(Basamak.forTheme(survey, 'numbers'), 2);
    expect(Basamak.forTheme(survey, 'animals'), 3);
  });

  test('readiness: 80% of the last 30 answers without help', () {
    expect(BasamakReadiness.ready(2, List.filled(29, true)), isFalse);
    expect(
      BasamakReadiness.ready(2, [
        ...List.filled(24, true),
        ...List.filled(6, false),
      ]),
      isTrue,
    );
    expect(
      BasamakReadiness.ready(2, [
        ...List.filled(23, true),
        ...List.filled(7, false),
      ]),
      isFalse,
    );
    expect(BasamakReadiness.ready(4, List.filled(30, true)), isFalse);
  });

  test('history keeps one record per change', () {
    final now = DateTime(2026, 12, 4);
    final first = Basamak.withHistory({}, 2, now);
    expect(first, [
      {'step': 2, 'day': '2026-12-04'},
    ]);
    final same = Basamak.withHistory({Basamak.historyKey: first}, 2, now);
    expect(same.length, 1);
    final up = Basamak.withHistory({Basamak.historyKey: first}, 3, now);
    expect(up.last['step'], 3);
  });
}
