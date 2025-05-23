part of '../calculator_page.dart';

class AnimatedGradientRing extends StatelessWidget {
  final double progress;
  final double size;
  final double stroke;
  final List<Color> colors;
  final Color bgColor;
  final Duration duration;

  const AnimatedGradientRing({
    Key? key,
    required this.progress,
    this.size = 200,
    this.stroke = 22,
    this.colors = const [AppColors.green, AppColors.purple],
    this.bgColor = const Color(0x26FFFFFF),
    this.duration = const Duration(milliseconds: 600),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: progress.clamp(0.0, 1.0)),
      duration: duration,
      builder:
          (_, value, __) => SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: _RingPainter(
                progress: value,
                stroke: stroke,
                colors: colors,
                bgColor: bgColor,
              ),
            ),
          ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  final double stroke;
  final List<Color> colors;
  final Color bgColor;

  const _RingPainter({
    required this.progress,
    required this.stroke,
    required this.colors,
    required this.bgColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - stroke) / 2;
    final bgPaint =
        Paint()
          ..color = bgColor
          ..strokeWidth = stroke
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);
    if (progress <= 0) return;
    final capAngle = stroke / (2 * radius);
    final rect = Offset.zero & size;
    final shader = SweepGradient(
      startAngle: 0,
      endAngle: math.pi * 2,
      colors:
          progress >= 1.0
              ? [colors.first, colors.last, colors.first]
              : [colors.first, colors.last, colors.last],
      stops: progress >= 1.0 ? [0.0, 0.5, 1.0] : [0.0, progress, 1.0],
      transform: GradientRotation(-math.pi / 2),
    ).createShader(rect);
    final fgPaint =
        Paint()
          ..shader = shader
          ..strokeWidth = stroke
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;
    if (progress < 1.0) {
      final startAngle = -math.pi / 2 + capAngle;
      final sweepAngle = math.max(0.0, math.pi * 2 * progress - capAngle * 2);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        fgPaint,
      );
    } else {
      canvas.drawCircle(center, radius, fgPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.progress != progress ||
      old.stroke != stroke ||
      old.bgColor != bgColor ||
      old.colors != colors;
}
