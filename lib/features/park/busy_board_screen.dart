import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/app_state.dart';
import '../../app/theme/tokens.dart';
import '../../core/audio/audio_service.dart' show UiSound;
import 'park_scaffold.dart';

/// Meşgul Tahta: a wooden board with things to press, switch, slide and
/// spin, like the busy boards of a playroom. Each one answers with a soft
/// sound and a small change; there is no goal.
class BusyBoardScreen extends StatefulWidget {
  final AppState state;
  const BusyBoardScreen({super.key, required this.state});
  @override
  State<BusyBoardScreen> createState() => _BusyBoardScreenState();
}

class _BusyBoardScreenState extends State<BusyBoardScreen> {
  AppState get s => widget.state;
  bool _pressed = false, _lamp = false, _door = false;
  double _bead = 0, _gear = 0;
  int _beadStep = 0;

  @override
  void initState() {
    super.initState();
    s.enterGame();
  }

  @override
  void dispose() {
    s.leaveGame();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = parkL10n(context, s);
    return ParkScaffold(
      title: l10n.parkBusy,
      background: 'assets/illustrations/home/bg_park.jpg',
      onBack: () => context.go('/'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          SegSpace.s4,
          0,
          SegSpace.s4,
          SegSpace.s3,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFFF2C98A),
            borderRadius: BorderRadius.circular(SegRadius.lg),
            boxShadow: const [
              BoxShadow(color: Color(0x33A0662A), offset: Offset(0, 6)),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, box) {
              final unit = math.min(box.maxWidth / 4, box.maxHeight / 1.25);
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _button(unit),
                  _lampSwitch(unit),
                  _beadTrack(unit),
                  _spinner(unit),
                  _littleDoor(unit),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /// A big round button that goes down and lights up.
  Widget _button(double unit) => GestureDetector(
    key: const ValueKey('busy-button'),
    onTapDown: (_) {
      UiSound.tap();
      setState(() => _pressed = true);
    },
    onTapUp: (_) => setState(() => _pressed = false),
    onTapCancel: () => setState(() => _pressed = false),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 90),
      width: unit * .62,
      height: unit * .62,
      margin: EdgeInsets.only(top: _pressed ? 6 : 0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _pressed ? const Color(0xFFFF8A32) : const Color(0xFFE5534B),
        border: Border.all(color: const Color(0xFFFFF6EA), width: unit * .05),
        boxShadow: [
          if (!_pressed)
            const BoxShadow(color: Color(0x55902A1F), offset: Offset(0, 6)),
        ],
      ),
    ),
  );

  /// A light switch and the lamp above it.
  Widget _lampSwitch(double unit) => GestureDetector(
    key: const ValueKey('busy-switch'),
    onTap: () {
      UiSound.tap();
      setState(() => _lamp = !_lamp);
    },
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: unit * .34,
          height: unit * .34,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _lamp ? const Color(0xFFFFC546) : const Color(0xFFFFF6EA),
            boxShadow: [
              if (_lamp)
                BoxShadow(
                  color: const Color(0xFFFFC546).withValues(alpha: .6),
                  blurRadius: unit * .2,
                ),
            ],
          ),
        ),
        SizedBox(height: unit * .1),
        Container(
          width: unit * .3,
          height: unit * .46,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF6EA),
            borderRadius: BorderRadius.circular(unit * .06),
          ),
          alignment: _lamp ? Alignment.topCenter : Alignment.bottomCenter,
          padding: EdgeInsets.all(unit * .04),
          child: Container(
            width: unit * .14,
            height: unit * .2,
            decoration: BoxDecoration(
              color: const Color(0xFF1687D9),
              borderRadius: BorderRadius.circular(unit * .04),
            ),
          ),
        ),
      ],
    ),
  );

  /// A bead on a wire, pulled from end to end; it clicks along the way.
  Widget _beadTrack(double unit) {
    final length = unit * .9;
    final bead = unit * .22;
    return SizedBox(
      width: bead,
      height: length,
      child: GestureDetector(
        key: const ValueKey('busy-bead'),
        onVerticalDragUpdate: (d) {
          final next = (_bead + d.delta.dy / (length - bead)).clamp(0.0, 1.0);
          final step = (next * 4).round();
          if (step != _beadStep) UiSound.tap();
          setState(() {
            _bead = next;
            _beadStep = step;
          });
        },
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned.fill(
              child: Center(
                child: Container(
                  width: unit * .04,
                  decoration: BoxDecoration(
                    color: const Color(0xFF8E6A4E),
                    borderRadius: BorderRadius.circular(unit),
                  ),
                ),
              ),
            ),
            Positioned(
              top: _bead * (length - bead),
              child: Container(
                width: bead,
                height: bead,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF10B7B0),
                  boxShadow: [
                    BoxShadow(color: Color(0x33000000), offset: Offset(0, 3)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// A gear that turns with the finger.
  Widget _spinner(double unit) => GestureDetector(
    key: const ValueKey('busy-gear'),
    onPanUpdate: (d) => setState(() => _gear += (d.delta.dx + d.delta.dy) / 60),
    onTap: () {
      UiSound.tap();
      setState(() => _gear += math.pi / 4);
    },
    child: Transform.rotate(
      angle: _gear,
      child: Icon(
        Icons.settings_rounded,
        size: unit * .7,
        color: const Color(0xFF7C73DF),
      ),
    ),
  );

  /// A little door that opens on a smiling sun.
  Widget _littleDoor(double unit) => GestureDetector(
    key: const ValueKey('busy-door'),
    onTap: () {
      UiSound.tap();
      setState(() => _door = !_door);
    },
    child: SizedBox(
      width: unit * .5,
      height: unit * .62,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFFFF6EA),
                borderRadius: BorderRadius.circular(unit * .06),
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.wb_sunny_rounded,
                size: unit * .32,
                color: const Color(0xFFFFC546),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            left: 0,
            top: 0,
            bottom: 0,
            width: _door ? unit * .1 : unit * .5,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF6CC66B),
                borderRadius: BorderRadius.circular(unit * .06),
              ),
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: unit * .04),
              child: _door
                  ? null
                  : Container(
                      width: unit * .06,
                      height: unit * .06,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFC546),
                        shape: BoxShape.circle,
                      ),
                    ),
            ),
          ),
        ],
      ),
    ),
  );
}
