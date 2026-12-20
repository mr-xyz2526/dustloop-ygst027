import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import '../generated/protocol.dart';
import 'gemini_vision.dart';
import 'priority.dart';

/// The hackathon workflow. Every public method checks the authenticated role.
class DustloopEndpoint extends Endpoint {
  static DateTime? _lastRoadRouteRequestAt;
  @override
  bool get requireLogin => true;

  String _user(Session s) => s.authenticated!.authUserId.toString();

  Future<RoleProfile> profile(Session s) async {
    final id = _user(s);
    final existing = await RoleProfile.db.findFirstRow(
      s,
      where: (t) => t.authId.equals(id),
    );
    if (existing != null) return existing;
    return RoleProfile.db.insertRow(
      s,
      RoleProfile(
        authId: id,
        role: 'public',
        displayName: 'Reporter',
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<RoleProfile> claimDemoRole(Session s, String role, String code) async {
    const codes = {
      'official': 'DUST-OFFICIAL-027',
      'crew': 'DUST-CREW-027',
      'partner': 'DUST-PARTNER-027',
    };
    if (codes[role] != code) throw Exception('Invalid demo access code');
    final current = await profile(s);
    if (current.role == role) return current;
    if (current.role != 'public' && current.role != role) {
      throw Exception('This account already has a staff role');
    }
    final updated = current.copyWith(
      role: role,
      displayName: role == 'official'
          ? 'Demo official'
          : role == 'crew'
          ? 'Demo crew lead'
          : 'Demo recovery partner',
    );
    await RoleProfile.db.updateRow(s, updated);
    if (role == 'official') await seedDemo(s);
    if (role == 'crew') {
      final unclaimed = await Crew.db.findFirstRow(
        s,
        where: (t) => t.leadAuthId.equals(null),
      );
      if (unclaimed != null) {
        await Crew.db.updateRow(s, unclaimed.copyWith(leadAuthId: _user(s)));
      } else {
        final existing = await Crew.db.findFirstRow(s);
        final crew = await Crew.db.insertRow(
          s,
          Crew(
            name: existing == null
                ? 'Demo East recovery crew'
                : 'Demo backup recovery crew',
            area: 'Central',
            skills: 'clean_cd,residual',
            tools: 'dust_sheets,sprayer,gloves',
            capacityKg: 1200,
            available: true,
            leadAuthId: _user(s),
          ),
        );
        await Asset.db.insertRow(
          s,
          Asset(
            crewId: crew.id!,
            kind: 'vehicle',
            label: 'Demo covered collection truck',
          ),
        );
      }
    }
    return updated;
  }

  Future<void> _require(Session s, Set<String> roles) async {
    final p = await profile(s);
    if (!roles.contains(p.role)) throw Exception('Permission denied');
  }

  Future<void> seedDemo(Session s) async {
    await _require(s, {'official'});
    if (await Crew.db.findFirstRow(s) == null) {
      final crew = await Crew.db.insertRow(
        s,
        Crew(
          name: 'Demo East recovery crew',
          area: 'Central',
          skills: 'clean_cd,residual',
          tools: 'dust_sheets,sprayer,gloves',
          capacityKg: 1200,
          available: true,
        ),
      );
      await Asset.db.insertRow(
        s,
        Asset(
          crewId: crew.id!,
          kind: 'vehicle',
          label: 'Demo covered collection truck',
        ),
      );
      await Crew.db.insertRow(
        s,
        Crew(
          name: 'Demo e-waste crew',
          area: 'Central',
          skills: 'ewaste',
          tools: 'sealed_crates,gloves',
          capacityKg: 400,
          available: true,
        ),
      );
    }
    if (await Facility.db.findFirstRow(s) == null) {
      for (final f in [
        Facility(
          name: 'Demo C&D recovery yard',
          area: 'Central',
          acceptedStreams: 'clean_cd',
          available: true,
          demo: true,
        ),
        Facility(
          name: 'Demo authorized e-waste partner',
          area: 'Central',
          acceptedStreams: 'ewaste',
          available: true,
          demo: true,
        ),
        Facility(
          name: 'Demo residual transfer station',
          area: 'Central',
          acceptedStreams: 'residual',
          available: true,
          demo: true,
        ),
      ]) {
        await Facility.db.insertRow(s, f);
      }
    }
    if (await Crew.db.findFirstRow(
          s,
          where: (t) => t.name.equals('Demo e-waste crew'),
        ) ==
        null) {
      await Crew.db.insertRow(
        s,
        Crew(
          name: 'Demo e-waste crew',
          area: 'Central',
          skills: 'ewaste',
          tools: 'sealed_crates,gloves',
          capacityKg: 400,
          available: true,
        ),
      );
    }
    if (await CameraCandidate.db.findFirstRow(s) == null) {
      await CameraCandidate.db.insertRow(
        s,
        CameraCandidate(
          sourceName: 'Simulated camera still — walkway',
          area: 'Central',
          latitude: 28.6139,
          longitude: 77.2090,
          observedAt: DateTime.now().toUtc(),
          status: 'pending',
          simulated: true,
        ),
      );
    }
    if (await Incident.db.findFirstRow(
          s,
          where: (t) => t.source.equals('demo'),
        ) ==
        null) {
      final now = DateTime.now().toUtc();
      for (final example in [
        ('Debris blocking the school walkway', 'obstruction,dust'),
        ('Discarded electronics near the market', 'ewaste'),
      ]) {
        final item = await Incident.db.insertRow(
          s,
          Incident(
            ownerId: _user(s),
            source: 'demo',
            description: example.$1,
            area: 'Central',
            latitude: 28.6139,
            longitude: 77.2090,
            status: 'under_review',
            category: 'unknown',
            sizeBand: 'unknown',
            flags: example.$2,
            priority: _priority(example.$2, example.$1, now),
            priorityReason: _priorityReason(example.$2, example.$1),
            createdAt: now,
            updatedAt: now,
          ),
        );
        await CaseEvent.db.insertRow(
          s,
          CaseEvent(
            incidentId: item.id!,
            actorId: 'demo_seed',
            fromStatus: '',
            toStatus: 'under_review',
            reason: 'Fictional demonstration case',
            createdAt: now,
          ),
        );
      }
    }
  }

  int _priority(String flags, String description, DateTime at) {
    return PriorityScorer.score(flags, description, at, DateTime.now().toUtc());
  }

  String _priorityReason(String flags, String description) => [
    'Base 20',
    if (flags.contains('obstruction')) 'public obstruction +30',
    if (flags.contains('dust')) 'visible dust concern +20',
    if (flags.contains('ewaste')) 'suspected e-waste +15',
    if (description.toLowerCase().contains('large') ||
        description.toLowerCase().contains('truckload'))
      'large visible pile +15',
    if (description.toLowerCase().contains('busy')) 'busy public area +10',
    if (description.toLowerCase().contains('school') ||
        description.toLowerCase().contains('hospital'))
      'sensitive location +15',
    'age adds up to 20 (1 per 6 hours)',
  ].join('; ');

  Future<Incident> submit(
    Session s,
    String description,
    String area,
    double latitude,
    double longitude,
    String flags,
    String? photoPath,
  ) async {
    await _require(s, {'public'});
    if (description.trim().length < 8 ||
        area.trim().isEmpty ||
        !latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      throw Exception('Enter a description, area and valid coordinates');
    }
    if (photoPath == null ||
        !photoPath.startsWith('dustloop/${_user(s)}/report_') ||
        !await s.storage.fileExists(storageId: 'private', path: photoPath)) {
      throw Exception('Photo upload was not verified');
    }
    final now = DateTime.now().toUtc();
    final nearby = await Incident.db.find(
      s,
      where: (t) =>
          (t.latitude.between(latitude - .002, latitude + .002)) &
          (t.longitude.between(longitude - .002, longitude + .002)) &
          (t.createdAt > now.subtract(const Duration(days: 3))),
    );
    final duplicate = nearby.isEmpty ? null : nearby.first.id;
    final suggestion = await suggestMaterial(s, photoPath);
    final incident = await Incident.db.insertRow(
      s,
      Incident(
        ownerId: _user(s),
        source: 'public',
        description: description.trim(),
        area: area.trim(),
        latitude: latitude,
        longitude: longitude,
        photoPath: photoPath,
        status: 'under_review',
        category: suggestion?.category ?? 'unknown',
        sizeBand: suggestion?.sizeBand ?? 'unknown',
        confidence: suggestion?.confidence,
        modelVersion: suggestion?.model,
        flags: flags,
        priority: _priority(flags, description, now),
        priorityReason: _priorityReason(flags, description),
        duplicateOfId: duplicate,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await CaseEvent.db.insertRow(
      s,
      CaseEvent(
        incidentId: incident.id!,
        actorId: _user(s),
        fromStatus: '',
        toStatus: 'submitted',
        reason: 'Public report received',
        createdAt: now,
      ),
    );
    await CaseEvent.db.insertRow(
      s,
      CaseEvent(
        incidentId: incident.id!,
        actorId: 'system',
        fromStatus: 'submitted',
        toStatus: 'under_review',
        reason: [
          'Queued for official review',
          if (suggestion == null)
            'image model unavailable or result invalid'
          else
            'image suggestion ${suggestion.auditJson} '
                '(model ${suggestion.model}, prompt v1)',
          if (duplicate != null)
            'nearby recent report #$duplicate needs duplicate review',
        ].join('; '),
        createdAt: now,
      ),
    );
    return incident;
  }

  Future<List<Incident>> incidents(Session s) async {
    final p = await profile(s);
    if (p.role == 'official') {
      return Incident.db.find(
        s,
        orderByList: (t) => [t.priority.desc(), t.createdAt.desc()],
      );
    }
    if (p.role == 'public') {
      return Incident.db.find(
        s,
        where: (t) => t.ownerId.equals(_user(s)),
        orderBy: (t) => t.createdAt.desc(),
      );
    }
    if (p.role == 'crew') {
      final crew = await Crew.db.findFirstRow(
        s,
        where: (t) => t.leadAuthId.equals(_user(s)),
      );
      if (crew == null) return [];
      return Incident.db.find(
        s,
        where: (t) => t.crewId.equals(crew.id),
        orderBy: (t) => t.createdAt.desc(),
      );
    }
    if (p.role == 'partner') {
      return Incident.db.find(
        s,
        where: (t) =>
            t.status.equals('collected') |
            t.status.equals('received') |
            t.status.equals('awaiting_verification'),
      );
    }
    throw Exception('Permission denied');
  }

  Future<Incident> incident(Session s, int id) async {
    final item = await Incident.db.findById(s, id);
    if (item == null) throw Exception('Case not found');
    final p = await profile(s);
    if (p.role == 'official' || item.ownerId == _user(s)) return item;
    if (p.role == 'crew') {
      final crew = await Crew.db.findFirstRow(
        s,
        where: (t) => t.leadAuthId.equals(_user(s)),
      );
      if (crew?.id == item.crewId) return item;
    }
    if (p.role == 'partner' &&
        [
          'collected',
          'received',
          'awaiting_verification',
          'closed',
        ].contains(item.status))
      return item;
    throw Exception('Permission denied');
  }

  Future<List<CaseEvent>> events(Session s, int id) async {
    await incident(s, id);
    return CaseEvent.db.find(
      s,
      where: (t) => t.incidentId.equals(id),
      orderBy: (t) => t.createdAt,
    );
  }

  Future<List<DustNotification>> notifications(Session s) async {
    await profile(s);
    return DustNotification.db.find(
      s,
      where: (t) => t.userId.equals(_user(s)),
      orderBy: (t) => t.createdAt.desc(),
      limit: 50,
    );
  }

  Future<void> markNotificationRead(Session s, int id) async {
    final notice = await DustNotification.db.findById(s, id);
    if (notice == null || notice.userId != _user(s)) {
      throw Exception('Notification not found');
    }
    await DustNotification.db.updateRow(s, notice.copyWith(isRead: true));
  }

  Future<List<MaterialLot>> lots(Session s, int id) async {
    await incident(s, id);
    return MaterialLot.db.find(s, where: (t) => t.incidentId.equals(id));
  }

  Future<Handoff?> handoff(Session s, int id) async {
    await incident(s, id);
    return Handoff.db.findFirstRow(s, where: (t) => t.incidentId.equals(id));
  }

  Future<String?> photoUrl(Session s, int id, String kind) async {
    await incident(s, id);
    String? path;
    if (kind == 'report') path = (await incident(s, id)).photoPath;
    if (kind == 'after')
      path = (await MaterialLot.db.findFirstRow(
        s,
        where: (t) => t.incidentId.equals(id),
      ))?.afterPhotoPath;
    if (kind == 'receipt') path = (await handoff(s, id))?.receiptPhotoPath;
    if (path == null) return null;
    return (await s.storage.temporaryDownloadUrl(
      storageId: 'private',
      path: path,
    )).toString();
  }

  Future<String> uploadDescription(
    Session s,
    String kind,
    int? incidentId,
  ) async {
    final id = _user(s);
    if (kind == 'report')
      await _require(s, {'public'});
    else {
      if (incidentId == null) throw Exception('Case required');
      await incident(s, incidentId);
      if (kind == 'after')
        await _require(s, {'crew'});
      else if (kind == 'receipt')
        await _require(s, {'partner'});
      else
        throw Exception('Invalid evidence type');
    }
    final path =
        'dustloop/$id/${kind}_${incidentId ?? 0}_${DateTime.now().microsecondsSinceEpoch}.jpg';
    final desc = await s.storage.createUploadDescription(
      storageId: 'private',
      path: path,
    );
    return '$path|$desc';
  }

  Future<bool> verifyUpload(Session s, String path) async {
    if (!path.startsWith('dustloop/${_user(s)}/') || !path.endsWith('.jpg')) {
      throw Exception('Invalid upload path');
    }
    return s.storage.verifyUpload(storageId: 'private', path: path);
  }

  Future<Incident> _move(
    Session s,
    Incident item,
    String to,
    String reason,
  ) async {
    final old = item.status;
    final now = DateTime.now().toUtc();
    final updated = await Incident.db.updateRow(
      s,
      item.copyWith(status: to, updatedAt: now),
    );
    await CaseEvent.db.insertRow(
      s,
      CaseEvent(
        incidentId: item.id!,
        actorId: _user(s),
        fromStatus: old,
        toStatus: to,
        reason: reason,
        createdAt: now,
      ),
    );
    await DustNotification.db.insertRow(
      s,
      DustNotification(
        userId: item.ownerId,
        incidentId: item.id!,
        message: 'Case #${item.id}: $to',
        createdAt: now,
        isRead: false,
      ),
    );
    return updated;
  }

  Future<Incident> addInformation(Session s, int id, String information) async {
    await _require(s, {'public'});
    var item = await incident(s, id);
    if (item.ownerId != _user(s) ||
        item.status != 'needs_information' ||
        information.trim().length < 5) {
      throw Exception('Add the requested information to your own report');
    }
    item = await Incident.db.updateRow(
      s,
      item.copyWith(
        description:
            '${item.description}\nAdditional information: ${information.trim()}',
      ),
    );
    return _move(
      s,
      item,
      'under_review',
      'Reporter added requested information',
    );
  }

  Future<Incident> review(
    Session s,
    int id,
    String decision,
    String category,
    String reason,
    int? priorityOverride,
  ) async {
    await _require(s, {'official'});
    var item = await incident(s, id);
    if (![
      'under_review',
      'needs_information',
      'reopened',
      'unsafe_material_hold',
    ].contains(item.status)) {
      throw Exception('Case is not awaiting review');
    }
    if (![
      'approved',
      'needs_information',
      'duplicate',
      'rejected',
      'unsafe_material_hold',
    ].contains(decision))
      throw Exception('Invalid decision');
    if (!['clean_cd', 'ewaste', 'residual', 'unknown'].contains(category)) {
      throw Exception('Invalid material category');
    }
    if (decision == 'approved' && category == 'unknown') {
      throw Exception('Classify material before approval');
    }
    if ((decision != 'approved' || priorityOverride != null) &&
        reason.trim().isEmpty) {
      throw Exception('A reason is required');
    }
    if (priorityOverride != null &&
        (priorityOverride < 0 || priorityOverride > 100)) {
      throw Exception('Priority must be 0–100');
    }
    item = await Incident.db.updateRow(
      s,
      item.copyWith(
        category: category,
        priority: priorityOverride ?? item.priority,
        priorityReason: priorityOverride == null
            ? item.priorityReason
            : '${item.priorityReason}; official override to $priorityOverride: $reason',
      ),
    );
    return _move(
      s,
      item,
      decision,
      reason.isEmpty ? 'Official approved' : reason,
    );
  }

  Future<AssignmentSuggestion> suggest(Session s, int id) async {
    await _require(s, {'official'});
    final item = await incident(s, id);
    if (item.category == 'unknown')
      return AssignmentSuggestion(
        explanation: 'Unknown material requires trained review',
        routeNote: 'No route proposed',
      );
    final crews = await Crew.db.find(
      s,
      where: (t) => t.available.equals(true),
    );
    final facilities = await Facility.db.find(
      s,
      where: (t) => t.available.equals(true),
    );
    final eligible = crews.where((c) => _crewCanTake(c, item)).toList();
    final activeJobs = await Incident.db.find(s);
    int workload(Crew c) => activeJobs
        .where(
          (job) =>
              job.crewId == c.id &&
              [
                'assigned',
                'crew_accepted',
                'on_site',
                'collected',
              ].contains(job.status),
        )
        .length;
    eligible.sort((a, b) {
      final byWorkload = workload(a).compareTo(workload(b));
      if (byWorkload != 0) return byWorkload;
      final byCapacity = a.capacityKg.compareTo(b.capacityKg);
      return byCapacity != 0 ? byCapacity : a.id!.compareTo(b.id!);
    });
    final crew = eligible.firstOrNull;
    final matchingFacilities =
        facilities
            .where((f) => f.acceptedStreams.split(',').contains(item.category))
            .toList()
          ..sort((a, b) {
            final aLocal =
                a.area.trim().toLowerCase() == item.area.trim().toLowerCase();
            final bLocal =
                b.area.trim().toLowerCase() == item.area.trim().toLowerCase();
            if (aLocal != bLocal) return aLocal ? -1 : 1;
            return a.id!.compareTo(b.id!);
          });
    final facility = matchingFacilities.firstOrNull;
    return AssignmentSuggestion(
      crewId: crew?.id,
      facilityId: facility?.id,
      explanation:
          '${crew == null ? 'No signed-in crew lead has matching area, skill, tools and capacity' : '${crew.name}: area, skill, tools and capacity match; ${workload(crew)} active jobs'}; '
          '${facility == null ? 'no receiving facility' : '${facility.name} accepts ${item.category}'}',
      routeNote:
          'The assigned crew can request driving directions from its current location.',
    );
  }

  /// Gets a road route from the signed-in crew member to its assigned site.
  /// The origin is used for this response only and is not stored.
  Future<String> roadRoute(
    Session s,
    int incidentId,
    double originLatitude,
    double originLongitude,
  ) async {
    await _require(s, {'crew'});
    final now = DateTime.now().toUtc();
    final lastRequest = _lastRoadRouteRequestAt;
    if (lastRequest != null &&
        now.difference(lastRequest).inMilliseconds < 1000) {
      throw Exception('Please wait a moment before requesting another route');
    }
    _lastRoadRouteRequestAt = now;
    if (![originLatitude, originLongitude].every((value) => value.isFinite) ||
        originLatitude < -90 ||
        originLatitude > 90 ||
        originLongitude < -180 ||
        originLongitude > 180) {
      throw Exception('Your current location is invalid');
    }
    final item = await incident(s, incidentId);
    if (!['assigned', 'crew_accepted', 'on_site'].contains(item.status)) {
      throw Exception('Driving directions are available for active crew jobs');
    }
    final response = await http
        .get(
          Uri.https(
            'router.project-osrm.org',
            '/route/v1/driving/'
                '$originLongitude,$originLatitude;'
                '${item.longitude},${item.latitude}',
            {
              'overview': 'full',
              'geometries': 'geojson',
              'steps': 'true',
              'alternatives': 'false',
            },
          ),
          headers: {'User-Agent': 'DustLoop-YGST027/1.0'},
        )
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception(
        'Driving directions are temporarily unavailable. Try again later.',
      );
    }
    final payload = jsonDecode(response.body);
    if (payload is! Map || payload['code'] != 'Ok') {
      throw Exception('No drivable route was found between you and the site');
    }
    final routes = payload['routes'];
    if (routes is! List || routes.isEmpty || routes.first is! Map) {
      throw Exception('The routing service returned no road route');
    }
    final route = routes.first as Map;
    final geometry = route['geometry'];
    if (geometry is! Map || geometry['coordinates'] is! List) {
      throw Exception('The routing service returned an invalid road route');
    }
    final coordinates = (geometry['coordinates'] as List)
        .whereType<List>()
        .where((pair) => pair.length >= 2 && pair[0] is num && pair[1] is num)
        .map((pair) => [pair[1], pair[0]])
        .toList();
    if (coordinates.length < 2) {
      throw Exception('The routing service returned an incomplete road route');
    }
    final legs = route['legs'] is List ? route['legs'] as List : const [];
    final steps = <Map<String, Object>>[];
    for (final leg in legs.whereType<Map>()) {
      final legSteps = leg['steps'];
      if (legSteps is! List) continue;
      for (final step in legSteps.whereType<Map>()) {
        final maneuver = step['maneuver'];
        if (maneuver is! Map) continue;
        final type = (maneuver['type'] ?? '').toString();
        final modifier = (maneuver['modifier'] ?? '').toString();
        final road = (step['name'] ?? '').toString();
        final instruction = [
          if (type == 'depart') 'Start',
          if (type == 'arrive') 'Arrive at the site',
          if (type != 'depart' && type != 'arrive')
            '${type.replaceAll('_', ' ')}${modifier.isEmpty ? '' : ' $modifier'}',
          if (road.isNotEmpty) 'onto $road',
        ].join(' ');
        if (instruction.isNotEmpty) {
          steps.add({
            'instruction': instruction,
            'distanceMeters': (step['distance'] as num?)?.toDouble() ?? 0,
          });
        }
      }
    }
    return jsonEncode({
      'coordinates': coordinates,
      'distanceMeters': (route['distance'] as num?)?.toDouble() ?? 0,
      'durationSeconds': (route['duration'] as num?)?.toDouble() ?? 0,
      'steps': steps,
      'source': 'OpenStreetMap data via OSRM demo routing service',
    });
  }

  bool _crewCanTake(Crew crew, Incident item) =>
      crew.available &&
      crew.leadAuthId != null &&
      crew.area.trim().toLowerCase() == item.area.trim().toLowerCase() &&
      crew.skills.split(',').map((s) => s.trim()).contains(item.category) &&
      crew.capacityKg >= (item.sizeBand == 'large' ? 500 : 100) &&
      (!item.flags.contains('dust') ||
          crew.tools.split(',').map((s) => s.trim()).contains('sprayer'));

  Future<List<Crew>> crews(Session s) async {
    await _require(s, {'official', 'crew'});
    return Crew.db.find(s, orderBy: (t) => t.name);
  }

  Future<List<Facility>> facilities(Session s) async {
    await _require(s, {'official', 'crew', 'partner'});
    return Facility.db.find(s, orderBy: (t) => t.name);
  }

  Future<Crew> saveCrew(
    Session s,
    int? id,
    String name,
    String area,
    String skills,
    String tools,
    double capacityKg,
    bool available,
  ) async {
    await _require(s, {'official'});
    if (name.trim().isEmpty || area.trim().isEmpty || capacityKg <= 0) {
      throw Exception('Enter a name, area and capacity');
    }
    final old = id == null ? null : await Crew.db.findById(s, id);
    final row = Crew(
      name: name,
      area: area,
      skills: skills,
      tools: tools,
      capacityKg: capacityKg,
      available: available,
      leadAuthId: old?.leadAuthId,
    );
    return old == null
        ? Crew.db.insertRow(s, row)
        : Crew.db.updateRow(s, row.copyWith(id: id));
  }

  Future<Facility> saveFacility(
    Session s,
    int? id,
    String name,
    String area,
    String acceptedStreams,
    bool available,
  ) async {
    await _require(s, {'official'});
    if (name.trim().isEmpty || area.trim().isEmpty)
      throw Exception('Enter facility details');
    final row = Facility(
      name: name,
      area: area,
      acceptedStreams: acceptedStreams,
      available: available,
      demo: true,
    );
    return id == null
        ? Facility.db.insertRow(s, row)
        : Facility.db.updateRow(s, row.copyWith(id: id));
  }

  Future<Incident> assign(Session s, int id, int crewId, int facilityId) async {
    await _require(s, {'official'});
    var item = await incident(s, id);
    final rerouting = item.status == 'collected';
    if (![
      'approved',
      'assignment_declined',
      'collected',
    ].contains(item.status)) {
      throw Exception('Approve the case first');
    }
    if (rerouting && crewId != item.crewId) {
      throw Exception('Keep the collecting crew when changing the destination');
    }
    final crew = await Crew.db.findById(s, crewId);
    final facility = await Facility.db.findById(s, facilityId);
    if (crew == null ||
        facility == null ||
        !facility.available ||
        !facility.acceptedStreams.split(',').contains(item.category) ||
        (!rerouting && !_crewCanTake(crew, item))) {
      throw Exception(
        'Crew must have a signed-in lead and match area, skills, tools and capacity',
      );
    }
    if (rerouting && facilityId == item.facilityId) {
      throw Exception('Choose a different destination for corrected material');
    }
    item = await Incident.db.updateRow(
      s,
      item.copyWith(crewId: crewId, facilityId: facilityId),
    );
    await Assignment.db.insertRow(
      s,
      Assignment(
        incidentId: id,
        crewId: crewId,
        facilityId: facilityId,
        status: rerouting ? 'rerouted' : 'approved',
        routeNote:
            'The assigned crew can request road directions from its current location.',
        createdAt: DateTime.now().toUtc(),
      ),
    );
    final assigned = await _move(
      s,
      item,
      rerouting ? 'collected' : 'assigned',
      rerouting
          ? 'Official changed destination to ${facility.name} for corrected ${item.category}'
          : 'Official approved ${crew.name} → ${facility.name}',
    );
    if (crew.leadAuthId != null) {
      await DustNotification.db.insertRow(
        s,
        DustNotification(
          userId: crew.leadAuthId!,
          incidentId: id,
          message: rerouting
              ? 'New destination for case #$id: ${facility.name}'
              : 'New assignment: case #$id in ${item.area}',
          createdAt: DateTime.now().toUtc(),
          isRead: false,
        ),
      );
    }
    return assigned;
  }

  Future<Incident> crewAction(
    Session s,
    int id,
    String action,
    String reason,
  ) async {
    await _require(s, {'crew'});
    final item = await incident(s, id);
    const transitions = {
      'assigned:accept': 'crew_accepted',
      'assigned:decline': 'assignment_declined',
      'crew_accepted:arrive': 'on_site',
      'on_site:unsafe': 'unsafe_material_hold',
    };
    final to = transitions['${item.status}:$action'];
    if (to == null) throw Exception('Action is not valid for this status');
    if ((action == 'decline' || action == 'unsafe') && reason.trim().isEmpty)
      throw Exception('Explain why the assignment cannot continue');
    return _move(s, item, to, reason.isEmpty ? action : reason);
  }

  Future<Incident> collect(
    Session s,
    int id,
    String category,
    String items,
    double measuredKg,
    String dustControl,
    String? afterPhotoPath,
  ) async {
    await _require(s, {'crew'});
    final item = await incident(s, id);
    if (item.status != 'on_site' ||
        !measuredKg.isFinite ||
        measuredKg <= 0 ||
        items.trim().isEmpty ||
        dustControl.trim().isEmpty ||
        afterPhotoPath == null ||
        !afterPhotoPath.startsWith('dustloop/${_user(s)}/after_${id}_') ||
        !await s.storage.fileExists(
          storageId: 'private',
          path: afterPhotoPath,
        )) {
      throw Exception(
        'Record items, measured weight, dust control and after photo',
      );
    }
    if (!['clean_cd', 'ewaste', 'residual'].contains(category))
      throw Exception('Invalid category');
    final previousLot = await MaterialLot.db.findFirstRow(
      s,
      where: (t) => t.incidentId.equals(id),
    );
    final lot = MaterialLot(
      incidentId: id,
      category: category,
      items: items,
      measuredKg: measuredKg,
      dustControl: dustControl,
      afterPhotoPath: afterPhotoPath,
      recordedAt: DateTime.now().toUtc(),
    );
    if (previousLot == null) {
      await MaterialLot.db.insertRow(s, lot);
    } else {
      await MaterialLot.db.updateRow(s, lot.copyWith(id: previousLot.id));
    }
    final corrected = category != item.category;
    final updated = corrected
        ? await Incident.db.updateRow(s, item.copyWith(category: category))
        : item;
    return _move(
      s,
      updated,
      'collected',
      'Crew measured ${measuredKg}kg $category; $dustControl'
          '${corrected ? '; corrected material from ${item.category}' : ''}',
    );
  }

  Future<Incident> receive(
    Session s,
    int id,
    String category,
    double receivedKg,
    String reference,
    String? receiptPhotoPath,
  ) async {
    await _require(s, {'partner'});
    final item = await incident(s, id);
    if (item.status != 'collected' ||
        item.facilityId == null ||
        !receivedKg.isFinite ||
        receivedKg <= 0 ||
        reference.trim().isEmpty)
      throw Exception('Receipt requires collection, weight and reference');
    final lot = await MaterialLot.db.findFirstRow(
      s,
      where: (t) => t.incidentId.equals(id),
    );
    final facility = await Facility.db.findById(s, item.facilityId!);
    if (lot == null ||
        facility == null ||
        lot.category != category ||
        !facility.acceptedStreams.split(',').contains(category)) {
      throw Exception('Receipt category or destination does not match');
    }
    if (receiptPhotoPath != null &&
        (!receiptPhotoPath.startsWith('dustloop/${_user(s)}/receipt_${id}_') ||
            !await s.storage.fileExists(
              storageId: 'private',
              path: receiptPhotoPath,
            ))) {
      throw Exception('Receipt photo upload was not verified');
    }
    final previousHandoff = await Handoff.db.findFirstRow(
      s,
      where: (t) => t.incidentId.equals(id),
    );
    final receipt = Handoff(
      incidentId: id,
      facilityId: item.facilityId!,
      category: category,
      receivedKg: receivedKg,
      receiptReference: reference,
      receiptPhotoPath: receiptPhotoPath,
      receivedAt: DateTime.now().toUtc(),
    );
    if (previousHandoff == null) {
      await Handoff.db.insertRow(s, receipt);
    } else {
      await Handoff.db.updateRow(s, receipt.copyWith(id: previousHandoff.id));
    }
    final received = await _move(
      s,
      item,
      'received',
      'Partner receipt $reference',
    );
    return _move(
      s,
      received,
      'awaiting_verification',
      'Awaiting official evidence check',
    );
  }

  Future<Incident> close(Session s, int id, String reason) async {
    await _require(s, {'official'});
    final item = await incident(s, id);
    if (item.status != 'awaiting_verification' ||
        await Handoff.db.findFirstRow(
              s,
              where: (t) => t.incidentId.equals(id),
            ) ==
            null ||
        await MaterialLot.db.findFirstRow(
              s,
              where: (t) => t.incidentId.equals(id),
            ) ==
            null) {
      throw Exception('After proof and a partner receipt are required');
    }
    return _move(
      s,
      item,
      'closed',
      reason.isEmpty ? 'Official verified evidence and receipt' : reason,
    );
  }

  Future<Incident> reopen(Session s, int id, String reason) async {
    await _require(s, {'official'});
    final item = await incident(s, id);
    if (item.status != 'closed' || reason.trim().isEmpty)
      throw Exception('Give a reopening reason');
    return _move(s, item, 'reopened', reason);
  }

  Future<List<CameraCandidate>> cameraCandidates(Session s) async {
    await _require(s, {'official'});
    return CameraCandidate.db.find(s, orderBy: (t) => t.observedAt.desc());
  }

  Future<Incident> validateCamera(Session s, int id) async {
    await _require(s, {'official'});
    final candidate = await CameraCandidate.db.findById(s, id);
    if (candidate == null || candidate.status != 'pending')
      throw Exception('Candidate already handled');
    final now = DateTime.now().toUtc();
    final item = await Incident.db.insertRow(
      s,
      Incident(
        ownerId: _user(s),
        source: 'simulated_camera',
        description:
            'Simulated candidate: debris near walkway; official validation required',
        area: candidate.area,
        latitude: candidate.latitude,
        longitude: candidate.longitude,
        status: 'under_review',
        category: 'unknown',
        sizeBand: 'unknown',
        flags: 'obstruction',
        priority: 50,
        priorityReason: 'Simulated camera candidate; obstruction +30',
        createdAt: now,
        updatedAt: now,
      ),
    );
    await CameraCandidate.db.updateRow(
      s,
      candidate.copyWith(status: 'validated', incidentId: item.id),
    );
    await CaseEvent.db.insertRow(
      s,
      CaseEvent(
        incidentId: item.id!,
        actorId: _user(s),
        fromStatus: '',
        toStatus: 'under_review',
        reason: 'Official validated simulated candidate',
        createdAt: now,
      ),
    );
    return item;
  }

  Future<Map<String, double>> analytics(Session s) async {
    await _require(s, {'official'});
    final all = await Incident.db.find(s);
    final now = DateTime.now().toUtc();
    final closed = all.where((i) => i.status == 'closed').toList();
    final handoffs = await Handoff.db.find(s);
    final verifiedIds = closed.map((i) => i.id).toSet();
    final result = <String, double>{
      'reports': all.length.toDouble(),
      'open': all
          .where((i) => !['closed', 'duplicate', 'rejected'].contains(i.status))
          .length
          .toDouble(),
      'closed': closed.length.toDouble(),
      'overdue': all
          .where(
            (i) =>
                !['closed', 'duplicate', 'rejected'].contains(i.status) &&
                now.difference(i.createdAt).inHours >= 24,
          )
          .length
          .toDouble(),
      'verifiedKg': 0,
      'cleanCdKg': 0,
      'ewasteKg': 0,
      'residualKg': 0,
      'measuredKg': 0,
      'priority:critical:cases': 0,
      'priority:high:cases': 0,
      'priority:moderate:cases': 0,
      'priority:routine:cases': 0,
      'awaitingVerification': all
          .where((i) => i.status == 'awaiting_verification')
          .length
          .toDouble(),
    };
    for (final incident in all) {
      final key = 'area:${incident.area}:reports';
      result[key] = (result[key] ?? 0) + 1;
      final statusKey = 'status:${incident.status}:cases';
      result[statusKey] = (result[statusKey] ?? 0) + 1;
      final categoryKey = 'category:${incident.category}:reports';
      result[categoryKey] = (result[categoryKey] ?? 0) + 1;
      final priorityBand = incident.priority >= 75
          ? 'critical'
          : incident.priority >= 50
          ? 'high'
          : incident.priority >= 25
          ? 'moderate'
          : 'routine';
      final priorityKey = 'priority:$priorityBand:cases';
      result[priorityKey] = (result[priorityKey] ?? 0) + 1;
      final day = incident.createdAt.toUtc().toIso8601String().substring(0, 10);
      final dayKey = 'day:$day:reports';
      result[dayKey] = (result[dayKey] ?? 0) + 1;
    }
    final lots = await MaterialLot.db.find(s);
    result['measuredKg'] = lots.fold<double>(
      0,
      (sum, lot) => sum + lot.measuredKg,
    );
    final facilitiesById = {
      for (final f in await Facility.db.find(s)) f.id: f.name,
    };
    final areaById = {for (final i in closed) i.id: i.area};
    for (final h in handoffs.where((h) => verifiedIds.contains(h.incidentId))) {
      result['verifiedKg'] = result['verifiedKg']! + h.receivedKg;
      final key = h.category == 'clean_cd'
          ? 'cleanCdKg'
          : h.category == 'ewaste'
          ? 'ewasteKg'
          : 'residualKg';
      result[key] = result[key]! + h.receivedKg;
      final destination = facilitiesById[h.facilityId] ?? 'Unknown destination';
      final destinationKey = 'destination:$destination:verifiedKg';
      result[destinationKey] = (result[destinationKey] ?? 0) + h.receivedKg;
      final area = areaById[h.incidentId] ?? 'Unknown area';
      final areaKey = 'area:$area:verifiedKg';
      result[areaKey] = (result[areaKey] ?? 0) + h.receivedKg;
    }
    final events = await CaseEvent.db.find(s);
    final byIncident = <int, List<CaseEvent>>{};
    for (final event in events) {
      byIncident.putIfAbsent(event.incidentId, () => []).add(event);
      if (event.toStatus == 'closed') {
        final day = event.createdAt.toUtc().toIso8601String().substring(0, 10);
        final key = 'day:$day:closures';
        result[key] = (result[key] ?? 0) + 1;
      }
    }
    var reviewHours = 0.0, reviewCount = 0;
    var containmentHours = 0.0, containmentCount = 0;
    for (final incident in all) {
      final history = byIncident[incident.id] ?? [];
      history.sort((a, b) => a.createdAt.compareTo(b.createdAt));
      for (final event in history) {
        if ([
          'approved',
          'needs_information',
          'duplicate',
          'rejected',
          'unsafe_material_hold',
        ].contains(event.toStatus)) {
          reviewHours +=
              event.createdAt.difference(incident.createdAt).inMinutes / 60;
          reviewCount++;
          break;
        }
      }
      for (final event in history) {
        if (event.toStatus == 'collected') {
          containmentHours +=
              event.createdAt.difference(incident.createdAt).inMinutes / 60;
          containmentCount++;
          break;
        }
      }
    }
    result['avgReviewHours'] = reviewCount == 0 ? 0 : reviewHours / reviewCount;
    result['avgContainmentHours'] = containmentCount == 0
        ? 0
        : containmentHours / containmentCount;
    return result;
  }

  Future<String> exportLedgerCsv(Session s) async {
    await _require(s, {'official'});
    final incidents = await Incident.db.find(s, orderBy: (t) => t.createdAt);
    final events = await CaseEvent.db.find(s, orderBy: (t) => t.createdAt);
    final lots = await MaterialLot.db.find(s);
    final handoffs = await Handoff.db.find(s);
    final lotsByCase = {for (final l in lots) l.incidentId: l};
    final receiptsByCase = {for (final h in handoffs) h.incidentId: h};
    String csv(Object? value) =>
        '"${(value ?? '').toString().replaceAll('"', '""')}"';
    final rows = <String>[
      'case_id,source,area,report_time,status,event_time,actor_id,from_status,to_status,reason,crew_id,facility_id,dust_control,items,crew_measured_kg,received_kg,receipt_reference,after_photo_present,closed_verified',
    ];
    for (final incident in incidents) {
      final history = events.where((e) => e.incidentId == incident.id).toList();
      final lot = lotsByCase[incident.id];
      final receipt = receiptsByCase[incident.id];
      for (final event in history) {
        rows.add(
          [
            incident.id,
            incident.source,
            incident.area,
            incident.createdAt.toIso8601String(),
            incident.status,
            event.createdAt.toIso8601String(),
            event.actorId,
            event.fromStatus,
            event.toStatus,
            event.reason,
            incident.crewId,
            incident.facilityId,
            lot?.dustControl,
            lot?.items,
            lot?.measuredKg,
            receipt?.receivedKg,
            receipt?.receiptReference,
            lot?.afterPhotoPath != null,
            incident.status == 'closed' && receipt != null,
          ].map(csv).join(','),
        );
      }
    }
    return rows.join('\n');
  }
}
