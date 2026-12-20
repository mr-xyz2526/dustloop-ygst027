import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/dashboard_views.dart';
import 'package:testing_client/testing_client.dart';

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

  testWidgets('crew and partner worklists expose the next task', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    final now = DateTime.utc(2026, 12, 20);
    Incident task(String status) => Incident(
      id: 42,
      ownerId: 'reporter',
      source: 'public',
      description: 'Debris beside the walkway',
      area: 'Central',
      latitude: 28.6139,
      longitude: 77.209,
      status: status,
      category: 'clean_cd',
      sizeBand: 'small',
      flags: '',
      priority: 50,
      priorityReason: 'Test',
      createdAt: now,
      updatedAt: now,
    );
    var actions = 0;
    Future<void> show(String role, String status) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DustDashboard(
              role: role,
              cases: [task(status)],
              cameras: const [],
              totals: const {},
              onRefresh: () async {},
              onCase: (_) {},
              onCamera: (_) {},
              onTaskAction: (_) async => actions++,
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    }

    await show('crew', 'assigned');
    expect(find.text('Copy site coordinates'), findsOneWidget);
    await tester.ensureVisible(find.text('Accept job'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Accept job'));
    expect(actions, 1);

    await show('partner', 'collected');
    await tester.ensureVisible(find.text('Confirm receipt'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm receipt'));
    expect(actions, 2);
    await tester.binding.setSurfaceSize(null);
  });
}
