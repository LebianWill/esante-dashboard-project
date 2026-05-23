import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

/// Card containing the smooth Bézier line chart that mirrors the SVG
/// in the original HTML (viewBox 400×150).
class DailyTrendSection extends StatelessWidget {
  const DailyTrendSection({super.key});

  static const _xLabels = ['06:00', '10:00', '14:00', '18:00', '22:00'];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Trend',
                style: GoogleFonts.inter(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurface,
                  height: 1.27,
                ),
              ),
              Text(
                'Today, Oct 24',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurfaceVariant,
                  height: 1.33,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Chart
          SizedBox(
            height: 192,
            child: CustomPaint(
              painter: _TrendChartPainter(),
              size: Size.infinite,
            ),
          ),
          const SizedBox(height: 16),
          // X-axis time labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _xLabels
                .map(
                  (t) => Text(
                    t,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.outline,
                      height: 1.33,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}

/// Replicates the SVG chart path exactly:
/// M0,100 C40,90 60,60 100,70
///         C140,80 160,110 200,90
///         C240,70 260,50 300,60
///         C340,70 360,85 400,80
/// All coordinates are scaled from the original 400×150 viewBox.
class _TrendChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    double px(double x) => x / 400 * w;
    double py(double y) => y / 150 * h;

    // ── Target zone (light-blue background rect: y 40–100 of 150) ────────
    canvas.drawRect(
      Rect.fromLTWH(0, py(40), w, py(100) - py(40)),
      Paint()..color = const Color(0xFFF0F7FF).withOpacity(0.5),
    );

    // ── Build the Bézier path ─────────────────────────────────────────────
    final line = Path()
      ..moveTo(px(0), py(100))
      ..cubicTo(px(40), py(90),  px(60),  py(60),  px(100), py(70))
      ..cubicTo(px(140), py(80), px(160), py(110), px(200), py(90))
      ..cubicTo(px(240), py(70), px(260), py(50),  px(300), py(60))
      ..cubicTo(px(340), py(70), px(360), py(85),  px(400), py(80));

    // ── Gradient fill under the line ─────────────────────────────────────
    final fill = Path.from(line)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF005FB8).withOpacity(0.15),
            const Color(0xFF005FB8).withOpacity(0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // ── Stroke ───────────────────────────────────────────────────────────
    canvas.drawPath(
      line,
      Paint()
        ..color = const Color(0xFF005FB8)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke,
    );

    // ── End-point dot ─────────────────────────────────────────────────────
    canvas.drawCircle(
      Offset(px(400), py(80)),
      4,
      Paint()..color = const Color(0xFF005FB8),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}