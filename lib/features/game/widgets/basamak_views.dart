import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../app/theme/tokens.dart';
import '../../../app/ui/components.dart';
import '../../../app/ui/game_object.dart';
import '../../../core/content/child_cast.dart';
import '../../../core/content/content_repository.dart';
import '../../../l10n/scoped_localizations.dart';
import '../round_spec.dart';
import 'round_choices_view.dart';

// Views of the games of the Basamak update (Yunus, 4 December 2026).

/// A calm card that holds one object (open card, tile, slot).
class _Tile extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color border;
  final double radius;
  const _Tile({
    required this.child,
    this.color = Colors.white,
    this.border = SegColors.line,
    this.radius = SegRadius.md,
  });
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: border, width: 2),
      boxShadow: [
        BoxShadow(
          color: SegColors.ink.withValues(alpha: .06),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: child,
  );
}

/// A short side-to-side shake for a wrong tap.
class _Shake extends StatelessWidget {
  final int serial;
  final Widget child;
  const _Shake({required this.serial, required this.child});
  @override
  Widget build(BuildContext context) => serial == 0
      ? child
      : TweenAnimationBuilder<double>(
          key: ValueKey('shake-$serial'),
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 360),
          builder: (context, t, child) => Transform.translate(
            offset: Offset(math.sin(t * math.pi * 4) * 8 * (1 - t), 0),
            child: child,
          ),
          child: child,
        );
}

// ------------------------------------------------------------ Eşini Bul --

/// "Eşini Bul": every card is shown open first, then they turn; two cards
/// with the same picture stay open. The board ends the round.
class MemoryBoard extends StatefulWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  const MemoryBoard({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
  });
  @override
  State<MemoryBoard> createState() => _MemoryBoardState();
}

class _MemoryBoardState extends State<MemoryBoard> {
  late List<ContentItem> cards;
  final Set<int> matched = {}, open = {};
  bool preview = true, busy = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final items = widget.spec.choices;
    cards = [...items, ...items]
      ..shuffle(math.Random(widget.hint.generation * 31 + items.length));
    // Open long enough to look at every pair, then they turn.
    _timer = Timer(
      Duration(milliseconds: 1800 + 600 * items.length),
      () => mounted ? setState(() => preview = false) : null,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void tap(int i) {
    if (preview || busy || matched.contains(i) || open.contains(i)) return;
    setState(() => open.add(i));
    if (open.length < 2) return;
    final [a, b] = open.toList();
    if (cards[a].id == cards[b].id) {
      setState(() {
        matched.addAll([a, b]);
        open.clear();
      });
      if (matched.length == cards.length) {
        widget.callbacks.onSelect(widget.spec.target);
      } else if (cards[a].audioFor(widget.hint.locale) case final String cue) {
        widget.callbacks.onSay?.call([cue]);
      }
      return;
    }
    busy = true;
    _timer = Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        open.clear();
        busy = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final count = cards.length;
    final columns = count <= 4 ? count : (count / 2).ceil();
    final rows = (count / columns).ceil();
    return LayoutBuilder(
      builder: (context, box) {
        const gap = SegSpace.s3;
        final side = math.min(
          (box.maxWidth - gap * (columns - 1)) / columns,
          (box.maxHeight - gap * (rows - 1)) / rows,
        );
        return Center(
          child: Wrap(
            spacing: gap,
            runSpacing: gap,
            alignment: WrapAlignment.center,
            children: [
              for (var i = 0; i < count; i++)
                SizedBox.square(
                  dimension: side,
                  child: _MemoryCard(
                    key: ValueKey('memory-card-$i'),
                    item: cards[i],
                    faceUp: preview || open.contains(i) || matched.contains(i),
                    matched: matched.contains(i),
                    onTap: () => tap(i),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _MemoryCard extends StatelessWidget {
  final ContentItem item;
  final bool faceUp, matched;
  final VoidCallback onTap;
  const _MemoryCard({
    super.key,
    required this.item,
    required this.faceUp,
    required this.matched,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: TweenAnimationBuilder<double>(
      tween: Tween(end: faceUp ? 0 : 1),
      duration: const Duration(milliseconds: 280),
      builder: (context, t, _) {
        final showFace = t < .5;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()..rotateY(t * math.pi),
          child: showFace
              ? _Tile(
                  border: matched ? SegColors.turquoise : SegColors.line,
                  child: Padding(
                    padding: const EdgeInsets.all(SegSpace.s2),
                    child: ItemVisual(item),
                  ),
                )
              : Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..rotateY(math.pi),
                  child: const _Tile(
                    color: SegColors.primarySoft,
                    border: SegColors.sky,
                    child: Center(
                      child: Icon(
                        Icons.star_rounded,
                        color: SegColors.sky,
                        size: 40,
                      ),
                    ),
                  ),
                ),
        );
      },
    ),
  );
}

// ------------------------------------------------------ Nereye Bakıyor? --

/// The child in the middle looks at one of the objects around; tap it.
/// [RoundSpec.extras]: 'look' = the picture (left looking), 'mirror' = true
/// when it is turned to look right, 'slots' = item id → slot (0..5: left
/// top, left middle, left bottom, right top, right middle, right bottom).
class GazeView extends StatelessWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  const GazeView({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
  });

  static const _places = [
    Alignment(-.95, -.85),
    Alignment(-.95, 0),
    Alignment(-.95, .85),
    Alignment(.95, -.85),
    Alignment(.95, 0),
    Alignment(.95, .85),
  ];

  @override
  Widget build(BuildContext context) {
    final slots = (spec.extras['slots'] as Map?)?.cast<String, int>() ?? {};
    final look = spec.extras['look'] as String;
    final mirror = spec.extras['mirror'] == true;
    return LayoutBuilder(
      builder: (context, box) {
        final side = math.min(box.maxHeight * .46, box.maxWidth * .24);
        return Stack(
          children: [
            Align(
              child: SizedBox.square(
                dimension: math.min(box.maxHeight * .9, box.maxWidth * .4),
                child: Transform.flip(
                  flipX: mirror,
                  child: PhotoVisual(ChildCast.of(look)),
                ),
              ),
            ),
            for (final item in spec.choices)
              if (slots[item.id] case final int slot)
                Align(
                  alignment: _places[slot],
                  child: SizedBox.square(
                    dimension: side,
                    child: Stack(
                      children: [
                        if (hint.celebrating && item.id == spec.target.id)
                          const Positioned.fill(
                            child: ObjectHalo(color: SegColors.successGlow),
                          ),
                        if (!hint.celebrating &&
                            hint.level >= 2 &&
                            item.id == spec.target.id)
                          const Positioned.fill(
                            child: ObjectHalo(color: SegColors.hintGlow),
                          ),
                        Positioned.fill(
                          child: PressableObject(
                            key: ValueKey('gaze-${item.id}'),
                            onTap: hint.celebrating
                                ? null
                                : () => callbacks.onSelect(item),
                            child: ItemVisual(
                              item,
                              alignment: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        );
      },
    );
  }
}

// ----------------------------------------------------------- Sen de Yap --

/// The child does what Ali (Ayşe) does; a grown-up taps "Yaptı!". There is
/// no wrong answer and nothing is scored.
class ImitateView extends StatelessWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  const ImitateView({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
  });
  @override
  Widget build(BuildContext context) {
    final l10n = scopedLocalizations(context, hint.locale);
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: StagedObject(
            child: ItemVisual(spec.target, alignment: Alignment.bottomCenter),
          ),
        ),
        const SizedBox(width: SegSpace.s5),
        Expanded(
          flex: 2,
          child: Center(
            child: AnimatedOpacity(
              duration: SegMotion.appear,
              opacity: hint.celebrating ? .4 : 1,
              child: SegButton(
                key: const ValueKey('imitate-done'),
                label: l10n.gameDidIt,
                icon: Icons.check_rounded,
                onPressed: hint.celebrating
                    ? null
                    : () => callbacks.onSelect(spec.target),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------------------------------------------------ Tracing --

/// Tracing: a faint guide (a line, a shape's outline, a digit or a letter)
/// and the child's finger draws over it. The round ends when most of the
/// guide is covered. A hand shows where to start at first and after six
/// quiet seconds. [RoundSpec.extras]: 'glyph' (text to trace) or 'path'
/// (a shape name).
class TraceBoard extends StatefulWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  final Color color;
  const TraceBoard({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
    this.color = SegColors.accent,
  });
  @override
  State<TraceBoard> createState() => _TraceBoardState();
}

class _TraceBoardState extends State<TraceBoard> {
  final List<List<Offset>> strokes = [];
  List<Offset> targets = const [];
  final Set<int> covered = {};
  Size? _size;
  bool done = false, idle = true;
  Timer? _idle;

  String? get glyph => widget.spec.extras['glyph'] as String?;
  String? get shape => widget.spec.extras['path'] as String?;

  @override
  void initState() {
    super.initState();
    _armIdle();
  }

  @override
  void dispose() {
    _idle?.cancel();
    super.dispose();
  }

  void _armIdle() {
    _idle?.cancel();
    _idle = Timer(const Duration(seconds: 6), () {
      if (mounted && !done) setState(() => idle = true);
    });
  }

  double get _reach => (_size?.shortestSide ?? 300) * .085;

  Future<void> _prepare(Size size) async {
    if (_size == size) return;
    _size = size;
    final points = glyph != null
        ? await _glyphPoints(size)
        : _pathPoints(guidePath(shape ?? 'line', size));
    // Called from build: the new points come in after this frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _size != size) return;
      setState(() {
        targets = points;
        covered.clear();
      });
    });
  }

  /// Points inside the glyph, on a grid (read from a drawing of it).
  Future<List<Offset>> _glyphPoints(Size size) async {
    final painter = _glyphPainter(size, Colors.black);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    painter.paint(canvas, _glyphOrigin(painter, size));
    final image = await recorder.endRecording().toImage(
      size.width.ceil(),
      size.height.ceil(),
    );
    final data = await image.toByteData();
    image.dispose();
    if (data == null) return const [];
    final step = math.max(6.0, size.shortestSide / 28);
    final points = <Offset>[];
    for (var y = step / 2; y < size.height; y += step) {
      for (var x = step / 2; x < size.width; x += step) {
        final i = (y.floor() * size.width.ceil() + x.floor()) * 4 + 3;
        if (i < data.lengthInBytes && data.getUint8(i) > 128) {
          points.add(Offset(x, y));
        }
      }
    }
    return points;
  }

  TextPainter _glyphPainter(Size size, Color color) => TextPainter(
    text: TextSpan(
      text: glyph,
      // A painter does not inherit the app's font: name it.
      style: SegText.display.copyWith(
        fontFamily: 'Nunito',
        fontSize: size.height * .78,
        height: 1,
        color: color,
      ),
    ),
    textDirection: TextDirection.ltr,
  )..layout();

  Offset _glyphOrigin(TextPainter p, Size size) =>
      Offset((size.width - p.width) / 2, (size.height - p.height) / 2);

  List<Offset> _pathPoints(Path path) {
    final points = <Offset>[];
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 10) {
        points.add(metric.getTangentForOffset(d)!.position);
      }
    }
    return points;
  }

  void _add(Offset p) {
    if (done) return;
    strokes.last.add(p);
    final reach = _reach;
    for (var i = 0; i < targets.length; i++) {
      if (!covered.contains(i) && (targets[i] - p).distance <= reach) {
        covered.add(i);
      }
    }
    setState(() {});
    if (targets.isNotEmpty && covered.length / targets.length >= .8) {
      done = true;
      _idle?.cancel();
      widget.callbacks.onSelect(widget.spec.target);
    }
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = Size(
        math.min(box.maxWidth, box.maxHeight * 1.4),
        box.maxHeight,
      );
      unawaited(_prepare(size));
      final start = targets.isEmpty ? null : targets.first;
      return Center(
        child: SizedBox.fromSize(
          size: size,
          child: GestureDetector(
            onPanStart: (d) {
              _armIdle();
              setState(() {
                idle = false;
                strokes.add([d.localPosition]);
              });
              _add(d.localPosition);
            },
            onPanUpdate: (d) => _add(d.localPosition),
            onPanEnd: (_) => _armIdle(),
            child: Stack(
              children: [
                Positioned.fill(
                  child: _Tile(
                    radius: SegRadius.lg,
                    child: CustomPaint(
                      painter: _TracePainter(
                        glyph: glyph == null
                            ? null
                            : _glyphPainter(
                                size,
                                SegColors.inkFaint.withValues(alpha: .35),
                              ),
                        glyphOrigin: glyph == null
                            ? Offset.zero
                            : _glyphOrigin(
                                _glyphPainter(size, Colors.black),
                                size,
                              ),
                        guide: glyph == null
                            ? guidePath(shape ?? 'line', size)
                            : null,
                        strokes: strokes,
                        color: widget.color,
                        width: _reach * 1.3,
                      ),
                    ),
                  ),
                ),
                if (start != null && idle && !done)
                  Positioned(
                    left: start.dx - 28,
                    top: start.dy - 8,
                    child: const IgnorePointer(child: _PulsingHand()),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );

  /// The guide of a line or a shape, filling [size] with a margin.
  static Path guidePath(String name, Size size) {
    final r = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: size.width * .72,
      height: size.height * .72,
    );
    final s = Rect.fromCenter(
      center: r.center,
      width: r.shortestSide,
      height: r.shortestSide,
    );
    final path = Path();
    switch (name) {
      case 'circle':
        path.addOval(s);
      case 'oval':
        path.addOval(
          Rect.fromCenter(
            center: r.center,
            width: r.width,
            height: r.height * .7,
          ),
        );
      case 'square':
        path.addRect(s);
      case 'rectangle':
        path.addRect(
          Rect.fromCenter(
            center: r.center,
            width: r.width,
            height: r.height * .62,
          ),
        );
      case 'triangle':
        path
          ..moveTo(s.bottomLeft.dx, s.bottomLeft.dy)
          ..lineTo(s.topCenter.dx, s.topCenter.dy)
          ..lineTo(s.bottomRight.dx, s.bottomRight.dy)
          ..close();
      case 'rhombus':
        path
          ..moveTo(s.centerLeft.dx, s.centerLeft.dy)
          ..lineTo(s.topCenter.dx, s.topCenter.dy)
          ..lineTo(s.centerRight.dx, s.centerRight.dy)
          ..lineTo(s.bottomCenter.dx, s.bottomCenter.dy)
          ..close();
      case 'zigzag':
        path.moveTo(r.left, r.bottom);
        for (var i = 1; i <= 4; i++) {
          path.lineTo(r.left + r.width * i / 4, i.isOdd ? r.top : r.bottom);
        }
      case 'wave':
        path.moveTo(r.left, r.center.dy);
        for (var i = 0; i < 2; i++) {
          final x = r.left + r.width * i / 2;
          path.cubicTo(
            x + r.width / 8,
            r.top, //
            x + r.width * 3 / 8,
            r.bottom,
            x + r.width / 2,
            r.center.dy,
          );
        }
      default:
        path
          ..moveTo(r.left, r.center.dy)
          ..lineTo(r.right, r.center.dy);
    }
    return path;
  }
}

class _TracePainter extends CustomPainter {
  final TextPainter? glyph;
  final Offset glyphOrigin;
  final Path? guide;
  final List<List<Offset>> strokes;
  final Color color;
  final double width;
  _TracePainter({
    required this.glyph,
    required this.glyphOrigin,
    required this.guide,
    required this.strokes,
    required this.color,
    required this.width,
  });
  @override
  void paint(Canvas canvas, Size size) {
    glyph?.paint(canvas, glyphOrigin);
    if (guide case final path?) {
      final dash = Paint()
        ..color = SegColors.inkFaint.withValues(alpha: .55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round;
      for (final metric in path.computeMetrics()) {
        for (var d = 0.0; d < metric.length; d += 26) {
          canvas.drawPath(metric.extractPath(d, d + 12), dash);
        }
      }
    }
    final ink = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final stroke in strokes) {
      if (stroke.length == 1) {
        canvas.drawCircle(
          stroke.first,
          width / 2,
          ink..style = PaintingStyle.fill,
        );
        ink.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final p in stroke.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(path, ink);
    }
  }

  @override
  bool shouldRepaint(_TracePainter old) => true;
}

/// A hand that taps softly where to start.
class _PulsingHand extends StatefulWidget {
  const _PulsingHand();
  @override
  State<_PulsingHand> createState() => _PulsingHandState();
}

class _PulsingHandState extends State<_PulsingHand>
    with SingleTickerProviderStateMixin {
  late final AnimationController c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);
  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(
    scale: Tween(begin: .9, end: 1.1).animate(c),
    child: const Icon(
      Icons.touch_app_rounded,
      size: 56,
      color: SegColors.primary,
    ),
  );
}

// ---------------------------------------------------- Büyükten Küçüğe --

/// The same object in different sizes; tap them from the biggest to the
/// smallest. Each right tap puts it in the row above.
class SizeOrderView extends StatefulWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  const SizeOrderView({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
  });
  @override
  State<SizeOrderView> createState() => _SizeOrderViewState();
}

class _SizeOrderViewState extends State<SizeOrderView> {
  late final List<double> sizes = [
    for (final x in (widget.spec.extras['sizes'] as List))
      (x as num).toDouble(),
  ];
  late final List<int> order = List.generate(sizes.length, (i) => i)
    ..shuffle(math.Random(widget.hint.generation));
  final List<int> placed = [];
  int shakeFor = -1, shake = 0;

  void tap(int index) {
    if (placed.contains(index) || widget.hint.celebrating) return;
    final remaining = [
      for (var i = 0; i < sizes.length; i++)
        if (!placed.contains(i)) i,
    ];
    final biggest = remaining.reduce((a, b) => sizes[a] >= sizes[b] ? a : b);
    if (index != biggest) {
      setState(() {
        shakeFor = index;
        shake++;
      });
      return;
    }
    setState(() => placed.add(index));
    if (placed.length == sizes.length) {
      widget.callbacks.onSelect(widget.spec.target);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.spec.stimulus!;
    return LayoutBuilder(
      builder: (context, box) {
        final cell = math.min(
          box.maxWidth / (sizes.length + .5),
          box.maxHeight * .42,
        );
        Widget object(int i, {bool hint = false}) => SizedBox.square(
          dimension: cell,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: SizedBox.square(
              dimension: cell * sizes[i],
              child: Stack(
                children: [
                  if (hint)
                    const Positioned.fill(
                      child: ObjectHalo(color: SegColors.hintGlow),
                    ),
                  Positioned.fill(
                    child: ItemVisual(item, alignment: Alignment.bottomCenter),
                  ),
                ],
              ),
            ),
          ),
        );
        final remaining = [
          for (final i in order)
            if (!placed.contains(i)) i,
        ];
        final biggest = remaining.isEmpty
            ? -1
            : remaining.reduce((a, b) => sizes[a] >= sizes[b] ? a : b);
        return Column(
          children: [
            // The row being built, biggest first.
            Expanded(
              child: _Tile(
                color: SegColors.surfaceMuted,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var k = 0; k < sizes.length; k++)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: SegSpace.s2,
                        ),
                        child: k < placed.length
                            ? object(placed[k])
                            : SizedBox.square(
                                dimension: cell,
                                child: Center(
                                  child: Container(
                                    width: cell * .5,
                                    height: 6,
                                    decoration: BoxDecoration(
                                      color: SegColors.line,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                  ),
                                ),
                              ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: SegSpace.s4),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final i in remaining)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: SegSpace.s2,
                      ),
                      child: _Shake(
                        serial: shakeFor == i ? shake : 0,
                        child: PressableObject(
                          key: ValueKey('size-$i'),
                          onTap: () => tap(i),
                          child: object(
                            i,
                            hint: widget.hint.level >= 2 && i == biggest,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// --------------------------------------------------------- Saati Kuralım --

/// A clock with the minute hand on twelve; the hour hand is turned with a
/// finger to the asked hour ([RoundSpec.extras] 'hour', 1–12).
class ClockView extends StatefulWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  const ClockView({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
  });
  @override
  State<ClockView> createState() => _ClockViewState();
}

class _ClockViewState extends State<ClockView> {
  late double angle = _angleOf(((widget.spec.extras['hour'] as int) + 5) % 12);
  bool done = false;
  int get hour => widget.spec.extras['hour'] as int;

  static double _angleOf(int hour) => (hour % 12) / 12 * 2 * math.pi;

  void _turn(Offset local, Size size) {
    if (done) return;
    final v = local - size.center(Offset.zero);
    setState(
      () => angle = (math.atan2(v.dx, -v.dy) + 2 * math.pi) % (2 * math.pi),
    );
  }

  void _release() {
    if (done) return;
    // Snaps to the nearest hour; right when it is the asked one.
    final nearest = (angle / (2 * math.pi) * 12).round() % 12;
    setState(() => angle = _angleOf(nearest));
    if (nearest == hour % 12) {
      done = true;
      widget.callbacks.onSelect(widget.spec.target);
    }
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final side = math.min(box.maxWidth, box.maxHeight);
      final size = Size.square(side);
      return Center(
        child: SizedBox.fromSize(
          size: size,
          child: GestureDetector(
            onPanStart: (d) => _turn(d.localPosition, size),
            onPanUpdate: (d) => _turn(d.localPosition, size),
            onPanEnd: (_) => _release(),
            onTapUp: (d) {
              _turn(d.localPosition, size);
              _release();
            },
            child: CustomPaint(
              key: const ValueKey('clock-face'),
              painter: ClockPainter(
                hourAngle: angle,
                hintHour: widget.hint.level >= 2 && !done ? hour : null,
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// A calm round clock face with the numbers 1–12.
class ClockPainter extends CustomPainter {
  final double hourAngle;
  final int? hintHour;
  ClockPainter({required this.hourAngle, this.hintHour});
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 * .94;
    canvas.drawCircle(
      c + const Offset(0, 4),
      r,
      Paint()..color = SegColors.ink.withValues(alpha: .08),
    );
    canvas.drawCircle(c, r, Paint()..color = Colors.white);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = SegColors.sky
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * .06,
    );
    for (var h = 1; h <= 12; h++) {
      final a = h / 12 * 2 * math.pi;
      final p = c + Offset(math.sin(a), -math.cos(a)) * r * .76;
      if (hintHour == h) {
        canvas.drawCircle(p, r * .14, Paint()..color = SegColors.hintGlow);
      }
      final text = TextPainter(
        text: TextSpan(
          text: '$h',
          style: SegText.display.copyWith(
            fontFamily: 'Nunito',
            fontSize: r * .17,
            color: SegColors.ink,
            height: 1,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      text.paint(canvas, p - Offset(text.width / 2, text.height / 2));
    }
    void hand(double a, double length, double width, Color color) {
      canvas.drawLine(
        c,
        c + Offset(math.sin(a), -math.cos(a)) * length,
        Paint()
          ..color = color
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round,
      );
    }

    hand(0, r * .72, r * .045, SegColors.primary);
    hand(hourAngle, r * .5, r * .075, SegColors.accent);
    canvas.drawCircle(c, r * .06, Paint()..color = SegColors.ink);
  }

  @override
  bool shouldRepaint(ClockPainter old) =>
      old.hourAngle != hourAngle || old.hintHour != hintHour;
}

// -------------------------------------------------------- Kelimeyi Diz --

/// A picture and its word's letters mixed below; tap them in order to fill
/// the slots. [RoundSpec.extras] 'word' (as written in the app's language)
/// and 'letters' (letter → clip of its name, may be empty).
class WordBuildView extends StatefulWidget {
  final RoundSpec spec;
  final RoundCallbacks callbacks;
  final HintViewState hint;
  const WordBuildView({
    super.key,
    required this.spec,
    required this.callbacks,
    required this.hint,
  });
  @override
  State<WordBuildView> createState() => _WordBuildViewState();
}

class _WordBuildViewState extends State<WordBuildView> {
  late final String word = widget.spec.extras['word'] as String;
  late final List<String> letters = word.split('');
  late final List<int> tiles = List.generate(letters.length, (i) => i)
    ..shuffle(math.Random(widget.hint.generation + word.length));
  final List<int> placed = [];
  int shakeFor = -1, shake = 0;

  void tap(int i) {
    if (placed.contains(i) || widget.hint.celebrating) return;
    final next = placed.length;
    if (letters[i] != letters[next]) {
      setState(() {
        shakeFor = i;
        shake++;
      });
      return;
    }
    setState(() => placed.add(i));
    final clips = (widget.spec.extras['letters'] as Map?)
        ?.cast<String, String>();
    if (placed.length == letters.length) {
      widget.callbacks.onSelect(widget.spec.target);
    } else if (clips?[letters[i]] case final String clip when clip.isNotEmpty) {
      widget.callbacks.onSay?.call([clip]);
    }
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final cell = math.min(
        (box.maxWidth * .62) / (letters.length + .5),
        box.maxHeight * .3,
      );
      Widget letter(String text) => SizedBox.square(
        dimension: cell,
        child: _Tile(
          child: Center(
            child: Text(
              text,
              style: SegText.display.copyWith(
                fontSize: cell * .55,
                color: SegColors.ink,
                height: 1,
              ),
            ),
          ),
        ),
      );
      final remaining = [
        for (final i in tiles)
          if (!placed.contains(i)) i,
      ];
      final want = placed.length < letters.length ? letters[placed.length] : '';
      return Row(
        children: [
          Expanded(
            flex: 2,
            child: StagedObject(
              child: ItemVisual(
                widget.spec.stimulus ?? widget.spec.target,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),
          const SizedBox(width: SegSpace.s4),
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Wrap(
                  spacing: SegSpace.s2,
                  children: [
                    for (var k = 0; k < letters.length; k++)
                      k < placed.length
                          ? letter(letters[placed[k]])
                          : SizedBox.square(
                              dimension: cell,
                              child: const _Tile(
                                color: SegColors.surfaceMuted,
                                child: SizedBox.expand(),
                              ),
                            ),
                  ],
                ),
                SizedBox(height: cell * .5),
                Wrap(
                  spacing: SegSpace.s3,
                  runSpacing: SegSpace.s3,
                  children: [
                    for (final i in remaining)
                      _Shake(
                        serial: shakeFor == i ? shake : 0,
                        child: PressableObject(
                          key: ValueKey('word-tile-$i'),
                          onTap: () => tap(i),
                          child: Stack(
                            children: [
                              letter(letters[i]),
                              if (widget.hint.level >= 2 && letters[i] == want)
                                Positioned.fill(
                                  child: IgnorePointer(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          SegRadius.md,
                                        ),
                                        border: Border.all(
                                          color: SegColors.star,
                                          width: 4,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      );
    },
  );
}
