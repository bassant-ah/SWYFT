import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:swimmer_app/KeyVaraible.dart';
import 'package:swimmer_app/Models/SwimmerProfileProgrees.dart';
import 'package:swimmer_app/Models/SwimmerProfileProgressPoint.dart';

class ProgressionChartCard extends StatelessWidget {
  const ProgressionChartCard({super.key, required this.progression});
  final ProgressionModel progression;///////////swimmerProfileProgrees//////////////


  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${progression.event} Progression',
                      style: style(20, FontWeight.w800),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Last ${progression.points.length} Months Benchmark Timing',
                      style: style(11, FontWeight.bold, Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.smallcontanir,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.timer_outlined,
                      size: 14,
                      color: AppColors.activecolor,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'PB ${progression.pbTime}s',
                      style: style(12, FontWeight.bold, AppColors.activecolor),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 210,
            width: double.infinity,
            child: CustomPaint(painter: _ChartPainter(progression.points)),
          ),
        ],
      ),
    );
  }
}

class _ChartPainter extends CustomPainter {
  _ChartPainter(this.points);
  final List<ProgressPointModel> points;

  TextPainter _tp(String text, TextStyle st) => TextPainter(
    text: TextSpan(text: text, style: st),
    textDirection: TextDirection.ltr,
  )..layout();

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    const left = 40.0, right = 34.0, top = 26.0, bottom = 34.0;
    final plotW = size.width - left - right;
    final plotH = size.height - top - bottom;

    final times = points.map((p) => p.time);
    final minT = times.reduce(math.min);
    final maxT = times.reduce(math.max);
    final lo = minT.floorToDouble() - 0.3;
    final hi = maxT + 0.3;

    double xOf(int i) => left + plotW * i / (points.length - 1);
    double yOf(double t) => top + (hi - t) / (hi - lo) * plotH;

    // الخطوط المتقطعة + أرقام المحور Y
    final gridPaint = Paint()
      ..color = const Color(0xFFE5E7EB)
      ..strokeWidth = 1;
    for (var t = minT.floor(); t <= maxT.floor(); t++) {
      final y = yOf(t.toDouble());
      for (double x = left; x < size.width - right; x += 8) {
        canvas.drawLine(Offset(x, y), Offset(x + 4, y), gridPaint);
      }
      final tp = _tp('${t}s', style(12, FontWeight.bold, AppColors.label));
      tp.paint(canvas, Offset(left - 8 - tp.width, y - tp.height / 2));
    }

    // التظليل تحت الخط
    final fill = Path()..moveTo(xOf(0), yOf(points.first.time));
    for (var i = 1; i < points.length; i++) {
      fill.lineTo(xOf(i), yOf(points[i].time));
    }
    fill
      ..lineTo(xOf(points.length - 1), top + plotH)
      ..lineTo(xOf(0), top + plotH)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.aqua.withAlpha(110), AppColors.aqua.withAlpha(10)],
        ).createShader(Rect.fromLTWH(left, top, plotW, plotH)),
    );

    // الخط
    final line = Path()..moveTo(xOf(0), yOf(points.first.time));
    for (var i = 1; i < points.length; i++) {
      line.lineTo(xOf(i), yOf(points[i].time));
    }
    canvas.drawPath(
      line,
      Paint()
        ..color = AppColors.activecolor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeJoin = StrokeJoin.round,
    );

    // النقط + أسماء الشهور
    final last = points.length - 1;
    for (var i = 0; i < points.length; i++) {
      final c = Offset(xOf(i), yOf(points[i].time));
      final isLast = i == last;
      canvas.drawCircle(
        c,
        isLast ? 8 : 5,
        Paint()..color = isLast ? AppColors.navy : AppColors.activecolor,
      );
      canvas.drawCircle(
        c,
        isLast ? 5.5 : 3,
        Paint()..color = isLast ? AppColors.aqua : Colors.white,
      );

      final label = _tp(
        isLast ? '${points[i].label} (PB)' : points[i].label,
        style(
          12,
          FontWeight.bold,
          isLast ? AppColors.activecolor : AppColors.label,
        ),
      );
      label.paint(
        canvas,
        Offset(c.dx - label.width / 2, size.height - label.height - 2),
      );
    }

    // قيمة أول نقطة (فوقها) وآخر نقطة (تحتها)
    final first = _tp(
      points.first.time.toStringAsFixed(1),
      style(12, FontWeight.bold),
    );
    first.paint(
      canvas,
      Offset(xOf(0) - first.width / 2, yOf(points.first.time) - 22),
    );
    final end = _tp(
      '${points.last.time.toStringAsFixed(1)}s',
      style(12, FontWeight.bold),
    );
    end.paint(
      canvas,
      Offset(xOf(last) - end.width / 2, yOf(points.last.time) + 12),
    );
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) => old.points != points;
}
