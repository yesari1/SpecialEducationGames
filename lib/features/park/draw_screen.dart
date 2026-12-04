import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/app_state.dart';
import '../../app/theme/tokens.dart';
import '../../core/audio/audio_service.dart' show UiSound;
import 'park_scaffold.dart';

const _crayons = [
  Color(0xFFE5534B), Color(0xFFFF8A32), Color(0xFFFFC546), Color(0xFF6CC66B), //
  Color(0xFF1687D9), Color(0xFF7C73DF), Color(0xFFE76F8E), Color(0xFF9B6A43),
];

/// Serbest Çizim: a white page and crayons. The finger draws; the bin
/// starts a new page. Nothing is right or wrong here.
class DrawScreen extends StatefulWidget {
  final AppState state;
  const DrawScreen({super.key, required this.state});
  @override
  State<DrawScreen> createState() => _DrawScreenState();
}

class _Stroke {
  final Color color;
  final List<Offset> points;
  _Stroke(this.color, this.points);
}

class _DrawScreenState extends State<DrawScreen> {
  AppState get s => widget.state;
  final _strokes = <_Stroke>[];
  Color _color = _crayons[5];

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
      title: l10n.parkDraw,
      background: 'assets/illustrations/home/bg_park.jpg',
      onBack: () => context.go('/'),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          SegSpace.s4,
          0,
          SegSpace.s4,
          SegSpace.s3,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(SegRadius.lg),
                child: ColoredBox(
                  color: Colors.white,
                  child: LayoutBuilder(
                    builder: (context, box) => GestureDetector(
                      key: const ValueKey('draw-page'),
                      onPanStart: (d) => setState(
                        () => _strokes.add(_Stroke(_color, [d.localPosition])),
                      ),
                      onPanUpdate: (d) =>
                          setState(() => _strokes.last.points.add(d.localPosition)),
                      child: CustomPaint(
                        size: Size(box.maxWidth, box.maxHeight),
                        painter: _StrokesPainter(
                          _strokes,
                          (box.biggest.shortestSide * .035).clamp(8.0, 22.0),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: SegSpace.s3),
            // The crayons in two columns, and the bin under them.
            LayoutBuilder(
              builder: (context, box) {
                final dot = ((box.maxHeight - SegSpace.s2 * 5) / 5).clamp(
                  32.0,
                  56.0,
                );
                return SizedBox(
                  width: dot * 2 + SegSpace.s2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Wrap(
                        spacing: SegSpace.s2,
                        runSpacing: SegSpace.s2,
                        children: [
                          for (final (i, c) in _crayons.indexed)
                            GestureDetector(
                              key: ValueKey('draw-crayon-$i'),
                              onTap: () {
                                UiSound.tap();
                                setState(() => _color = c);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: dot,
                                height: dot,
                                decoration: BoxDecoration(
                                  color: c,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: c == _color ? 5 : 2,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: c.withValues(alpha: .35),
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: SegSpace.s3),
                      IconButton.filledTonal(
                        key: const ValueKey('draw-clear'),
                        iconSize: dot * .6,
                        onPressed: _strokes.isEmpty
                            ? null
                            : () {
                                UiSound.tap();
                                setState(_strokes.clear);
                              },
                        icon: const Icon(Icons.delete_outline_rounded),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StrokesPainter extends CustomPainter {
  final List<_Stroke> strokes;
  final double width;
  _StrokesPainter(this.strokes, this.width);
  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      final paint = Paint()
        ..color = stroke.color
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      final p = stroke.points;
      if (p.length == 1) {
        canvas.drawCircle(p.first, width / 2, paint..style = PaintingStyle.fill);
        continue;
      }
      final path = Path()..moveTo(p.first.dx, p.first.dy);
      for (var i = 1; i < p.length; i++) {
        path.lineTo(p[i].dx, p[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  // The strokes list changes in place, so always repaint.
  @override
  bool shouldRepaint(_StrokesPainter old) => true;
}
