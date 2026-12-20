import 'dart:async';

import 'package:testing_client/testing_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'dashboard_views.dart';
import 'design_tokens.dart';
import 'road_route_map.dart';

class DustLoopHome extends StatefulWidget {
  const DustLoopHome({super.key});
  @override
  State<DustLoopHome> createState() => _DustLoopHomeState();
}

class _DustLoopHomeState extends State<DustLoopHome> {
  RoleProfile? user;
  List<Incident> cases = [];
  List<Crew> crews = [];
  List<Facility> facilities = [];
  Map<int, AssignmentSuggestion> assignmentHints = {};
  List<CameraCandidate> cameras = [];
  Map<String, double> totals = {};
  bool busy = true;
  String? error;
  int page = 0;
  String worklistSort = 'Priority';
  String get role => user?.role ?? 'public';

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() async {
    setState(() {
      // Keep the current page visible while refreshing existing data.
      busy = user == null;
      error = null;
    });
    try {
      final p = await client.dustloop.profile();
      final i = await client.dustloop.incidents();
      final c = p.role == 'official' || p.role == 'crew'
          ? await client.dustloop.crews()
          : <Crew>[];
      final f = p.role == 'official' || p.role == 'crew' || p.role == 'partner'
          ? await client.dustloop.facilities()
          : <Facility>[];
      final k = p.role == 'official'
          ? await client.dustloop.cameraCandidates()
          : <CameraCandidate>[];
      final t = p.role == 'official'
          ? await client.dustloop.analytics()
          : <String, double>{};
      final hints = <int, AssignmentSuggestion>{};
      if (p.role == 'official') {
        await Future.wait(
          i
              .where(
                (item) =>
                    ['approved', 'assignment_declined'].contains(item.status) ||
                    (item.status == 'under_review' &&
                        item.category != 'unknown'),
              )
              .map((item) async {
                try {
                  hints[item.id!] = await client.dustloop.suggest(item.id!);
                } catch (_) {
                  // The case stays on the worklist if a suggestion is unavailable.
                }
              }),
        );
      }
      if (!mounted) return;
      setState(() {
        user = p;
        cases = i;
        crews = c;
        facilities = f;
        assignmentHints = hints;
        cameras = k;
        totals = t;
        busy = false;
      });
    } catch (e) {
      if (mounted) {
        if (user != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not refresh: $e')),
          );
        }
        setState(() {
          busy = false;
          if (user == null) error = '$e';
        });
      }
    }
  }

  Future<void> save(Future<void> Function() operation) async {
    try {
      await operation();
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Saved to DustLoop')));
      await reload();
    } catch (e) {
      if (mounted)
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width > 780;
    final official = role == 'official';
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: DustColors.forest,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.eco_rounded,
                color: DustColors.white,
                size: 21,
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'DustLoop',
                  style: TextStyle(
                    color: DustColors.ink,
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'CODE MANIACS · YGST027',
                  style: TextStyle(
                    color: DustColors.muted,
                    fontSize: 9,
                    letterSpacing: .6,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: showNotifications,
            tooltip: 'Status notices',
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: reload,
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
          ),
          PopupMenuButton<String>(
            tooltip: 'Account',
            onSelected: (choice) async {
              if (choice == 'code') await roleCode();
              if (choice == 'out') await client.auth.signOutDevice();
            },
            itemBuilder: (_) => [
              PopupMenuItem(enabled: false, child: Text('Role: $role')),
              PopupMenuItem(
                value: 'code',
                enabled: role == 'public' && !busy,
                child: Text(
                  role == 'public'
                      ? 'Enter demo role code'
                      : 'To change role, sign out first',
                ),
              ),
              const PopupMenuItem(value: 'out', child: Text('Sign out')),
            ],
          ),
        ],
      ),
      body: Row(
        children: [
          if (official && wide)
            NavigationRail(
              selectedIndex: page,
              labelType: NavigationRailLabelType.all,
              onDestinationSelected: (v) => setState(() => page = v),
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  label: Text('Dashboard'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.bar_chart_outlined),
                  label: Text('Material analytics'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.groups_outlined),
                  label: Text('Workers & resources'),
                ),
              ],
            ),
          Expanded(
            child: busy
                ? const Center(child: CircularProgressIndicator())
                : error != null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(error!),
                        FilledButton(
                          onPressed: reload,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                : page == 1 && official
                ? analytics()
                : page == 2 && official
                ? resources()
                : dashboard(),
          ),
        ],
      ),
      bottomNavigationBar: official && !wide
          ? NavigationBar(
              selectedIndex: page,
              onDestinationSelected: (v) => setState(() => page = v),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  label: 'Dashboard',
                ),
                NavigationDestination(
                  icon: Icon(Icons.bar_chart_outlined),
                  label: 'Analytics',
                ),
                NavigationDestination(
                  icon: Icon(Icons.groups_outlined),
                  label: 'Resources',
                ),
              ],
            )
          : null,
      floatingActionButton: role == 'public' && !busy
          ? FloatingActionButton.extended(
              onPressed: report,
              backgroundColor: DustColors.forest,
              foregroundColor: DustColors.white,
              icon: const Icon(Icons.add_a_photo_outlined),
              label: const Text('Report debris'),
            )
          : null,
    );
  }

  Widget dashboard() => DustDashboard(
    role: role,
    cases: cases,
    cameras: cameras,
    totals: totals,
    facilities: facilities,
    crews: crews,
    myCrew: role == 'crew'
        ? crews.where((crew) => crew.leadAuthId == user?.authId).firstOrNull
        : null,
    assignmentHints: assignmentHints,
    worklistSort: worklistSort,
    onWorklistSort: (value) => setState(() => worklistSort = value),
    onRefresh: reload,
    onCase: detail,
    onTaskAction: taskAction,
    onRoute: getRoadDirections,
    onCamera: (candidate) {
      save(() async {
        await client.dustloop.validateCamera(candidate.id!);
      });
    },
  );

  Future<void> taskAction(Incident item) async {
    if (role == 'official' &&
        ['approved', 'assignment_declined'].contains(item.status)) {
      await assign(item);
    } else if (role == 'crew' && item.status == 'assigned') {
      await save(() async {
        await client.dustloop.crewAction(item.id!, 'accept', 'Accepted');
      });
    } else if (role == 'crew' && item.status == 'crew_accepted') {
      await save(() async {
        await client.dustloop.crewAction(item.id!, 'arrive', 'Arrived on site');
      });
    } else if (role == 'crew' && item.status == 'on_site') {
      await collect(item);
    } else if (role == 'partner' && item.status == 'collected') {
      await receive(item);
    } else {
      await detail(item);
    }
  }

  Future<void> getRoadDirections(Incident item) async {
    final shareLocation = await ask(
      'Get road directions?',
      [
        const Text(
          'DustLoop will send your current location and this report’s coordinates to the OSRM demo routing service to calculate a driving route. Your starting location is not saved in DustLoop.',
          style: TextStyle(color: DustColors.muted, height: 1.4),
        ),
      ],
      'Share location & route',
    );
    if (!shareLocation || !mounted) return;

    double? latitude;
    double? longitude;
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        throw Exception('Location services are turned off');
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw Exception('Location permission was not granted');
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      latitude = position.latitude;
      longitude = position.longitude;
    } catch (error) {
      final lat = TextEditingController();
      final lng = TextEditingController();
      final entered = await ask(
        'Enter your starting coordinates',
        [
          Text('Could not read device location: $error'),
          field(lat, 'Starting latitude', keyboard: TextInputType.number),
          field(lng, 'Starting longitude', keyboard: TextInputType.number),
        ],
        'Use coordinates',
      );
      if (!entered || !mounted) return;
      latitude = double.tryParse(lat.text.trim());
      longitude = double.tryParse(lng.text.trim());
      lat.dispose();
      lng.dispose();
      final startLatitude = latitude;
      final startLongitude = longitude;
      if (startLatitude == null ||
          startLongitude == null ||
          !startLatitude.isFinite ||
          !startLongitude.isFinite ||
          startLatitude < -90 ||
          startLatitude > 90 ||
          startLongitude < -180 ||
          startLongitude > 180) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Enter valid latitude and longitude')),
        );
        return;
      }
    }

    try {
      final startLatitude = latitude;
      final startLongitude = longitude;
      if (startLatitude == null || startLongitude == null) return;
      final routeJson = await client.dustloop.roadRoute(
        item.id!,
        startLatitude,
        startLongitude,
      );
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text('Road route to DL-${item.id}'),
          content: SizedBox(
            width: 620,
            height: MediaQuery.sizeOf(ctx).height * .7,
            child: RoadRouteMap(routeJson: routeJson),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not calculate route: $error')),
        );
      }
    }
  }

  Widget analytics() => DustAnalytics(
    totals: totals,
    onRefresh: reload,
    onCopyLedger: () {
      save(() async {
        final csv = await client.dustloop.exportLedgerCsv();
        await Clipboard.setData(ClipboardData(text: csv));
      });
    },
  );

  Widget resources() => DustResources(
    crews: crews,
    facilities: facilities,
    onEditCrew: editCrew,
    onEditFacility: editFacility,
    onRefresh: reload,
  );

  Future<void> roleCode() async {
    var selectedRole = 'official';
    final code = TextEditingController();
    final yes = await ask('Demo staff access', [
      const Text(
        'Use a separate email address for each staff role. Sign out before switching roles.',
        style: TextStyle(color: DustColors.muted),
      ),
      const SizedBox(height: 12),
      DropdownButtonFormField<String>(
        initialValue: selectedRole,
        decoration: const InputDecoration(labelText: 'Staff role'),
        items: const [
          DropdownMenuItem(value: 'official', child: Text('Official')),
          DropdownMenuItem(value: 'crew', child: Text('Crew lead')),
          DropdownMenuItem(value: 'partner', child: Text('Recovery partner')),
        ],
        onChanged: (value) => selectedRole = value ?? 'official',
      ),
      field(code, 'Demo access code'),
    ], 'Continue');
    if (yes)
      await save(() async {
        await client.dustloop.claimDemoRole(selectedRole, code.text.trim());
        page = 0;
      });
  }

  Future<void> showNotifications() async {
    final notices = await client.dustloop.notifications();
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Status notices'),
        content: SizedBox(
          width: 420,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (notices.isEmpty) const Text('No status updates yet.'),
                ...notices.map(
                  (n) => ListTile(
                    leading: Icon(
                      n.isRead
                          ? Icons.notifications_none
                          : Icons.notifications_active,
                    ),
                    title: Text(n.message),
                    subtitle: Text(n.createdAt.toLocal().toString()),
                    onTap: () async {
                      await client.dustloop.markNotificationRead(n.id!);
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget field(
    TextEditingController c,
    String label, {
    TextInputType? keyboard,
    int lines = 1,
  }) => TextField(
    controller: c,
    keyboardType: keyboard,
    maxLines: lines,
    decoration: InputDecoration(labelText: label),
  );

  Future<bool> ask(String title, List<Widget> fields, String button) async =>
      await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(mainAxisSize: MainAxisSize.min, children: fields),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(button),
            ),
          ],
        ),
      ) ??
      false;

  Future<String?> upload(XFile? photo, String kind, int? incidentId) async {
    if (photo == null) return null;
    final bytes = await photo.readAsBytes();
    if (bytes.length > 8 * 1024 * 1024)
      throw Exception('Photo must be under 8 MB');
    final answer = await client.dustloop.uploadDescription(kind, incidentId);
    final index = answer.indexOf('|');
    final path = answer.substring(0, index);
    await FileUploader(answer.substring(index + 1)).upload(Stream.value(bytes));
    if (!await client.dustloop.verifyUpload(path))
      throw Exception('Photo upload failed');
    return path;
  }

  Future<void> report() async {
    final desc = TextEditingController();
    final area = TextEditingController(text: 'Central');
    final lat = TextEditingController(text: '28.6139');
    final lng = TextEditingController(text: '77.2090');
    XFile? photo;
    bool dust = false, blocked = false, ewaste = false;
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: const Text('Report debris'),
          content: SizedBox(
            width: 450,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Add a photo and GPS position or enter coordinates manually.',
                  ),
                  field(desc, 'Description', lines: 3),
                  field(area, 'Service area'),
                  Row(
                    children: [
                      Expanded(
                        child: field(
                          lat,
                          'Latitude',
                          keyboard: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: field(
                          lng,
                          'Longitude',
                          keyboard: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      try {
                        final permission = await Geolocator.requestPermission();
                        if (permission == LocationPermission.denied ||
                            permission == LocationPermission.deniedForever)
                          return;
                        final p = await Geolocator.getCurrentPosition();
                        update(() {
                          lat.text = '${p.latitude}';
                          lng.text = '${p.longitude}';
                        });
                      } catch (e) {
                        if (ctx.mounted)
                          ScaffoldMessenger.of(ctx).showSnackBar(
                            SnackBar(content: Text('Location unavailable: $e')),
                          );
                      }
                    },
                    icon: const Icon(Icons.my_location),
                    label: const Text('Use current location'),
                  ),
                  Wrap(
                    spacing: 5,
                    children: [
                      FilterChip(
                        label: const Text('Dust'),
                        selected: dust,
                        onSelected: (v) => update(() => dust = v),
                      ),
                      FilterChip(
                        label: const Text('Obstruction'),
                        selected: blocked,
                        onSelected: (v) => update(() => blocked = v),
                      ),
                      FilterChip(
                        label: const Text('Suspected e-waste'),
                        selected: ewaste,
                        onSelected: (v) => update(() => ewaste = v),
                      ),
                    ],
                  ),
                  Text(photo?.name ?? 'Photo required'),
                  const Text(
                    'A configured image service may suggest a material type. '
                    'An official checks every report before assignment.',
                  ),
                  Wrap(
                    children: [
                      TextButton.icon(
                        onPressed: () async {
                          final p = await ImagePicker().pickImage(
                            source: ImageSource.camera,
                            maxWidth: 1600,
                            imageQuality: 75,
                          );
                          if (p != null) update(() => photo = p);
                        },
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                      ),
                      TextButton.icon(
                        onPressed: () async {
                          final p = await ImagePicker().pickImage(
                            source: ImageSource.gallery,
                            maxWidth: 1600,
                            imageQuality: 75,
                          );
                          if (p != null) update(() => photo = p);
                        },
                        icon: const Icon(Icons.upload),
                        label: const Text('Upload'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
    if (yes == true)
      await save(() async {
        if (photo == null) throw Exception('Please attach a photo');
        final latitude = double.tryParse(lat.text.trim());
        final longitude = double.tryParse(lng.text.trim());
        if (latitude == null ||
            longitude == null ||
            !latitude.isFinite ||
            !longitude.isFinite ||
            latitude < -90 ||
            latitude > 90 ||
            longitude < -180 ||
            longitude > 180) {
          throw Exception('Enter valid latitude and longitude');
        }
        if (desc.text.trim().length < 8 || area.text.trim().isEmpty) {
          throw Exception('Enter a description and service area');
        }
        final path = await upload(photo, 'report', null);
        await client.dustloop.submit(
          desc.text,
          area.text,
          latitude,
          longitude,
          [
            if (dust) 'dust',
            if (blocked) 'obstruction',
            if (ewaste) 'ewaste',
          ].join(','),
          path,
        );
      });
  }

  Future<void> detail(Incident item) async {
    late final List<CaseEvent> events;
    late final List<MaterialLot> lots;
    late final Handoff? handoff;
    late final String? imageUrl;
    late final String? afterUrl;
    late final String? receiptUrl;
    try {
      events = await client.dustloop.events(item.id!);
      lots = await client.dustloop.lots(item.id!);
      handoff = await client.dustloop.handoff(item.id!);
      imageUrl = await client.dustloop.photoUrl(item.id!, 'report');
      afterUrl = await client.dustloop.photoUrl(item.id!, 'after');
      receiptUrl = await client.dustloop.photoUrl(item.id!, 'receipt');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open case: $e')),
        );
      }
      return;
    }
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Case DL-${item.id} • ${item.status.replaceAll('_', ' ')}'),
        content: SizedBox(
          width: 600,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (imageUrl != null)
                  Image.network(
                    imageUrl,
                    height: 180,
                    errorBuilder: (a, b, c) => const Text('Photo unavailable'),
                  ),
                if (afterUrl != null) ...[
                  const Text('After collection'),
                  Image.network(
                    afterUrl,
                    height: 180,
                    errorBuilder: (a, b, c) =>
                        const Text('After photo unavailable'),
                  ),
                ],
                if (receiptUrl != null) ...[
                  const Text('Receipt proof'),
                  Image.network(
                    receiptUrl,
                    height: 160,
                    errorBuilder: (a, b, c) =>
                        const Text('Receipt photo unavailable'),
                  ),
                ],
                Text(
                  item.description,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text('${item.area} • ${item.latitude}, ${item.longitude}'),
                if (role == 'crew') ...[
                  const SizedBox(height: 10),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Collection location',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                          Text(
                            '${item.area} • ${item.latitude}, ${item.longitude}',
                          ),
                          TextButton.icon(
                            onPressed: () async {
                              await Clipboard.setData(
                                ClipboardData(
                                  text: '${item.latitude},${item.longitude}',
                                ),
                              );
                              if (ctx.mounted) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  const SnackBar(
                                    content: Text('Coordinates copied'),
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.copy_outlined),
                            label: const Text('Copy coordinates'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                Text('Source: ${item.source} • material: ${item.category}'),
                if (item.modelVersion != null) ...[
                  Text(
                    'AI suggestion: ${item.category} • size ${item.sizeBand} • '
                    'confidence ${((item.confidence ?? 0) * 100).round()}%',
                  ),
                  const Text(
                    'Image-only suggestion; official review is required.',
                  ),
                ],
                Text('Priority ${item.priority}: ${item.priorityReason}'),
                if (item.duplicateOfId != null)
                  Text('Nearby recent case #${item.duplicateOfId}'),
                if (item.crewId != null)
                  Text(
                    '${crews.where((c) => c.id == item.crewId).map((c) => c.name).firstOrNull ?? 'Crew #${item.crewId}'} → '
                    '${facilities.where((f) => f.id == item.facilityId).map((f) => f.name).firstOrNull ?? 'facility #${item.facilityId}'}',
                  ),
                if (role == 'crew' && item.crewId != null) ...[
                  const Text(
                    'Route note: straight-line location estimate only. Confirm the road route locally.',
                  ),
                  const Text(
                    'Field checklist: check site safety, control dust, separate material, '
                    'record items and measured weight, add an after photo, then deliver '
                    'to the assigned destination.',
                  ),
                ],
                if (lots.isNotEmpty)
                  Text(
                    'Crew: ${lots.first.measuredKg} kg ${lots.first.category}; '
                    '${lots.first.items}; control: ${lots.first.dustControl}',
                  ),
                if (handoff != null)
                  Text(
                    'Receipt: ${handoff.receivedKg} kg • ${handoff.receiptReference}',
                  ),
                const Divider(),
                Text(
                  'Case ledger',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                ...events.map(
                  (e) => ListTile(
                    dense: true,
                    title: Text('${e.fromStatus} → ${e.toStatus}'),
                    subtitle: Text(
                      '${e.reason}\n${e.createdAt.toLocal()} • ${e.actorId}',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          if (role == 'official' &&
              [
                'under_review',
                'needs_information',
                'reopened',
                'unsafe_material_hold',
              ].contains(item.status))
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                review(item);
              },
              child: const Text('Review'),
            ),
          if (role == 'official' &&
              ['approved', 'assignment_declined'].contains(item.status))
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                assign(item);
              },
              child: const Text('Approve assignment'),
            ),
          if (role == 'official' && item.status == 'collected')
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                assign(item);
              },
              child: const Text('Change destination'),
            ),
          if (role == 'official' && item.status == 'awaiting_verification')
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                save(() async {
                  await client.dustloop.close(
                    item.id!,
                    'Official checked proof and receipt',
                  );
                });
              },
              child: const Text('Verify & close'),
            ),
          if (role == 'official' && item.status == 'closed')
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                reopen(item);
              },
              child: const Text('Reopen'),
            ),
          if (role == 'public' && item.status == 'needs_information')
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                addInformation(item);
              },
              child: const Text('Add information'),
            ),
          if (role == 'crew' && item.status == 'assigned') ...[
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                save(() async {
                  await client.dustloop.crewAction(
                    item.id!,
                    'decline',
                    'Crew unavailable',
                  );
                });
              },
              child: const Text('Decline'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                save(() async {
                  await client.dustloop.crewAction(
                    item.id!,
                    'accept',
                    'Accepted',
                  );
                });
              },
              child: const Text('Accept'),
            ),
          ],
          if (role == 'crew' && item.status == 'crew_accepted')
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                save(() async {
                  await client.dustloop.crewAction(
                    item.id!,
                    'arrive',
                    'Arrived on site',
                  );
                });
              },
              child: const Text('Mark arrival'),
            ),
          if (role == 'crew' && item.status == 'on_site') ...[
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                flagUnsafe(item);
              },
              child: const Text('Flag unsafe material'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                collect(item);
              },
              child: const Text('Record collection'),
            ),
          ],
          if (role == 'partner' && item.status == 'collected')
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                receive(item);
              },
              child: const Text('Confirm receipt'),
            ),
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Future<void> addInformation(Incident item) async {
    final note = TextEditingController();
    final yes = await ask('Add requested information', [
      field(note, 'Additional details', lines: 3),
    ], 'Send update');
    if (yes)
      await save(() async {
        await client.dustloop.addInformation(item.id!, note.text);
      });
  }

  Future<void> reopen(Incident item) async {
    final reason = TextEditingController();
    final yes = await ask('Reopen DL-${item.id}', [
      field(reason, 'Reason for reopening', lines: 2),
    ], 'Reopen case');
    if (yes) {
      await save(() async {
        await client.dustloop.reopen(item.id!, reason.text);
      });
    }
  }

  Future<void> flagUnsafe(Incident item) async {
    final reason = TextEditingController();
    final yes = await ask('Hold unsafe material', [
      field(reason, 'Safety concern', lines: 2),
    ], 'Send for official review');
    if (yes) {
      await save(() async {
        await client.dustloop.crewAction(item.id!, 'unsafe', reason.text);
      });
    }
  }

  Future<void> review(Incident item) async {
    String decision = 'approved';
    String category = item.category == 'unknown' ? 'clean_cd' : item.category;
    final reason = TextEditingController();
    final priority = TextEditingController();
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: Text('Review DL-${item.id}'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: decision,
                  decoration: const InputDecoration(labelText: 'Decision'),
                  items:
                      [
                            'approved',
                            'needs_information',
                            'duplicate',
                            'rejected',
                            'unsafe_material_hold',
                          ]
                          .map(
                            (v) => DropdownMenuItem(value: v, child: Text(v)),
                          )
                          .toList(),
                  onChanged: (v) => update(() => decision = v!),
                ),
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(
                    labelText: 'Material stream',
                  ),
                  items: ['clean_cd', 'ewaste', 'residual', 'unknown']
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                  onChanged: (v) => update(() => category = v!),
                ),
                field(reason, 'Reason (required for rejection or override)'),
                field(
                  priority,
                  'Priority override (optional)',
                  keyboard: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save review'),
            ),
          ],
        ),
      ),
    );
    if (yes == true)
      await save(() async {
        await client.dustloop.review(
          item.id!,
          decision,
          category,
          reason.text,
          priority.text.isEmpty ? null : int.parse(priority.text),
        );
      });
  }

  Future<void> assign(Incident item) async {
    final suggestion = await client.dustloop.suggest(item.id!);
    if (!mounted) return;
    final rerouting = item.status == 'collected';
    int? crewId = rerouting ? item.crewId : suggestion.crewId;
    int? facilityId = suggestion.facilityId;
    final eligibleCrews = crews
        .where(
          (crew) =>
              crew.available &&
              crew.leadAuthId != null &&
              crew.area.trim().toLowerCase() ==
                  item.area.trim().toLowerCase() &&
              crew.skills
                  .split(',')
                  .map((s) => s.trim())
                  .contains(item.category) &&
              crew.capacityKg >= (item.sizeBand == 'large' ? 500 : 100) &&
              (!item.flags.contains('dust') ||
                  crew.tools
                      .split(',')
                      .map((s) => s.trim())
                      .contains('sprayer')),
        )
        .toList();
    final eligibleFacilities = facilities
        .where(
          (facility) =>
              facility.available &&
              facility.acceptedStreams.split(',').contains(item.category),
        )
        .toList();
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: Text(rerouting ? 'Change destination' : 'Approve assignment'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(suggestion.explanation),
                Text(suggestion.routeNote),
                Text(
                  'Site: ${item.area} • ${item.latitude}, ${item.longitude}',
                ),
                if (rerouting)
                  Text('Collecting crew #${item.crewId}')
                else
                  DropdownButtonFormField<int>(
                    initialValue: crewId,
                    decoration: const InputDecoration(labelText: 'Crew'),
                    items: eligibleCrews
                        .map(
                          (c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.name),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => update(() => crewId = v),
                  ),
                DropdownButtonFormField<int>(
                  initialValue: facilityId,
                  decoration: const InputDecoration(labelText: 'Destination'),
                  items: eligibleFacilities
                      .map(
                        (f) =>
                            DropdownMenuItem(value: f.id, child: Text(f.name)),
                      )
                      .toList(),
                  onChanged: (v) => update(() => facilityId = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: crewId == null || facilityId == null
                  ? null
                  : () => Navigator.pop(ctx, true),
              child: Text(rerouting ? 'Save destination' : 'Approve dispatch'),
            ),
          ],
        ),
      ),
    );
    if (yes == true)
      await save(() async {
        await client.dustloop.assign(item.id!, crewId!, facilityId!);
      });
  }

  Future<void> collect(Incident item) async {
    final items = TextEditingController();
    final kg = TextEditingController();
    final control = TextEditingController();
    String category = item.category;
    XFile? photo;
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: const Text('Collection proof'),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: category,
                  decoration: const InputDecoration(
                    labelText: 'Material found',
                  ),
                  items: ['clean_cd', 'ewaste', 'residual']
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                  onChanged: (v) => update(() => category = v!),
                ),
                const Text(
                  'If this differs from the review, the official must check the destination before receipt.',
                ),
                field(items, 'Items collected'),
                field(kg, 'Measured kg', keyboard: TextInputType.number),
                field(control, 'Dust control used'),
                Text(photo?.name ?? 'After photo required'),
                TextButton.icon(
                  onPressed: () async {
                    final p = await ImagePicker().pickImage(
                      source: ImageSource.gallery,
                      maxWidth: 1600,
                      imageQuality: 75,
                    );
                    if (p != null) update(() => photo = p);
                  },
                  icon: const Icon(Icons.add_a_photo),
                  label: const Text('Add after photo'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save collection'),
            ),
          ],
        ),
      ),
    );
    if (yes == true)
      await save(() async {
        final path = await upload(photo, 'after', item.id);
        await client.dustloop.collect(
          item.id!,
          category,
          items.text,
          double.parse(kg.text),
          control.text,
          path,
        );
      });
  }

  Future<void> receive(Incident item) async {
    final kg = TextEditingController();
    final ref = TextEditingController();
    XFile? receiptPhoto;
    final destination =
        facilities
            .where((f) => f.id == item.facilityId)
            .map((f) => f.name)
            .firstOrNull ??
        'Facility #${item.facilityId}';
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: Text('Receive DL-${item.id}'),
          content: SizedBox(
            width: 440,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Destination: $destination'),
                  Text('Material: ${item.category} • Area: ${item.area}'),
                  field(
                    kg,
                    'Received weight kg',
                    keyboard: TextInputType.number,
                  ),
                  field(ref, 'Receipt reference'),
                  const SizedBox(height: 10),
                  Text(receiptPhoto?.name ?? 'Receipt photo (optional)'),
                  TextButton.icon(
                    onPressed: () async {
                      final picked = await ImagePicker().pickImage(
                        source: ImageSource.gallery,
                        maxWidth: 1600,
                        imageQuality: 75,
                      );
                      if (picked != null) update(() => receiptPhoto = picked);
                    },
                    icon: const Icon(Icons.add_a_photo_outlined),
                    label: const Text('Add receipt photo'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Confirm receipt'),
            ),
          ],
        ),
      ),
    );
    if (yes == true)
      await save(() async {
        final weight = double.tryParse(kg.text.trim());
        if (weight == null || !weight.isFinite || weight <= 0) {
          throw Exception('Enter a valid received weight');
        }
        final photoPath = await upload(receiptPhoto, 'receipt', item.id);
        await client.dustloop.receive(
          item.id!,
          item.category,
          weight,
          ref.text,
          photoPath,
        );
      });
  }

  Future<void> editCrew([Crew? old]) async {
    final name = TextEditingController(text: old?.name);
    final area = TextEditingController(text: old?.area ?? 'Central');
    final skills = TextEditingController(
      text: old?.skills ?? 'clean_cd,residual',
    );
    final tools = TextEditingController(text: old?.tools ?? 'sprayer,gloves');
    final capacity = TextEditingController(text: '${old?.capacityKg ?? 500}');
    var available = old?.available ?? true;
    final yes = await ask('Crew details', [
      field(name, 'Name'),
      field(area, 'Area'),
      field(skills, 'Skills (comma separated)'),
      field(tools, 'Tools (comma separated)'),
      field(capacity, 'Capacity kg', keyboard: TextInputType.number),
      DropdownButtonFormField<bool>(
        initialValue: available,
        decoration: const InputDecoration(labelText: 'Availability'),
        items: const [
          DropdownMenuItem(
            value: true,
            child: Text('Available for assignment'),
          ),
          DropdownMenuItem(value: false, child: Text('Paused')),
        ],
        onChanged: (value) => available = value ?? true,
      ),
    ], 'Save');
    if (yes)
      await save(() async {
        await client.dustloop.saveCrew(
          old?.id,
          name.text,
          area.text,
          skills.text,
          tools.text,
          double.parse(capacity.text),
          available,
        );
      });
  }

  Future<void> editFacility([Facility? old]) async {
    final name = TextEditingController(text: old?.name);
    final area = TextEditingController(text: old?.area ?? 'Central');
    final streams = TextEditingController(
      text: old?.acceptedStreams ?? 'clean_cd',
    );
    var available = old?.available ?? true;
    final yes = await ask('Facility details', [
      field(name, 'Name'),
      field(area, 'Area'),
      field(streams, 'Accepted streams (comma separated)'),
      DropdownButtonFormField<bool>(
        initialValue: available,
        decoration: const InputDecoration(labelText: 'Availability'),
        items: const [
          DropdownMenuItem(value: true, child: Text('Receiving material')),
          DropdownMenuItem(value: false, child: Text('Paused')),
        ],
        onChanged: (value) => available = value ?? true,
      ),
    ], 'Save');
    if (yes)
      await save(() async {
        await client.dustloop.saveFacility(
          old?.id,
          name.text,
          area.text,
          streams.text,
          available,
        );
      });
  }
}
