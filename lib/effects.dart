import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import 'theme.dart';

/// Slowly drifting colour glows over a faint grid.
class GlowBackground extends StatefulWidget {
  const GlowBackground({super.key});

  @override
  State<GlowBackground> createState() => _GlowBackgroundState();
}

class _GlowBackgroundState extends State<GlowBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 18));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(painter: _GlowPainter(_controller), size: Size.infinite),
    );
  }
}

class _GlowPainter extends CustomPainter {
  _GlowPainter(this.t) : super(repaint: t);
  final Animation<double> t;

  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()..color = border.withValues(alpha: 0.35);
    for (double x = 0; x < size.width; x += 48) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (double y = 0; y < size.height; y += 48) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final a = t.value * 2 * pi;
    void glow(Color color, Offset centre) {
      final radius = size.shortestSide * 0.6;
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [color.withValues(alpha: 0.22), color.withValues(alpha: 0)],
        ).createShader(Rect.fromCircle(center: centre, radius: radius));
      canvas.drawCircle(centre, radius, paint);
    }

    glow(violet, Offset(size.width * (0.2 + 0.1 * sin(a)), size.height * (0.3 + 0.1 * cos(a))));
    glow(green, Offset(size.width * (0.85 + 0.08 * cos(a)), size.height * (0.2 + 0.15 * sin(a))));
    glow(cyan, Offset(size.width * (0.6 + 0.15 * sin(a)), size.height * (0.85 + 0.08 * cos(a))));
  }

  @override
  bool shouldRepaint(_GlowPainter oldDelegate) => false;
}

/// Types and deletes each phrase in turn, like a terminal.
class Typewriter extends StatefulWidget {
  const Typewriter({super.key, required this.phrases, required this.style});
  final List<String> phrases;
  final TextStyle style;

  @override
  State<Typewriter> createState() => _TypewriterState();
}

class _TypewriterState extends State<Typewriter> {
  Timer? _timer;
  int _phrase = 0;
  int _length = 0;
  int _pause = 0;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 70), (_) => _tick());
  }

  void _tick() {
    if (_pause > 0) {
      _pause--;
      return;
    }
    setState(() {
      final current = widget.phrases[_phrase];
      if (_deleting) {
        _length--;
        if (_length == 0) {
          _deleting = false;
          _phrase = (_phrase + 1) % widget.phrases.length;
        }
      } else {
        _length++;
        if (_length == current.length) {
          _deleting = true;
          _pause = 22;
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.phrases[_phrase].substring(0, _length);
    return Text('> ${text}_', style: widget.style);
  }
}

/// Fades and slides its child in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child});
  final Widget child;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  ScrollPosition? _position;
  bool _visible = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_visible || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * 0.92) {
      setState(() => _visible = true);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 700);
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: duration,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : const Offset(0, 0.08),
        duration: duration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// A card that lifts and glows on mouse hover.
class HoverCard extends StatefulWidget {
  const HoverCard({super.key, required this.child, this.accent = green, this.onTap});
  final Widget child;
  final Color accent;
  final VoidCallback? onTap;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: surface.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _hover ? widget.accent : border),
            boxShadow: [
              if (_hover)
                BoxShadow(color: widget.accent.withValues(alpha: 0.25), blurRadius: 30),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}
