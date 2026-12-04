import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/app_state.dart';
import '../../app/theme/tokens.dart';
import 'park_scaffold.dart';

/// Sakin Köşe: a soft balloon slowly fills and empties; the child breathes
/// with it ("Nefes al", "Nefes ver"). The voice says it the first times
/// only, then the balloon goes on quietly. No goal, no end.
class CalmScreen extends StatefulWidget {
  final AppState state;
  const CalmScreen({super.key, required this.state});
  @override
  State<CalmScreen> createState() => _CalmScreenState();
}

class _CalmScreenState extends State<CalmScreen>
    with SingleTickerProviderStateMixin {
  static const _half = Duration(seconds: 4);
  AppState get s => widget.state;
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: _half,
  );
  bool _in = true;
  int _said = 0;

  @override
  void initState() {
    super.initState();
    s.enterGame();
    _breath.addStatusListener((status) {
      if (status == AnimationStatus.completed) _turn(false);
      if (status == AnimationStatus.dismissed) _turn(true);
    });
    _turn(true);
  }

  void _turn(bool breatheIn) {
    if (!mounted) return;
    setState(() => _in = breatheIn);
    // The voice guides the first three breaths, then lets the child be.
    if (_said < 6) {
      _said++;
      final lang = s.locale == 'en' ? 'en' : 'tr';
      unawaited(
        s.audio.playSequence([
          'assets/audio/$lang/prompts/${breatheIn ? 'breathe_in' : 'breathe_out'}.mp3',
        ]),
      );
    }
    if (breatheIn) {
      _breath.forward();
    } else {
      _breath.reverse();
    }
  }

  @override
  void dispose() {
    _breath.dispose();
    s.leaveGame();
    if (!s.inGame) s.audio.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = parkL10n(context, s);
    final reduced = s.reducedMotion || MediaQuery.disableAnimationsOf(context);
    return ParkScaffold(
      title: l10n.parkCalm,
      background: 'assets/illustrations/home/bg_park.jpg',
      onBack: () => context.go('/'),
      child: LayoutBuilder(
        builder: (context, box) {
          final big = box.maxHeight * .72;
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: AnimatedBuilder(
                    animation: _breath,
                    builder: (context, _) {
                      final t = Curves.easeInOut.transform(_breath.value);
                      // With less motion the balloon only changes colour.
                      final side = reduced ? big * .8 : big * (.5 + .5 * t);
                      return Container(
                        key: const ValueKey('calm-balloon'),
                        width: side,
                        height: side,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            center: const Alignment(-.3, -.35),
                            colors: [
                              Color.lerp(
                                const Color(0xFFD9D5F7),
                                const Color(0xFFC7E9F8),
                                t,
                              )!,
                              Color.lerp(
                                const Color(0xFF9C94E6),
                                const Color(0xFF63C6F4),
                                t,
                              )!,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF7C73DF,
                              ).withValues(alpha: .18),
                              blurRadius: side * .2,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: SegSpace.s3),
                child: Text(
                  _in ? l10n.parkBreatheIn : l10n.parkBreatheOut,
                  key: const ValueKey('calm-text'),
                  style: SegText.title,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
