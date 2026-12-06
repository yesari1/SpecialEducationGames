import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/audio/audio_service.dart' show UiSound;
import 'package:go_router/go_router.dart';
import '../../app/app_state.dart';
import '../../app/theme/tokens.dart';
import '../../app/ui/components.dart';
import '../../core/auth/family_auth.dart';
import '../family/account_gate_screen.dart';
import '../family/parent_gate.dart';
import '../family/paywall_view.dart';
import '../../app/ui/initial_avatar.dart';
import '../../core/learning/policies.dart';
import '../child_home/reminder_offer.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/scoped_localizations.dart';
import 'onboarding_parts.dart';
import 'mascot_slot.dart';
import 'sign_in_screen.dart';
import 'survey_questions.dart';

/// Parent-facing first run, shown upright. One decision per screen; every
/// question can be skipped. Nothing is saved until the hand-off screen.
class OnboardingScreen extends StatefulWidget {
  final AppState state;

  /// Google sign-in for the free trial on the Premium step.
  final FamilyAuth? auth;

  /// Family › Profiles › Add a child: only the child steps (name and age,
  /// the short questions, daily goal), then back to the family area.
  final bool addChild;
  const OnboardingScreen({
    super.key,
    required this.state,
    this.auth,
    this.addChild = false,
  });
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

/// Onboarding illustrations (docs/illustration-style.md).
const _illustrations = 'assets/illustrations/onboarding';

/// First run: welcome, child, the purpose (with the skill questions on the
/// special-education path), one question, the Premium offer, the daily goal
/// (with the reminder question), hand-off. Adding a child: child, purpose,
/// skills, questions, goal.
enum OnboardingStep {
  welcome,
  child,
  purpose,
  skills,
  question,
  trial,
  goal,
  handoff,
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  /// The short get-to-know set; the full survey stays in the profile editor.
  /// First run asks only the first (the offer comes after four taps);
  /// adding a child from the family area keeps all four.
  static const questionKeys = ['favorite', 'sound', 'focus'];
  static final _allQuestions = [
    for (final key in questionKeys)
      surveyQuestions.firstWhere((q) => q.key == key),
  ];
  List<SurveyQuestion> get questions =>
      widget.addChild ? _allQuestions : _allQuestions.take(1).toList();

  OnboardingStep step = OnboardingStep.welcome;
  int question = 0;
  final name = TextEditingController();
  final answers = <String, dynamic>{};
  int? ageYears;

  /// 'girl' or 'boy': the child shown in games about a child.
  String? gender;
  int dailyGoal = 15;
  bool saving = false;
  AppState get s => widget.state;

  /// The app's own setting or the phone's: no motion at all.
  bool get _reduced =>
      s.reducedMotion || MediaQuery.disableAnimationsOf(context);

  /// The last page change went forward (the new page slides in from the
  /// right) or back (from the left).
  bool _forward = true;
  AppLocalizations get l10n => scopedLocalizations(context, s.locale);

  @override
  void initState() {
    super.initState();
    if (widget.addChild) step = OnboardingStep.child;
    s.billing.addListener(_billingChanged);
    // The offer step waits for the account's trial (see [build]).
    s.addListener(_stateChanged);
  }

  bool _precached = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Decode the welcome scene before the first frame needs it.
    if (!_precached) {
      _precached = true;
      precacheImage(
        const AssetImage('$_illustrations/hero_welcome.webp'),
        context,
      );
    }
  }

  void _billingChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    s.billing.removeListener(_billingChanged);
    s.removeListener(_stateChanged);
    name.dispose();
    super.dispose();
  }

  /// The first two purposes lead to the four skill questions (Basamak).
  bool get _special => Basamak.specialPath(answers);
  int get _before => _special ? 3 : 2;

  /// Steps that show progress dots (welcome and hand-off are framing screens).
  int get _progressIndex => switch (step) {
    OnboardingStep.child => 0,
    OnboardingStep.purpose => 1,
    OnboardingStep.skills => 2,
    OnboardingStep.question => _before + question,
    OnboardingStep.goal =>
      (widget.addChild ? _before : _before + 1) + questions.length,
    OnboardingStep.trial => _before + questions.length,
    _ => -1,
  };
  int get _progressCount =>
      (widget.addChild ? _before + 1 : _before + 2) + questions.length;

  /// Framing pages without the top bar (no back button or dots).
  bool get _framing => step == OnboardingStep.welcome;

  void _next() {
    FocusScope.of(context).unfocus();
    _forward = true;
    // Install funnel: which setup screen people leave (first run only).
    if (!widget.addChild) {
      if (step == OnboardingStep.child) unawaited(s.funnelStep('obChild'));
      if (step == OnboardingStep.purpose) {
        unawaited(s.funnelStep('obPurpose'));
      }
      if (step == OnboardingStep.skills) unawaited(s.funnelStep('obSkills'));
      if (step == OnboardingStep.question) {
        final key = questions[question].key;
        unawaited(s.funnelStep('ob${key[0].toUpperCase()}${key.substring(1)}'));
      }
    }
    if (step == OnboardingStep.goal) {
      widget.addChild ? _saveChild() : _saveGoal();
      return;
    }
    if (!widget.addChild &&
        step == OnboardingStep.question &&
        question == questions.length - 1) {
      // Saved before the offer, so the trial/purchase belong to a profile.
      _saveProfile();
      return;
    }
    setState(() {
      switch (step) {
        case OnboardingStep.welcome:
          step = OnboardingStep.child;
        case OnboardingStep.child:
          step = OnboardingStep.purpose;
        case OnboardingStep.purpose:
          step = _special ? OnboardingStep.skills : OnboardingStep.question;
          question = 0;
        case OnboardingStep.skills:
          step = OnboardingStep.question;
          question = 0;
        case OnboardingStep.question:
          if (question < questions.length - 1) {
            question++;
          } else {
            step = OnboardingStep.goal;
          }
        case OnboardingStep.goal:
          break;
        case OnboardingStep.trial:
          step = OnboardingStep.goal;
        case OnboardingStep.handoff:
          break;
      }
    });
  }

  void _back() {
    FocusScope.of(context).unfocus();
    _forward = false;
    setState(() {
      switch (step) {
        case OnboardingStep.welcome:
          break;
        case OnboardingStep.child:
          if (widget.addChild) {
            context.go('/family');
          } else {
            step = OnboardingStep.welcome;
          }
        case OnboardingStep.purpose:
          step = OnboardingStep.child;
        case OnboardingStep.skills:
          step = OnboardingStep.purpose;
        case OnboardingStep.question:
          if (question > 0) {
            question--;
          } else {
            step = _special ? OnboardingStep.skills : OnboardingStep.purpose;
          }
        case OnboardingStep.goal:
          // First run: the profile is saved and the offer is behind.
          if (widget.addChild) {
            step = OnboardingStep.question;
            question = questions.length - 1;
          }
        case OnboardingStep.trial:
          unawaited(s.funnelStep('paywallBack'));
        case OnboardingStep.handoff:
          // The profile is already saved; nothing to go back to.
          break;
      }
    });
  }

  String get _nickname {
    final typed = name.text.trim();
    if (typed.isNotEmpty) return typed;
    return l10n.obDefaultNickname;
  }

  /// The answers with the starting step they give (Basamak); the skill
  /// answers stay only on the special-education path.
  Map<String, dynamic> get _survey {
    final survey = _answers;
    if (!Basamak.specialPath(survey)) {
      for (final key in Basamak.skillKeys) {
        survey.remove(key);
      }
    }
    final step = Basamak.fromAnswers(survey);
    if (step != null) {
      survey[Basamak.key] = step;
      survey[Basamak.historyKey] = Basamak.withHistory(
        survey,
        step,
        DateTime.now(),
      );
    }
    return survey;
  }

  Map<String, dynamic> get _answers => {
    ...answers,
    'gender': ?gender,
    if (ageYears case final age?) ...{
      'ageYears': age,
      // Legacy bucket kept for older readers of the survey payload.
      'age': age <= 3
          ? 0
          : age <= 5
          ? 1
          : age <= 7
          ? 2
          : 3,
    },
  };

  bool _saved = false;

  /// Saves the profile after the question (with the recommended daily
  /// goal), then shows the offer. The parent is setting up, so the parent
  /// area stays open for the offer and the goal.
  Future<void> _saveProfile() async {
    if (saving || _saved) return;
    setState(() => saving = true);
    try {
      final survey = _survey;
      final result = SurveyMapper.map(survey);
      await s.completeOnboarding(
        name: _nickname,
        survey: survey,
        dailyGoalMinutes: dailyGoal,
      );
      await s.setting('celebration', result.celebration);
      if (survey['sound'] == 0) await s.setting('sound', 'false');
      s.unlockFamily();
      _saved = true;
      if (mounted) {
        setState(() {
          saving = false;
          step = OnboardingStep.trial;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => saving = false);
        showNotice(context, l10n.onboardingSaveError);
      }
    }
  }

  /// After the offer: the chosen daily goal, then our own reminder question
  /// (only a yes asks Android for permission), then the hand-off.
  Future<void> _saveGoal() async {
    if (saving) return;
    setState(() => saving = true);
    try {
      s.unlockFamily();
      await s.setting('dailyGoalMinutes', '$dailyGoal');
      if (mounted && await s.shouldOfferReminder() && mounted) {
        await s.answerReminderOffer(await showReminderOffer(context, s));
      }
    } catch (_) {}
    if (mounted) {
      setState(() {
        saving = false;
        step = OnboardingStep.handoff;
      });
    }
  }

  /// Add a child from the family area: save and go back there.
  Future<void> _saveChild() async {
    if (saving || _saved) return;
    saving = true;
    try {
      final survey = _survey;
      await s.completeOnboarding(
        name: _nickname,
        survey: survey,
        dailyGoalMinutes: dailyGoal,
      );
      _saved = true;
      if (mounted) context.go('/family');
    } catch (_) {
      if (mounted) {
        setState(() => saving = false);
        showNotice(context, l10n.onboardingSaveError);
      }
    }
  }

  /// Hands the phone to the child: the parent area closes again.
  void finish() {
    s.lockFamily();
    context.go('/');
  }

  // ---------------------------------------------------------------- frame --

  Widget _frame({
    required List<Widget> children,
    required Widget primary,
    Widget? secondary,
    Widget? above,
    bool skippable = false,
    bool fit = false,
    Widget? fill,
  }) {
    // The page's parts come in one after another.
    final parts = [
      for (var i = 0; i < children.length; i++)
        Entrance(index: i, animate: !_reduced, child: children[i]),
    ];
    final dots = _progressIndex >= 0
        ? OnboardingDots(
            index: _progressIndex,
            count: _progressCount,
            label: l10n.obStepSemantics(_progressIndex + 1, _progressCount),
          )
        : const SizedBox.shrink();
    return Scaffold(
      backgroundColor: SegColors.familyCanvas,
      body: SafeArea(
        child: Column(
          children: [
            // The welcome page has no back button or dots: no empty bar on
            // top, so its picture keeps its full size.
            if (!_framing)
              SizedBox(
                height: 56,
                child: Row(
                  children: [
                    const SizedBox(width: SegSpace.s2),
                    // After the offer (first run) there is nothing to go
                    // back to: no back button on the goal.
                    if (step != OnboardingStep.welcome &&
                        (widget.addChild || step != OnboardingStep.goal))
                      IconButton(
                        key: const ValueKey('onboarding-back'),
                        tooltip: l10n.obBack,
                        onPressed: saving
                            ? null
                            : () {
                                UiSound.tap();
                                _back();
                              },
                        icon: const Icon(Icons.arrow_back_rounded),
                      )
                    else
                      const SizedBox(width: 48),
                    Expanded(child: Center(child: dots)),
                    if (skippable)
                      TextButton(
                        key: const ValueKey('onboarding-skip'),
                        onPressed: _next,
                        child: Text(l10n.obSkip, style: SegText.label),
                      )
                    else
                      const SizedBox(width: 64),
                    const SizedBox(width: SegSpace.s2),
                  ],
                ),
              ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  // [fill]: the page lays out its own height (7-day plan).
                  // [fit]: one page without scrolling on every screen size.
                  child: fill != null
                      ? Padding(
                          key: ValueKey('onboarding-${step.name}-$question'),
                          padding: const EdgeInsets.fromLTRB(
                            SegSpace.s5,
                            SegSpace.s4,
                            SegSpace.s5,
                            SegSpace.s3,
                          ),
                          child: fill,
                        )
                      : fit
                      ? Padding(
                          key: ValueKey('onboarding-${step.name}-$question'),
                          padding: const EdgeInsets.fromLTRB(
                            SegSpace.s5,
                            SegSpace.s2,
                            SegSpace.s5,
                            SegSpace.s3,
                          ),
                          // Everything keeps its full size (the picture too);
                          // only a screen too short for the whole page scales
                          // it down as one.
                          child: LayoutBuilder(
                            builder: (context, box) {
                              final column = Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: parts,
                              );
                              return FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.topCenter,
                                child: SizedBox(
                                  width: box.maxWidth,
                                  child: column,
                                ),
                              );
                            },
                          ),
                        )
                      : ListView(
                          key: ValueKey('onboarding-${step.name}-$question'),
                          padding: const EdgeInsets.fromLTRB(
                            SegSpace.s5,
                            SegSpace.s2,
                            SegSpace.s5,
                            SegSpace.s5,
                          ),
                          children: parts,
                        ),
                ),
              ),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    SegSpace.s5,
                    0,
                    SegSpace.s5,
                    SegSpace.s4,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (above != null) ...[
                        above,
                        const SizedBox(height: SegSpace.s3),
                      ],
                      primary,
                      if (secondary != null) ...[
                        const SizedBox(height: SegSpace.s2),
                        secondary,
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _title(String text, {Key? key}) => Padding(
    padding: const EdgeInsets.only(bottom: SegSpace.s2),
    child: Text(
      text,
      key: key,
      style: SegText.title.copyWith(color: SegColors.ink),
    ),
  );

  Widget _body(String text) =>
      Text(text, style: SegText.body.copyWith(color: SegColors.inkSoft));

  Widget _continue({VoidCallback? onPressed, String? label, Key? key}) =>
      SegButton(
        key: key ?? const ValueKey('onboarding-continue'),
        label: label ?? l10n.onboardingContinue,
        onPressed: onPressed,
      );

  // ---------------------------------------------------------------- steps --

  Widget _welcome() => AccountLoadingOverlay(
    busy: _signingIn,
    child: _frame(
      fit: true,
      children: [
        // Mascot spot, empty until the mascot art arrives (the welcome scene
        // keeps its full size meanwhile).
        const MascotSlot(asset: null),
        // One illustrated scene in the app's illustration style
        // (docs/illustration-style.md) on a soft sky-to-cream card.
        // The scene always has its full height.
        SizedBox(
          height: 240,
          child: Container(
            key: const ValueKey('welcome-hero'),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SegRadius.xl),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFDDF2FD), Color(0xFFFFF6EA)],
              ),
            ),
            padding: const EdgeInsets.all(SegSpace.s2),
            child: LivelyPicture(
              animate: !_reduced,
              child: Image.asset(
                '$_illustrations/hero_welcome.webp',
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
          ),
        ),
        const SizedBox(height: SegSpace.s5),
        Text(
          l10n.welcomeTitle,
          key: const ValueKey('welcome-title'),
          style: SegText.display.copyWith(fontSize: 32, color: SegColors.ink),
        ),
        const SizedBox(height: SegSpace.s2),
        Text(
          l10n.welcomeSubtitle,
          key: const ValueKey('welcome-subtitle'),
          style: SegText.body.copyWith(color: SegColors.inkSoft),
        ),
        const SizedBox(height: SegSpace.s5),
        FeatureLine(
          icon: Icons.sentiment_very_satisfied_rounded,
          text: l10n.welcomeLearnPlaying,
        ),
        FeatureLine(icon: Icons.pets_rounded, text: l10n.welcomeTopics),
        FeatureLine(icon: Icons.child_care_rounded, text: l10n.welcomeOwnPace),
        FeatureLine(icon: Icons.spa_rounded, text: l10n.noAdsOffline),
      ],
      above: Container(
        key: const ValueKey('welcome-trial'),
        padding: const EdgeInsets.symmetric(
          horizontal: SegSpace.s4,
          vertical: SegSpace.s3,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1E0),
          borderRadius: BorderRadius.circular(SegRadius.lg),
        ),
        child: Row(
          children: [
            Wiggle(
              animate: !_reduced,
              child: const Icon(
                Icons.card_giftcard_rounded,
                color: SegColors.accentDeep,
                size: 28,
              ),
            ),
            const SizedBox(width: SegSpace.s3),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.welcomeFreeTrial(s.entitlement.trialDays),
                    style: SegText.label.copyWith(
                      color: SegColors.ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    l10n.welcomeFreeAfter,
                    style: SegText.caption.copyWith(color: SegColors.inkSoft),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      primary: _continue(
        key: const ValueKey('welcome-start'),
        label: l10n.obStart,
        onPressed: _next,
      ),
      secondary: widget.auth == null || widget.addChild
          ? null
          : Center(
              child: TextButton(
                key: const ValueKey('welcome-sign-in'),
                onPressed: _signIn,
                child: Text.rich(
                  TextSpan(
                    text: '${l10n.obHaveAccount} ',
                    style: SegText.body.copyWith(color: SegColors.inkSoft),
                    children: [
                      TextSpan(
                        text: l10n.obSignIn,
                        style: SegText.body.copyWith(
                          color: SegColors.primaryDeep,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    ),
  );

  /// "Already have an account?": Google sign-in right away. Once signed in
  /// (Premium and the trial follow the account) setup goes on.
  void _stateChanged() {
    if (mounted && step == OnboardingStep.trial) setState(() {});
  }

  bool _signingIn = false;
  bool _leavingOffer = false;

  /// "Already have an account?": Google sign-in, then
  /// - no record for that account: a short note, signed out again, stay;
  /// - known account: its child profiles come back and the app opens (or
  ///   the child steps follow when the account has no profile yet).
  /// The loading page covers the screen meanwhile.
  Future<void> _signIn() async {
    final auth = widget.auth;
    if (auth == null || _signingIn) return;
    UiSound.tap();
    // Signing in leaves the app: the parent check first (Kids category).
    if (!s.familyUnlocked && !await showParentGate(context, s)) return;
    if (!mounted) return;
    // Google, or e-mail (password for the review account, otherwise a
    // sign-in link), on its own page.
    if (auth.account == null) {
      await Navigator.of(context).push<bool>(
        MaterialPageRoute(
          builder: (_) => SignInScreen(state: s, auth: auth),
        ),
      );
      if (!mounted) return;
    }
    setState(() => _signingIn = true);
    try {
      final account = auth.account;
      if (account == null) {
        // Closed without signing in: nothing went wrong, so leave no issue
        // behind (the Premium offer would read it as a failed trial).
        auth.issue = null;
        return;
      }
      if (!await s.accountHasRecord(account.uid)) {
        await auth.signOut();
        auth.issue = null;
        if (!mounted) return;
        showNotice(
          context,
          l10n.obNoAccountFound,
          icon: Icons.info_rounded,
          color: SegColors.accent,
        );
        return;
      }
      // Wait for the app to bring back the account's profiles and trial.
      for (var i = 0; i < 300 && !s.accountReady; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      if (!mounted) return;
      unawaited(s.funnelStep('signedIn'));
      if (s.active != null) {
        // The account's children are back: straight to play, no note.
        unawaited(s.recordFamily(account.uid, account.email));
        context.go('/');
      } else if (step == OnboardingStep.welcome) {
        // Known account without a child profile yet.
        showNotice(
          context,
          l10n.obSignedIn,
          icon: Icons.check_circle_rounded,
          color: SegColors.turquoise,
        );
        _next();
      }
    } finally {
      if (mounted) setState(() => _signingIn = false);
    }
  }

  Widget _child() => _frame(
    children: [
      _title(l10n.obChildTitle, key: const ValueKey('child-title')),
      _body(l10n.obChildBody),
      const SizedBox(height: SegSpace.s5),
      Row(
        children: [
          ValueListenableBuilder(
            valueListenable: name,
            builder: (context, value, _) =>
                InitialAvatar(name: value.text, size: 56),
          ),
          const SizedBox(width: SegSpace.s3),
          Expanded(
            child: TextField(
              key: const ValueKey('nickname-field'),
              controller: name,
              maxLength: 24,
              textInputAction: TextInputAction.done,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.obNicknameOptional,
                hintText: l10n.onboardingNicknameHint,
                counterText: '',
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: SegSpace.s4),
      GenderChoice(
        value: gender,
        girlLabel: l10n.obGenderGirl,
        boyLabel: l10n.obGenderBoy,
        onChanged: (v) => setState(() => gender = v),
      ),
      const SizedBox(height: SegSpace.s4),
      Text(l10n.obAgeTitle, style: SegText.heading),
      const SizedBox(height: SegSpace.s3),
      LayoutBuilder(
        builder: (context, box) {
          const gap = SegSpace.s3;
          final width = (box.maxWidth - gap * 2) / 3;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (var age = 2; age <= 10; age++)
                SizedBox(
                  width: width,
                  child: Entrance(
                    index: age - 2,
                    pop: true,
                    animate: !_reduced,
                    child: AgeChoice(
                      key: ValueKey('age-$age'),
                      label: age == 10 ? l10n.obAgeTenPlus : '$age',
                      semanticsLabel: age == 10
                          ? l10n.obAgeTenPlus
                          : l10n.obAgeYears(age),
                      selected: ageYears == age,
                      onTap: () => setState(
                        () => ageYears = ageYears == age ? null : age,
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    ],
    primary: _continue(onPressed: _next),
  );

  Widget _question() {
    final q = questions[question];
    final options = s.locale == 'tr' ? q.trOptions : q.enOptions;
    final value = answers[q.key];
    final selected = <int>{
      if (value is List) ...value.whereType<int>(),
      if (value is int) value,
    };
    return _frame(
      skippable: true,
      children: [
        _title(
          s.locale == 'tr' ? q.tr : q.en,
          key: ValueKey('question-${q.key}'),
        ),
        if (q.multiple) _body(l10n.obMultipleHint),
        const SizedBox(height: SegSpace.s4),
        LayoutBuilder(
          builder: (context, box) {
            const gap = SegSpace.s3;
            final columns = q.shown.length <= 3 ? 1 : 2;
            final width = (box.maxWidth - gap * (columns - 1)) / columns;
            return Wrap(
              key: ValueKey('survey-options-${q.key}'),
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final i in q.shown)
                  SizedBox(
                    width: width,
                    child: Entrance(
                      index: q.shown.indexOf(i),
                      pop: true,
                      animate: !_reduced,
                      child: PictureOption(
                        key: ValueKey('survey-option-$i'),
                        label: options[i],
                        picture: _optionPicture(q.key, i),
                        wide: columns == 1,
                        selected: selected.contains(i),
                        multiple: q.multiple,
                        onTap: () => setState(() {
                          if (q.multiple) {
                            final next = {...selected};
                            if (!next.add(i)) next.remove(i);
                            answers[q.key] = next.toList()..sort();
                          } else {
                            answers[q.key] = i;
                          }
                        }),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
      primary: _continue(onPressed: _next),
    );
  }

  /// What the app is for: two special-education purposes lead to the skill
  /// questions, the other two start from the age (Basamak).
  Widget _purpose() {
    final options = [
      l10n.obPurpose0,
      l10n.obPurpose1,
      l10n.obPurpose2,
      l10n.obPurpose3,
    ];
    const pictures = ['special', 'speech', 'play', 'school'];
    return _frame(
      skippable: true,
      fit: true,
      children: [
        _title(l10n.obPurposeTitle, key: const ValueKey('purpose-title')),
        const SizedBox(height: SegSpace.s3),
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(height: SegSpace.s3),
          PictureOption(
            key: ValueKey('purpose-option-$i'),
            label: options[i],
            picture: Image.asset(
              '$_illustrations/opt_purpose_${pictures[i]}.webp',
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
            wide: true,
            multiple: false,
            selected: answers[Basamak.purposeKey] == i,
            onTap: () => setState(() => answers[Basamak.purposeKey] = i),
          ),
        ],
      ],
      primary: _continue(onPressed: _next),
    );
  }

  /// Four short skill questions on one page (special-education path).
  Widget _skills() {
    final compact = MediaQuery.sizeOf(context).height < 700;
    final yesNo = [l10n.obSkillNotYet, l10n.obSkillSometimes, l10n.obSkillYes];
    final rows = [
      (Basamak.understandKey, l10n.obSkill0, 'point', yesNo),
      (Basamak.matchKey, l10n.obSkill1, 'match', yesNo),
      (Basamak.imitateKey, l10n.obSkill2, 'clap', yesNo),
      (
        Basamak.requestKey,
        l10n.obSkill3,
        'ask',
        [l10n.obAskHand, l10n.obAskPoint, l10n.obAskSay],
      ),
    ];
    return _frame(
      skippable: true,
      fit: true,
      children: [
        _title(l10n.obSkillsTitle, key: const ValueKey('skills-title')),
        for (final (key, question, picture, labels) in rows) ...[
          SizedBox(height: compact ? SegSpace.s2 : SegSpace.s3),
          SkillQuestion(
            key: ValueKey('skill-$key'),
            question: question,
            compact: compact,
            picture: Image.asset(
              '$_illustrations/opt_skill_$picture.webp',
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
            answers: labels,
            value: answers[key] as int?,
            onChanged: (i) => setState(() => answers[key] = i),
          ),
        ],
      ],
      primary: _continue(
        onPressed: rows.every((r) => answers[r.$1] is int) ? _next : null,
      ),
    );
  }

  /// Every survey option uses an illustration from one set, never a photo.
  Widget _optionPicture(String key, int index) {
    final name = switch (key) {
      'favorite' => const [
        'animals',
        'vehicles',
        'colors',
        'numbers',
        'music',
        'food',
        'fruit',
        'shapes',
      ][index],
      'sound' => const ['sound_yes', 'sound_little', 'sound_no'][index],
      _ => const ['focus_short', 'focus_medium', 'focus_long'][index],
    };
    return Image.asset(
      '$_illustrations/opt_$name.webp',
      fit: BoxFit.contain,
      excludeFromSemantics: true,
    );
  }

  Widget _goal() => _frame(
    children: [
      _title(l10n.obGoalTitle, key: const ValueKey('goal-title')),
      _body(l10n.obGoalBody),
      const SizedBox(height: SegSpace.s5),
      for (final minutes in const [10, 15, 20]) ...[
        Entrance(
          index: minutes ~/ 5 - 2,
          pop: true,
          animate: !_reduced,
          child: GoalOption(
            key: ValueKey('goal-$minutes'),
            label: l10n.obGoalMinutes(minutes),
            badge: minutes == 15 ? l10n.obRecommended : null,
            minutes: minutes,
            selected: dailyGoal == minutes,
            onTap: () => setState(() => dailyGoal = minutes),
          ),
        ),
        const SizedBox(height: SegSpace.s3),
      ],
      _body(l10n.onboardingFamilyHint),
    ],
    primary: _continue(
      label: saving ? l10n.onboardingSaving : null,
      onPressed: saving ? null : _next,
    ),
  );

  /// The Premium offer, once, right after setup ([PaywallView]): the free
  /// trial (Google sign-in), Premium, or the free version. An account that
  /// already used its trial goes on to the free games (see [build]).
  Widget _trial() {
    final auth = widget.auth;
    Widget page() => AccountLoadingOverlay(
      busy: (auth?.busy ?? false) || (s.accountUid != null && !s.accountReady),
      child: Scaffold(
        backgroundColor: SegColors.familyCanvas,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              SegSpace.s5,
              SegSpace.s4,
              SegSpace.s5,
              SegSpace.s3,
            ),
            child: PaywallView(
              state: s,
              auth: auth,
              onDone: _next,
              quietFreeLink: true,
              onContinueFree: () async {
                await s.chooseFree();
                if (mounted && step == OnboardingStep.trial) _next();
              },
            ),
          ),
        ),
      ),
    );
    return auth == null
        ? page()
        : ListenableBuilder(listenable: auth, builder: (_, _) => page());
  }

  String _basamakInfo(int level) => switch (level) {
    1 => l10n.basamakInfo1,
    2 => l10n.basamakInfo2,
    3 => l10n.basamakInfo3,
    _ => l10n.basamakInfo4,
  };

  String _basamakName(int level) => switch (level) {
    1 => l10n.basamakName1,
    2 => l10n.basamakName2,
    3 => l10n.basamakName3,
    _ => l10n.basamakName4,
  };

  /// "Basamağı değiştir": the four steps; the parent picks one.
  Future<void> _changeBasamak() async {
    final current = s.basamak;
    final picked = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: SegColors.familyCanvas,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(SegSpace.s4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var level = Basamak.min; level <= Basamak.max; level++) ...[
                if (level > Basamak.min) const SizedBox(height: SegSpace.s2),
                PictureOption(
                  key: ValueKey('basamak-option-$level'),
                  label: '${_basamakName(level)}\n${_basamakInfo(level)}',
                  picture: Center(
                    child: Text('$level', style: SegText.display),
                  ),
                  wide: true,
                  multiple: false,
                  selected: current == level,
                  onTap: () => Navigator.of(context).pop(level),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    if (picked == null || picked == current) return;
    s.unlockFamily();
    await s.setBasamak(picked);
    if (mounted) setState(() {});
  }

  Widget _handoff() => _frame(
    fit: true,
    children: [
      const SizedBox(height: SegSpace.s3),
      const SizedBox(height: 200, child: RotatePhoneIllustration()),
      const SizedBox(height: SegSpace.s5),
      Text(
        l10n.onboardingReadyTitle(_nickname),
        key: const ValueKey('final-ready-title'),
        textAlign: TextAlign.center,
        style: SegText.display.copyWith(fontSize: 32, color: SegColors.ink),
      ),
      const SizedBox(height: SegSpace.s3),
      Text(
        l10n.obHandoffBody,
        textAlign: TextAlign.center,
        style: SegText.heading.copyWith(color: SegColors.ink),
      ),
      if (s.basamak case final level?) ...[
        const SizedBox(height: SegSpace.s3),
        Text(
          l10n.basamakStart(level),
          key: const ValueKey('final-basamak'),
          textAlign: TextAlign.center,
          style: SegText.label.copyWith(color: SegColors.ink),
        ),
        Text(
          _basamakInfo(level),
          textAlign: TextAlign.center,
          style: SegText.body.copyWith(color: SegColors.inkSoft),
        ),
        Center(
          child: TextButton(
            key: const ValueKey('final-basamak-change'),
            onPressed: _changeBasamak,
            child: Text(l10n.basamakChange),
          ),
        ),
      ],
      const SizedBox(height: SegSpace.s2),
      Text(
        l10n.obHandoffNote,
        textAlign: TextAlign.center,
        style: SegText.body.copyWith(color: SegColors.inkSoft),
      ),
    ],
    primary: _continue(
      key: const ValueKey('final-play'),
      label: l10n.onboardingPlay,
      onPressed: finish,
    ),
  );

  @override
  Widget build(BuildContext context) {
    // Signed in with a started trial (or Premium): the offer is done.
    if (step == OnboardingStep.trial &&
        s.accountReady &&
        s.accountGatePassed &&
        !_leavingOffer) {
      _leavingOffer = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && step == OnboardingStep.trial) _next();
      });
    }
    final page = switch (step) {
      OnboardingStep.welcome => _welcome(),
      OnboardingStep.child => _child(),
      OnboardingStep.purpose => _purpose(),
      OnboardingStep.skills => _skills(),
      OnboardingStep.question => _question(),
      OnboardingStep.goal => _goal(),
      OnboardingStep.trial => _trial(),
      OnboardingStep.handoff => _handoff(),
    };
    final reduced = _reduced;
    final current = ValueKey('${step.name}-$question');
    // System Back walks back through the steps; only the first step leaves.
    return PopScope(
      canPop: step == OnboardingStep.welcome,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !saving) _back();
      },
      child: AnimatedSwitcher(
        duration: reduced ? Duration.zero : SegMotion.appear,
        // The new page slides in a little (from the right going forward,
        // from the left going back) while the old one fades out.
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: child.key == current
              ? SlideTransition(
                  position:
                      Tween(
                        begin: Offset(_forward ? .12 : -.12, 0),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                  child: child,
                )
              : child,
        ),
        child: KeyedSubtree(key: current, child: page),
      ),
    );
  }
}
