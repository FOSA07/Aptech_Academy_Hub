import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme.dart';

// Animated circular progress chart widget
class AnimatedCircularChart extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final double size;
  final double strokeWidth;
  final Color activeColor;
  final Color inactiveColor;

  const AnimatedCircularChart({
    super.key,
    required this.progress,
    this.size = 140.0,
    this.strokeWidth = 14.0,
    this.activeColor = AppTheme.accentAmber,
    this.inactiveColor = AppTheme.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.0, end: progress),
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeOutBack,
      builder: (context, animProgress, child) {
        return SizedBox(
          width: size,
          height: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size(size, size),
                painter: _CircularProgressPainter(
                  progress: animProgress,
                  strokeWidth: strokeWidth,
                  activeColor: activeColor,
                  inactiveColor: inactiveColor,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${(animProgress * 100).toStringAsFixed(0)}%",
                    style: TextStyle(
                      fontSize: size * 0.22,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                  Text(
                    "Completed",
                    style: TextStyle(
                      fontSize: size * 0.08,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircularProgressPainter extends CustomPainter {
  final double progress;
  final double strokeWidth;
  final Color activeColor;
  final Color inactiveColor;

  _CircularProgressPainter({
    required this.progress,
    required this.strokeWidth,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    // 1. Draw inactive background ring
    final inactivePaint = Paint()
      ..color = inactiveColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, inactivePaint);

    // 2. Draw active progress ring
    final activePaint = Paint()
      ..shader = LinearGradient(
        colors: [activeColor, activeColor.withAlpha(180)],
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Convert progress double to radians (starting from top center, which is -pi/2)
    final double sweepAngle = progress * 2 * pi;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      sweepAngle,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}

// Custom Bar Chart widget using CustomPainter
class WeeklyActivityChart extends StatelessWidget {
  final List<double> weeklyScores; // 7 values representing scores/activities
  final List<String> weekdays = const ["M", "T", "W", "T", "F", "S", "S"];

  const WeeklyActivityChart({
    super.key,
    required this.weeklyScores,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Weekly Activity (hrs)",
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 120,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(weeklyScores.length, (index) {
              final score = weeklyScores[index];
              return Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0.0, end: score),
                        duration: Duration(milliseconds: 800 + (index * 100)),
                        curve: Curves.easeOutCubic,
                        builder: (context, animValue, child) {
                          return CustomPaint(
                            size: const Size(14, double.infinity),
                            painter: _BarPainter(
                              value: animValue,
                              maxValue: 8.0, // Max 8 hours per day standard scale
                              color: index % 2 == 0 ? AppTheme.accentGreen : AppTheme.accentAmber,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      weekdays[index],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _BarPainter extends CustomPainter {
  final double value;
  final double maxValue;
  final Color color;

  _BarPainter({
    required this.value,
    required this.maxValue,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..color = AppTheme.borderColor.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw full background bar structure
    final bgRRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(size.width / 2),
    );
    canvas.drawRRect(bgRRect, bgPaint);

    // Calculate height based on value ratio
    final double fillHeight = (value / maxValue) * size.height;
    final double fillTop = size.height - fillHeight;

    // Draw solid foreground fill
    if (fillHeight > 0) {
      final fillRRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(0, fillTop, size.width, fillHeight),
        Radius.circular(size.width / 2),
      );
      canvas.drawRRect(fillRRect, fillPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _BarPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.maxValue != maxValue ||
        oldDelegate.color != color;
  }
}
