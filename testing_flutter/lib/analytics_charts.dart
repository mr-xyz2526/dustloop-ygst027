import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'design_tokens.dart';

class DustChartPoint {
  const DustChartPoint(this.label, this.value, this.color);

  final String label;
  final double value;
  final Color color;
}

class DustDonutChart extends StatelessWidget {
  const DustDonutChart({super.key, required this.points, required this.unit});

  final List<DustChartPoint> points;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final total = points.fold<double>(0, (sum, point) => sum + point.value);
    return Wrap(
      spacing: 24,
      runSpacing: 20,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        SizedBox(
          width: 174,
          height: 174,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(174, 174),
                painter: _DonutPainter(points),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    total.toStringAsFixed(total % 1 == 0 ? 0 : 1),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: DustColors.ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(unit, style: const TextStyle(color: DustColors.muted)),
                ],
              ),
            ],
          ),
        ),
        SizedBox(
          width: 190,
          child: Column(
            children: [
              for (final point in points)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: point.color,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(child: Text(point.label)),
                      Text(
                        point.value.toStringAsFixed(1),
                        style: const TextStyle(
                          color: DustColors.ink,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter(this.points);

  final List<DustChartPoint> points;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(13, 13, size.width - 26, size.height - 26);
    final track = Paint()
      ..color = DustColors.pale
      ..style = PaintingStyle.stroke
      ..strokeWidth = 22;
    canvas.drawArc(rect, 0, 2 * math.pi, false, track);
    final total = points.fold<double>(0, (sum, point) => sum + point.value);
    if (total <= 0) return;
    var start = -math.pi / 2;
    for (final point in points) {
      if (point.value <= 0) continue;
      final sweep = 2 * math.pi * point.value / total;
      final paint = Paint()
        ..color = point.color
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = 22;
      canvas.drawArc(
        rect,
        start + .025,
        math.max(0, sweep - .05),
        false,
        paint,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.points != points;
}

class DustBarChart extends StatelessWidget {
  const DustBarChart({super.key, required this.points, required this.unit});

  final List<DustChartPoint> points;
  final String unit;

  @override
  Widget build(BuildContext context) {
    if (points.isEmpty) {
      return const Text(
        'No data yet. New cases will appear here.',
        style: TextStyle(color: DustColors.muted),
      );
    }
    final maxValue = points.map((p) => p.value).reduce(math.max);
    return Column(
      children: [
        for (final point in points) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  point.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: DustColors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                '${point.value.toStringAsFixed(point.value % 1 == 0 ? 0 : 1)} $unit',
                style: const TextStyle(
                  color: DustColors.forest,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: maxValue == 0 ? 0 : point.value / maxValue,
              minHeight: 12,
              backgroundColor: DustColors.pale,
              valueColor: AlwaysStoppedAnimation<Color>(point.color),
            ),
          ),
          const SizedBox(height: 17),
        ],
      ],
    );
  }
}

class DustTrendChart extends StatelessWidget {
  const DustTrendChart({
    super.key,
    required this.labels,
    required this.reports,
    required this.closures,
  });

  final List<String> labels;
  final List<double> reports;
  final List<double> closures;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: const [
            _LegendDot(DustColors.green, 'Reports'),
            SizedBox(width: 18),
            _LegendDot(DustColors.leaf, 'Closures'),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          height: 160,
          width: double.infinity,
          child: CustomPaint(
            painter: _TrendPainter(reports, closures),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final label in labels)
              Text(
                label,
                style: const TextStyle(
                  color: DustColors.muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot(this.color, this.label);

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      CircleAvatar(radius: 5, backgroundColor: color),
      const SizedBox(width: 7),
      Text(label, style: const TextStyle(color: DustColors.muted)),
    ],
  );
}

class _TrendPainter extends CustomPainter {
  const _TrendPainter(this.reports, this.closures);

  final List<double> reports;
  final List<double> closures;

  @override
  void paint(Canvas canvas, Size size) {
    final maximum = math.max(
      1.0,
      math.max(
        reports.fold<double>(0, math.max),
        closures.fold<double>(0, math.max),
      ),
    );
    final chartHeight = size.height - 10;
    final grid = Paint()
      ..color = DustColors.border
      ..strokeWidth = 1;
    for (var i = 0; i < 4; i++) {
      final y = chartHeight * i / 3;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }
    void drawSeries(List<double> values, Color color) {
      if (values.isEmpty) return;
      final path = Path();
      final pointPaint = Paint()..color = color;
      for (var i = 0; i < values.length; i++) {
        final x = values.length == 1
            ? size.width / 2
            : size.width * i / (values.length - 1);
        final y = chartHeight - values[i] / maximum * (chartHeight - 8);
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
        canvas.drawCircle(Offset(x, y), 3.5, pointPaint);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = color
          ..strokeWidth = 3
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..style = PaintingStyle.stroke,
      );
    }

    drawSeries(reports, DustColors.green);
    drawSeries(closures, DustColors.leaf);
  }

  @override
  bool shouldRepaint(covariant _TrendPainter oldDelegate) =>
      oldDelegate.reports != reports || oldDelegate.closures != closures;
}
