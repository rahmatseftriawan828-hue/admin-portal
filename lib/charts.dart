import 'dart:math' as math;
import 'package:flutter/material.dart';

class LineAreaChart extends StatelessWidget {
  final List<double> values;
  final List<String> labels;
  final Color color;
  final double height;
  const LineAreaChart({
    super.key,
    required this.values,
    required this.labels,
    required this.color,
    this.height = 190,
  });

  @override
  Widget build(BuildContext context) => SizedBox(
        height: height,
        width: double.infinity,
        child: CustomPaint(painter: _LinePainter(values, labels, color)),
      );
}

class _LinePainter extends CustomPainter {
  final List<double> v;
  final List<String> labels;
  final Color color;
  _LinePainter(this.v, this.labels, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    if (v.length < 2) return;
    const topPad = 12.0;
    const bottomPad = 24.0;
    const side = 16.0;
    final h = size.height - topPad - bottomPad;
    final maxV = v.reduce(math.max) * 1.15;
    final step = (size.width - side * 2) / (v.length - 1);
    final grid = Paint()
      ..color = const Color(0xFFE6EFEA)
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = topPad + h * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    final pts = <Offset>[
      for (var i = 0; i < v.length; i++)
        Offset(side + step * i, topPad + h - v[i] / maxV * h),
    ];
    final line = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 0; i < pts.length - 1; i++) {
      final a = pts[i];
      final b = pts[i + 1];
      final cx = (a.dx + b.dx) / 2;
      line.cubicTo(cx, a.dy, cx, b.dy, b.dx, b.dy);
    }
    final area = Path.from(line)
      ..lineTo(pts.last.dx, topPad + h)
      ..lineTo(pts.first.dx, topPad + h)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withAlpha(90), color.withAlpha(0)],
        ).createShader(Rect.fromLTWH(0, topPad, size.width, h)),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
    for (var i = 0; i < pts.length; i++) {
      canvas.drawCircle(pts[i], 5, Paint()..color = Colors.white);
      canvas.drawCircle(
        pts[i],
        5,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      if (i < labels.length) {
        final tp = TextPainter(
          text: TextSpan(
            text: labels[i],
            style: const TextStyle(fontSize: 11, color: Color(0xFF4F6A5F)),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        tp.paint(canvas, Offset(pts[i].dx - tp.width / 2, size.height - tp.height));
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class DonutSlice {
  final String label;
  final double value;
  final Color color;
  const DonutSlice(this.label, this.value, this.color);
}

class DonutChart extends StatelessWidget {
  final List<DonutSlice> slices;
  final double size;
  final Widget? center;
  const DonutChart(
      {super.key, required this.slices, this.size = 170, this.center});

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(size: Size(size, size), painter: _DonutPainter(slices)),
            if (center != null) center!,
          ],
        ),
      );
}

class _DonutPainter extends CustomPainter {
  final List<DonutSlice> s;
  _DonutPainter(this.s);

  @override
  void paint(Canvas canvas, Size size) {
    final total = s.fold<double>(0, (a, b) => a + b.value);
    const stroke = 26.0;
    final rect = Rect.fromLTWH(
        stroke / 2, stroke / 2, size.width - stroke, size.height - stroke);
    var start = -math.pi / 2;
    for (final x in s) {
      final sweep = x.value / total * 2 * math.pi;
      canvas.drawArc(
        rect,
        start,
        sweep - 0.05,
        false,
        Paint()
          ..color = x.color
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.round,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class Sparkline extends StatelessWidget {
  final List<double> values;
  const Sparkline({super.key, required this.values});

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 38,
        width: double.infinity,
        child: CustomPaint(painter: _SparkPainter(values)),
      );
}

class _SparkPainter extends CustomPainter {
  final List<double> v;
  _SparkPainter(this.v);

  @override
  void paint(Canvas canvas, Size size) {
    if (v.length < 2) return;
    final maxV = v.reduce(math.max);
    final minV = v.reduce(math.min);
    final range = (maxV - minV) == 0 ? 1.0 : (maxV - minV);
    final step = size.width / (v.length - 1);
    final path = Path();
    for (var i = 0; i < v.length; i++) {
      final p = Offset(step * i,
          size.height - 4 - (v[i] - minV) / range * (size.height - 8));
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ColorBars extends StatelessWidget {
  final List<double> values;
  final List<String> labels;
  final List<Color> colors;
  final double height;
  const ColorBars({
    super.key,
    required this.values,
    required this.labels,
    required this.colors,
    this.height = 190,
  });

  @override
  Widget build(BuildContext context) {
    final maxV = values.reduce(math.max);
    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < values.length; i++)
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(values[i].round().toString(),
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF10241C))),
                  const SizedBox(height: 4),
                  Container(
                    height: values[i] / maxV * (height - 48),
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          colors[i % colors.length],
                          colors[i % colors.length].withAlpha(120),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(labels[i],
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF4F6A5F))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
