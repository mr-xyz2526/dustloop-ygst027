import 'dart:typed_data';

import 'package:testing_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given authenticated DustLoop roles', (
    sessionBuilder,
    endpoints,
  ) {
    final reporter = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440001',
        {},
      ),
    );
    final official = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440002',
        {},
      ),
    );
    final crew = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440003',
        {},
      ),
    );
    final partner = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440004',
        {},
      ),
    );
    final ewasteCrew = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440006',
        {},
      ),
    );
    final otherReporter = sessionBuilder.copyWith(
      authentication: AuthenticationOverride.authenticationInfo(
        '550e8400-e29b-41d4-a716-446655440005',
        {},
      ),
    );

    test(
      'matches a signed-in capable crew and shares the site coordinates',
      () async {
        await endpoints.dustloop.claimDemoRole(
          official,
          'official',
          'DUST-OFFICIAL-027',
        );
        await endpoints.dustloop.claimDemoRole(crew, 'crew', 'DUST-CREW-027');
        final now = DateTime.now().toUtc();
        final item = await Incident.db.insertRow(
          official.build(),
          Incident(
            ownerId: 'demo',
            source: 'test',
            description: 'Discarded electronics beside a walkway',
            area: 'Central',
            latitude: 28.6139,
            longitude: 77.2090,
            status: 'approved',
            category: 'ewaste',
            sizeBand: 'small',
            flags: '',
            priority: 40,
            priorityReason: 'Test',
            createdAt: now,
            updatedAt: now,
          ),
        );
        expect(
          (await endpoints.dustloop.suggest(official, item.id!)).crewId,
          isNull,
        );
        final capable = await endpoints.dustloop.claimDemoRole(
          ewasteCrew,
          'crew',
          'DUST-CREW-027',
        );
        final suggestion = await endpoints.dustloop.suggest(official, item.id!);
        expect(suggestion.crewId, isNotNull);
        final assigned = await endpoints.dustloop.assign(
          official,
          item.id!,
          suggestion.crewId!,
          suggestion.facilityId!,
        );
        expect(assigned.crewId, suggestion.crewId);
        expect(
          (await endpoints.dustloop.incidents(ewasteCrew)).single.id,
          item.id,
        );
        final visible = await endpoints.dustloop.incident(ewasteCrew, item.id!);
        expect(visible.latitude, 28.6139);
        expect(visible.longitude, 77.2090);
        expect(capable.role, 'crew');
      },
    );

    test(
      'when public reporter attempts review then permission is denied',
      () async {
        final p = await endpoints.dustloop.profile(reporter);
        expect(p.role, 'public');
        await expectLater(
          endpoints.dustloop.review(
            reporter,
            1,
            'approved',
            'clean_cd',
            '',
            null,
          ),
          throwsException,
        );
      },
    );

    test(
      'when crew signs in before official then it gets a demo crew',
      () async {
        final crewProfile = await endpoints.dustloop.claimDemoRole(
          crew,
          'crew',
          'DUST-CREW-027',
        );
        await endpoints.dustloop.claimDemoRole(
          official,
          'official',
          'DUST-OFFICIAL-027',
        );
        final available = await endpoints.dustloop.crews(official);
        expect(await endpoints.dustloop.facilities(crew), isNotEmpty);
        expect(
          available.any((c) => c.leadAuthId == crewProfile.authId),
          isTrue,
        );
        expect(available.any((c) => c.skills.contains('ewaste')), isTrue);
      },
    );

    test(
      'when nearby reports arrive then both remain in review and the duplicate is flagged',
      () async {
        final p = await endpoints.dustloop.profile(reporter);
        Future<Incident> submit(String suffix) async {
          final path = 'dustloop/${p.authId}/report_0_$suffix.jpg';
          await reporter.build().storage.storeFile(
            storageId: 'private',
            path: path,
            byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
          );
          return endpoints.dustloop.submit(
            reporter,
            'Debris near the walkway',
            'Central',
            28.6139,
            77.2090,
            'dust',
            path,
          );
        }

        final first = await submit('first');
        final second = await submit('second');
        expect(first.category, 'unknown');
        expect(second.status, 'under_review');
        expect(second.duplicateOfId, first.id);
        await expectLater(
          endpoints.dustloop.incident(otherReporter, first.id!),
          throwsException,
        );
      },
    );

    test(
      'when crew flags unsafe material then official review is required',
      () async {
        await endpoints.dustloop.claimDemoRole(
          official,
          'official',
          'DUST-OFFICIAL-027',
        );
        final crewProfile = await endpoints.dustloop.claimDemoRole(
          crew,
          'crew',
          'DUST-CREW-027',
        );
        final assignedCrew = (await endpoints.dustloop.crews(
          official,
        )).firstWhere((c) => c.leadAuthId == crewProfile.authId);
        final now = DateTime.now().toUtc();
        final item = await Incident.db.insertRow(
          official.build(),
          Incident(
            ownerId: 'reporter',
            source: 'test',
            description: 'Possible unsafe debris',
            area: 'Central',
            latitude: 28.6139,
            longitude: 77.2090,
            status: 'on_site',
            category: 'clean_cd',
            sizeBand: 'unknown',
            flags: '',
            priority: 20,
            priorityReason: 'Test',
            crewId: assignedCrew.id,
            createdAt: now,
            updatedAt: now,
          ),
        );
        await expectLater(
          endpoints.dustloop.crewAction(crew, item.id!, 'unsafe', ''),
          throwsException,
        );
        final held = await endpoints.dustloop.crewAction(
          crew,
          item.id!,
          'unsafe',
          'Unidentified sealed containers',
        );
        expect(held.status, 'unsafe_material_hold');
        expect(
          (await endpoints.dustloop.events(official, item.id!)).last.reason,
          'Unidentified sealed containers',
        );
      },
    );

    test(
      'when a handoff is not officially closed then verified weight is zero',
      () async {
        await endpoints.dustloop.profile(official);
        await endpoints.dustloop.claimDemoRole(
          official,
          'official',
          'DUST-OFFICIAL-027',
        );
        final s = official.build();
        final now = DateTime.now().toUtc();
        final i = await Incident.db.insertRow(
          s,
          Incident(
            ownerId: 'demo',
            source: 'test',
            description: 'Test material',
            area: 'Central',
            latitude: 28,
            longitude: 77,
            status: 'awaiting_verification',
            category: 'clean_cd',
            sizeBand: 'unknown',
            flags: '',
            priority: 20,
            priorityReason: 'Test',
            createdAt: now,
            updatedAt: now,
          ),
        );
        await Handoff.db.insertRow(
          s,
          Handoff(
            incidentId: i.id!,
            facilityId: 1,
            category: 'clean_cd',
            receivedKg: 125,
            receiptReference: 'TEST-1',
            receivedAt: now,
          ),
        );
        final before = await endpoints.dustloop.analytics(official);
        expect(before['verifiedKg'], 0);
        await Incident.db.updateRow(s, i.copyWith(status: 'closed'));
        final after = await endpoints.dustloop.analytics(official);
        expect(after['verifiedKg'], 125);
      },
    );

    test(
      'when each role completes its step then the case closes with verified weight',
      () async {
        final reporterProfile = await endpoints.dustloop.profile(reporter);
        await endpoints.dustloop.claimDemoRole(
          official,
          'official',
          'DUST-OFFICIAL-027',
        );
        await endpoints.dustloop.claimDemoRole(crew, 'crew', 'DUST-CREW-027');
        await endpoints.dustloop.claimDemoRole(
          partner,
          'partner',
          'DUST-PARTNER-027',
        );
        final photo = 'dustloop/${reporterProfile.authId}/report_0_test.jpg';
        await reporter.build().storage.storeFile(
          storageId: 'private',
          path: photo,
          byteData: ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
        );
        final report = await endpoints.dustloop.submit(
          reporter,
          'Debris blocks a walkway',
          'Central',
          28.6139,
          77.2090,
          'obstruction,dust',
          photo,
        );
        expect(report.status, 'under_review');
        expect(report.priority, 70);
        await endpoints.dustloop.review(
          official,
          report.id!,
          'approved',
          'clean_cd',
          'Confirmed debris',
          null,
        );
        final suggestion = await endpoints.dustloop.suggest(
          official,
          report.id!,
        );
        expect(suggestion.crewId, isNotNull);
        expect(suggestion.facilityId, isNotNull);
        await endpoints.dustloop.assign(
          official,
          report.id!,
          suggestion.crewId!,
          suggestion.facilityId!,
        );
        await endpoints.dustloop.crewAction(
          crew,
          report.id!,
          'accept',
          'Accepted',
        );
        await endpoints.dustloop.crewAction(
          crew,
          report.id!,
          'arrive',
          'At site',
        );
        final crewProfile = await endpoints.dustloop.profile(crew);
        final afterPhoto =
            'dustloop/${crewProfile.authId}/after_${report.id}_test.jpg';
        await crew.build().storage.storeFile(
          storageId: 'private',
          path: afterPhoto,
          byteData: ByteData.sublistView(Uint8List.fromList([4, 5, 6])),
        );
        await endpoints.dustloop.collect(
          crew,
          report.id!,
          'clean_cd',
          'Bricks and concrete',
          100,
          'Dust sheets and water mist',
          afterPhoto,
        );
        await expectLater(
          endpoints.dustloop.close(official, report.id!, ''),
          throwsException,
        );
        await endpoints.dustloop.receive(
          partner,
          report.id!,
          'clean_cd',
          95,
          'DEMO-RECEIPT-1',
          null,
        );
        expect((await endpoints.dustloop.analytics(official))['verifiedKg'], 0);
        final closed = await endpoints.dustloop.close(
          official,
          report.id!,
          'Proof checked',
        );
        expect(closed.status, 'closed');
        final chartTotals = await endpoints.dustloop.analytics(official);
        expect(chartTotals['verifiedKg'], 95);
        expect(chartTotals['measuredKg'], 100);
        expect(chartTotals['status:closed:cases'], 1);
        final today = DateTime.now().toUtc().toIso8601String().substring(0, 10);
        expect(chartTotals['day:$today:reports'], greaterThanOrEqualTo(1));
        expect(chartTotals['day:$today:closures'], 1);
        final events = await endpoints.dustloop.events(reporter, report.id!);
        expect(events.last.toStatus, 'closed');

        await endpoints.dustloop.reopen(
          official,
          report.id!,
          'Material was recorded incorrectly',
        );
        expect((await endpoints.dustloop.analytics(official))['verifiedKg'], 0);
        await endpoints.dustloop.review(
          official,
          report.id!,
          'approved',
          'clean_cd',
          'Review repeated after correction',
          null,
        );
        await endpoints.dustloop.assign(
          official,
          report.id!,
          suggestion.crewId!,
          suggestion.facilityId!,
        );
        await endpoints.dustloop.crewAction(
          crew,
          report.id!,
          'accept',
          'Accepted',
        );
        await endpoints.dustloop.crewAction(
          crew,
          report.id!,
          'arrive',
          'At site',
        );
        final corrected = await endpoints.dustloop.collect(
          crew,
          report.id!,
          'ewaste',
          'Electronic parts',
          50,
          'Separated and covered',
          afterPhoto,
        );
        expect(corrected.category, 'ewaste');
        await expectLater(
          endpoints.dustloop.receive(
            partner,
            report.id!,
            'ewaste',
            40,
            'CORRECTED-RECEIPT',
            null,
          ),
          throwsException,
        );
        final ewasteFacility = (await endpoints.dustloop.facilities(
          official,
        )).firstWhere((f) => f.acceptedStreams.contains('ewaste'));
        await endpoints.dustloop.assign(
          official,
          report.id!,
          suggestion.crewId!,
          ewasteFacility.id!,
        );
        await endpoints.dustloop.receive(
          partner,
          report.id!,
          'ewaste',
          40,
          'CORRECTED-RECEIPT',
          null,
        );
        await endpoints.dustloop.close(
          official,
          report.id!,
          'Corrected evidence checked',
        );
        expect(
          (await endpoints.dustloop.analytics(official))['verifiedKg'],
          40,
        );
        expect((await endpoints.dustloop.lots(official, report.id!)).length, 1);
        expect(
          await endpoints.dustloop.handoff(official, report.id!),
          isNotNull,
        );
      },
    );
  });
}
