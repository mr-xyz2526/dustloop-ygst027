import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/dashboard_views.dart';

void main() {
  testWidgets('dashboard and charts fit phone and desktop widths', (
    tester,
  ) async {
    for (final size in [const Size(390, 844), const Size(1000, 662)]) {
      await tester.binding.setSurfaceSize(size);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DustDashboard(
              role: 'official',
              cases: const [],
              cameras: const [],
              totals: const {'open': 3, 'verifiedKg': 125},
              onRefresh: () async {},
              onCase: (_) {},
              onCamera: (_) {},
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DustAnalytics(
              totals: const {
                'reports': 3,
                'verifiedKg': 125,
                'cleanCdKg': 100,
                'ewasteKg': 25,
                'status:under_review:cases': 2,
                'area:Central:reports': 3,
              },
              onRefresh: () async {},
              onCopyLedger: () {},
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    }
    await tester.binding.setSurfaceSize(null);
  });
}
