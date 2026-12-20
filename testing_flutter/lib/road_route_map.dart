import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'design_tokens.dart';

/// A local route preview: it draws the actual road geometry returned by OSRM
/// without requesting external map tiles.
class RoadRouteMap extends StatelessWidget {
  const RoadRouteMap({super.key, required this.routeJson});

  final String routeJson;

  @override
  Widget build(BuildContext context) {
    final route = jsonDecode(routeJson) as Map<String, dynamic>;
    final points = (route['coordinates'] as List)
        .whereType<List>()
        .where((pair) => pair.length >= 2)
        .map(
          (pair) => _GeoPoint(
            (pair[0] as num).toDouble(),
            (pair[1] as num).toDouble(),
          ),
        )
        .toList();
    final steps = (route['steps'] as List? ?? const []).whereType<Map>();
    final meters = (route['distanceMeters'] as num).toDouble();
    final seconds = (route['durationSeconds'] as num).toDouble();
    final distance = meters >= 1000
        ? '${(meters / 1000).toStringAsFixed(1)} km'
        : '${meters.round()} m';
    final duration = Duration(seconds: seconds.round());
    final eta = duration.inHours > 0
        ? '${duration.inHours} hr ${duration.inMinutes.remainder(60)} min'
        : '${duration.inMinutes} min';

    if (points.length < 2) {
      return const Center(child: Text('Route geometry is unavailable.'));
    }
    return ListView(
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            _metric(Icons.route_outlined, distance),
            _metric(Icons.schedule_outlined, eta),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 285,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CustomPaint(
              painter: _RoadGeometryPainter(points),
              child: const Padding(
                padding: EdgeInsets.all(14),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: _MapLabel(),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          '© OpenStreetMap contributors · Road path by OSRM. Preview has no map tiles; follow signs and local conditions.',
          style: TextStyle(color: DustColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 12),
        Text(
          'Turn by turn directions',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: DustColors.ink,
            fontWeight: FontWeight.w800,
          ),
        ),
        for (var index = 0; index < steps.length; index++)
          ListTile(
            dense: true,
            leading: CircleAvatar(
              radius: 16,
              backgroundColor: DustColors.pale,
              child: Text(
                '${index + 1}',
                style: const TextStyle(color: DustColors.forest),
              ),
            ),
            title: Text('${steps.elementAt(index)['instruction']}'),
            subtitle: _stepDistance(steps.elementAt(index)),
          ),
      ],
    );
  }

  Widget? _stepDistance(Map step) {
    final meters = (step['distanceMeters'] as num?)?.toDouble() ?? 0;
    if (meters <= 0) return null;
    return Text(
      meters >= 1000
          ? '${(meters / 1000).toStringAsFixed(1)} km'
          : '${meters.round()} m',
    );
  }

  Widget _metric(IconData icon, String value) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
    decoration: BoxDecoration(
      color: DustColors.pale,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: DustColors.forest),
        const SizedBox(width: 7),
        Text(
          value,
          style: const TextStyle(
            color: DustColors.forest,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

class _GeoPoint {
  const _GeoPoint(this.latitude, this.longitude);
  final double latitude;
  final double longitude;
}

class _MapLabel extends StatelessWidget {
  const _MapLabel();
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: DustColors.white.withValues(alpha: .94),
      borderRadius: BorderRadius.circular(9),
    ),
    child: const Padding(
      padding: EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      child: Text(
        'START  →  DEBRIS SITE',
        style: TextStyle(
          color: DustColors.forest,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: .8,
        ),
      ),
    ),
  );
}

class _RoadGeometryPainter extends CustomPainter {
  const _RoadGeometryPainter(this.points);
  final List<_GeoPoint> points;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFF6FAF4), Color(0xFFE7F4E9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(rect),
    );
    final grid = Paint()
      ..color = DustColors.green.withValues(alpha: .10)
      ..strokeWidth = 1;
    for (var x = 24.0; x < size.width; x += 32) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), grid);
    }
    for (var y = 24.0; y < size.height; y += 32) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), grid);
    }

    final meanLatitude =
        points.map((p) => p.latitude).reduce((a, b) => a + b) / points.length;
    final xValues = points.map(
      (p) => p.longitude * math.cos(meanLatitude * math.pi / 180),
    );
    final yValues = points.map((p) => -p.latitude);
    final minX = xValues.reduce(math.min), maxX = xValues.reduce(math.max);
    final minY = yValues.reduce(math.min), maxY = yValues.reduce(math.max);
    final spanX = math.max(maxX - minX, 1e-7);
    final spanY = math.max(maxY - minY, 1e-7);
    const inset = 34.0;
    final scale = math.min(
      (size.width - inset * 2) / spanX,
      (size.height - inset * 2) / spanY,
    );
    final usedWidth = spanX * scale;
    final usedHeight = spanY * scale;
    final left = (size.width - usedWidth) / 2;
    final top = (size.height - usedHeight) / 2;
    final route = <Offset>[
      for (var index = 0; index < points.length; index++)
        Offset(
          left + (xValues.elementAt(index) - minX) * scale,
          top + (yValues.elementAt(index) - minY) * scale,
        ),
    ];
    final path = Path()..moveTo(route.first.dx, route.first.dy);
    for (final point in route.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = DustColors.white
        ..strokeWidth = 11
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = DustColors.green
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
    _marker(canvas, route.first, DustColors.forest, 'S');
    _marker(canvas, route.last, const Color(0xFFB44936), 'D');
  }

  void _marker(Canvas canvas, Offset point, Color color, String label) {
    canvas.drawCircle(point, 13, Paint()..color = DustColors.white);
    canvas.drawCircle(point, 9, Paint()..color = color);
    final text = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: DustColors.white,
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    text.paint(canvas, point - Offset(text.width / 2, text.height / 2));
  }

  @override
  bool shouldRepaint(covariant _RoadGeometryPainter oldDelegate) =>
      oldDelegate.points != points;
}
