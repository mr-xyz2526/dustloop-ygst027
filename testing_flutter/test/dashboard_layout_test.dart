import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/dashboard_views.dart';
import 'package:testing_client/testing_client.dart';
import 'package:testing/road_route_map.dart';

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
                'priority:critical:cases': 1,
                'priority:high:cases': 1,
                'priority:moderate:cases': 1,
                'priority:routine:cases': 0,
              },
              onRefresh: () async {},
              onCopyLedger: () {},
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.text('Priority distribution'),
        500,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.pumpAndSettle();
      expect(find.text('Priority distribution'), findsOneWidget);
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
    var routes = 0;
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
              onRoute: (_) async => routes++,
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    }

    await show('crew', 'assigned');
    expect(find.text('Copy site coordinates'), findsOneWidget);
    expect(find.text('Sort: Priority'), findsOneWidget);
    await tester.ensureVisible(find.text('Get directions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get directions'));
    expect(routes, 1);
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

  testWidgets('road route preview draws returned geometry without map tiles', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            height: 700,
            child: RoadRouteMap(
              routeJson:
                  '{"coordinates":[[28.60,77.20],[28.61,77.21],[28.62,77.22]],'
                  '"distanceMeters":2400,"durationSeconds":720,'
                  '"steps":[{"instruction":"turn right onto Demo Road",'
                  '"distanceMeters":800}]}',
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('2.4 km'), findsOneWidget);
    expect(find.text('Turn by turn directions'), findsOneWidget);
    expect(find.text('turn right onto Demo Road'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.binding.setSurfaceSize(null);
  });
}
