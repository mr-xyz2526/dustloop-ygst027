import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:testing_client/testing_client.dart';

import 'analytics_charts.dart';
import 'design_tokens.dart';

class DustDashboard extends StatelessWidget {
  const DustDashboard({
    super.key,
    required this.role,
    required this.cases,
    required this.cameras,
    required this.totals,
    required this.onRefresh,
    required this.onCase,
    required this.onCamera,
    this.onTaskAction,
    this.onRoute,
    this.facilities = const [],
    this.crews = const [],
    this.myCrew,
    this.assignmentHints = const {},
    this.worklistSort = 'Priority',
    this.onWorklistSort,
  });

  final String role;
  final List<Incident> cases;
  final List<CameraCandidate> cameras;
  final Map<String, double> totals;
  final Future<void> Function() onRefresh;
  final void Function(Incident) onCase;
  final void Function(CameraCandidate) onCamera;
  final Future<void> Function(Incident)? onTaskAction;
  final Future<void> Function(Incident)? onRoute;
  final List<Facility> facilities;
  final List<Crew> crews;
  final Crew? myCrew;
  final Map<int, AssignmentSuggestion> assignmentHints;
  final String worklistSort;
  final ValueChanged<String>? onWorklistSort;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= 820;
      final official = role == 'official';
      final review = cases
          .where(
            (item) => [
              'under_review',
              'needs_information',
              'reopened',
              'unsafe_material_hold',
            ].contains(item.status),
          )
          .toList();
      final proposals = cases
          .where(
            (item) => ['approved', 'assignment_declined'].contains(item.status),
          )
          .toList();
      final active = cases
          .where(
            (item) => [
              'assigned',
              'crew_accepted',
              'on_site',
              'collected',
              'received',
              'awaiting_verification',
            ].contains(item.status),
          )
          .toList();
      final pendingCameras = cameras
          .where((camera) => camera.status == 'pending')
          .toList();
      final panels = [
        _operationPanel(
          context,
          number: '01',
          title: 'Reports to review',
          subtitle: 'Public reports waiting for a decision',
          icon: Icons.fact_check_outlined,
          color: DustColors.forest,
          count: review.length,
          children: _caseRows(review),
        ),
        _operationPanel(
          context,
          number: '02',
          title: 'Assignment proposals',
          subtitle: 'Human approval before dispatch',
          icon: Icons.route_outlined,
          color: DustColors.green,
          count: proposals.length,
          children: _caseRows(proposals),
        ),
        _operationPanel(
          context,
          number: '03',
          title: 'Camera candidates',
          subtitle: 'Simulated demo feed · no live camera',
          icon: Icons.videocam_outlined,
          color: DustColors.leaf,
          count: pendingCameras.length,
          children: pendingCameras.isEmpty
              ? [_empty('No simulated candidates awaiting validation.')]
              : pendingCameras
                    .map(
                      (camera) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Container(
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: DustColors.canvas,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                camera.sourceName,
                                style: const TextStyle(
                                  color: DustColors.ink,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${camera.area} · SIMULATED',
                                style: const TextStyle(
                                  color: DustColors.muted,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 10),
                              FilledButton.tonalIcon(
                                onPressed: () => onCamera(camera),
                                icon: const Icon(Icons.check_circle_outline),
                                label: const Text('Validate candidate'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
        ),
        _operationPanel(
          context,
          number: '04',
          title: 'Active jobs',
          subtitle: 'Collection, handoff and verification',
          icon: Icons.local_shipping_outlined,
          color: DustColors.warning,
          count: active.length,
          children: _caseRows(active),
        ),
      ];

      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: wide ? 30 : 16,
            vertical: 18,
          ),
          children: [
            if (official || role == 'public') ...[
              _hero(context, official),
              const SizedBox(height: 24),
            ],
            if (official) ...[
              _sectionTitle(context, 'At a glance', 'Live case ledger'),
              const SizedBox(height: 13),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _miniMetric(
                    'Open cases',
                    totals['open'] ?? 0,
                    Icons.inbox_outlined,
                    wide,
                  ),
                  _miniMetric(
                    'Overdue',
                    totals['overdue'] ?? 0,
                    Icons.schedule_outlined,
                    wide,
                  ),
                  _miniMetric(
                    'Verified kg',
                    totals['verifiedKg'] ?? 0,
                    Icons.eco_outlined,
                    wide,
                  ),
                ],
              ),
              const SizedBox(height: 26),
              _sectionTitle(
                context,
                'Operations board',
                'Four queues, one clear workflow',
              ),
              const SizedBox(height: 13),
              if (wide) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: panels[0]),
                    const SizedBox(width: 16),
                    Expanded(child: panels[1]),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: panels[2]),
                    const SizedBox(width: 16),
                    Expanded(child: panels[3]),
                  ],
                ),
              ] else
                for (final panel in panels) ...[
                  panel,
                  const SizedBox(height: 14),
                ],
            ] else if (role == 'public') ...[
              _sectionTitle(
                context,
                'My reports',
                '${cases.length} ${cases.length == 1 ? 'case' : 'cases'}',
              ),
              const SizedBox(height: 13),
              _operationPanel(
                context,
                number: 'DL',
                title: 'Report history',
                subtitle: 'Tap a case for status, feedback and evidence',
                icon: Icons.article_outlined,
                color: DustColors.green,
                count: cases.length,
                children: _caseRows(cases),
              ),
            ] else ...[
              _fieldWorklist(context, wide),
            ],
            const SizedBox(height: 90),
          ],
        ),
      );
    },
  );

  Widget _fieldWorklist(BuildContext context, bool wide) {
    final isCrew = role == 'crew';
    final sortedCases = [...cases]
      ..sort((a, b) {
        switch (worklistSort) {
          case 'Newest':
            return b.createdAt.compareTo(a.createdAt);
          case 'Oldest':
            return a.createdAt.compareTo(b.createdAt);
          case 'Area':
            final byArea = a.area.toLowerCase().compareTo(b.area.toLowerCase());
            return byArea != 0 ? byArea : b.priority.compareTo(a.priority);
          case 'Status':
            final byStatus = a.status.compareTo(b.status);
            return byStatus != 0 ? byStatus : b.priority.compareTo(a.priority);
          default:
            final byPriority = b.priority.compareTo(a.priority);
            return byPriority != 0
                ? byPriority
                : a.createdAt.compareTo(b.createdAt);
        }
      });
    final ready = sortedCases
        .where(
          (item) => isCrew
              ? ['assigned', 'crew_accepted', 'on_site'].contains(item.status)
              : item.status == 'collected',
        )
        .toList();
    final later = sortedCases.where((item) => !ready.contains(item)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          context,
          isCrew ? 'Collection tasks' : 'Receiving desk',
          isCrew
              ? '${myCrew?.name ?? 'Your crew'} • ${myCrew?.skills.replaceAll(',', ', ') ?? 'waiting for a crew link'}'
              : 'Collected loads waiting for your receipt',
        ),
        Align(
          alignment: Alignment.centerRight,
          child: DropdownButton<String>(
            value: worklistSort,
            onChanged: (value) {
              if (value != null) onWorklistSort?.call(value);
            },
            items: const ['Priority', 'Newest', 'Oldest', 'Area', 'Status']
                .map(
                  (value) => DropdownMenuItem(
                    value: value,
                    child: Text('Sort: $value'),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _miniMetric(
              isCrew ? 'Needs crew action' : 'Ready to receive',
              ready.length.toDouble(),
              isCrew
                  ? Icons.local_shipping_outlined
                  : Icons.inventory_2_outlined,
              wide,
            ),
            _miniMetric(
              'Other cases',
              later.length.toDouble(),
              Icons.fact_check_outlined,
              wide,
            ),
          ],
        ),
        const SizedBox(height: 20),
        _operationPanel(
          context,
          number: '01',
          title: isCrew ? 'Your next collections' : 'Receipts to record',
          subtitle: isCrew
              ? 'Accept, arrive, then record measured collection evidence'
              : 'Confirm the material, weight and receipt reference',
          icon: isCrew ? Icons.route_outlined : Icons.receipt_long_outlined,
          color: DustColors.forest,
          count: ready.length,
          children: _taskRows(
            context,
            ready,
            emptyMessage: isCrew
                ? 'No collection assigned yet. An official must approve a report and dispatch it to your signed-in crew.'
                : 'No load is ready yet. A crew must record collection before you can confirm a receipt.',
          ),
        ),
        const SizedBox(height: 14),
        _operationPanel(
          context,
          number: '02',
          title: isCrew ? 'Handoffs & history' : 'Awaiting official check',
          subtitle: isCrew
              ? 'Collected loads and completed assignments'
              : 'Receipts already recorded and their verification status',
          icon: Icons.history_outlined,
          color: DustColors.leaf,
          count: later.length,
          children: _taskRows(
            context,
            later,
            emptyMessage: 'Completed steps will appear here.',
          ),
        ),
      ],
    );
  }

  List<Widget> _taskRows(
    BuildContext context,
    List<Incident> items, {
    required String emptyMessage,
  }) => items.isEmpty
      ? [_empty(emptyMessage)]
      : [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: DustColors.canvas,
                  border: Border.all(color: DustColors.border),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DL-${item.id}  •  ${_readable(item.status)}',
                      style: const TextStyle(
                        color: DustColors.forest,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.description,
                      style: const TextStyle(
                        color: DustColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Material: ${item.category}  •  Area: ${item.area}',
                      style: const TextStyle(color: DustColors.muted),
                    ),
                    if (role == 'crew') ...[
                      Text(
                        'Site: ${item.latitude}, ${item.longitude}',
                        style: const TextStyle(color: DustColors.ink),
                      ),
                      TextButton.icon(
                        onPressed: () async {
                          await Clipboard.setData(
                            ClipboardData(
                              text: '${item.latitude},${item.longitude}',
                            ),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Coordinates copied'),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.copy_outlined, size: 17),
                        label: const Text('Copy site coordinates'),
                      ),
                    ],
                    if (item.facilityId != null)
                      Text(
                        'Destination: ${_facilityName(item.facilityId!)}',
                        style: const TextStyle(color: DustColors.ink),
                      ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (_taskLabel(item) != null && onTaskAction != null)
                          FilledButton.icon(
                            onPressed: () => onTaskAction!(item),
                            icon: Icon(
                              role == 'crew'
                                  ? Icons.check_circle_outline
                                  : Icons.receipt_long_outlined,
                            ),
                            label: Text(_taskLabel(item)!),
                          ),
                        if (role == 'crew' &&
                            [
                              'assigned',
                              'crew_accepted',
                              'on_site',
                            ].contains(item.status) &&
                            onRoute != null)
                          OutlinedButton.icon(
                            onPressed: () => onRoute!(item),
                            icon: const Icon(Icons.map_outlined, size: 18),
                            label: const Text('Get directions'),
                          ),
                        OutlinedButton(
                          onPressed: () => onCase(item),
                          child: const Text('Case details'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ];

  String _facilityName(int id) =>
      facilities
          .where((facility) => facility.id == id)
          .map((facility) => facility.name)
          .firstOrNull ??
      'Facility #$id';

  String? _taskLabel(Incident item) {
    if (role == 'crew') {
      return switch (item.status) {
        'assigned' => 'Accept job',
        'crew_accepted' => 'Mark arrival',
        'on_site' => 'Record collection',
        _ => null,
      };
    }
    return item.status == 'collected' ? 'Confirm receipt' : null;
  }

  Widget _hero(BuildContext context, bool official) => ClipRRect(
    borderRadius: BorderRadius.circular(24),
    child: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [DustColors.forest, DustColors.green],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -76,
            right: -20,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: DustColors.white.withValues(alpha: .13),
                  width: 35,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  official ? 'FIELD OPERATIONS' : 'DUSTLOOP',
                  style: const TextStyle(
                    color: Color(0xFFD8F4DE),
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  official
                      ? 'A cleaner city starts here.'
                      : role == 'public'
                      ? 'Report it. We will track it.'
                      : role == 'crew'
                      ? 'Make every collection count.'
                      : 'Verify every handoff.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: DustColors.white,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  official
                      ? 'Review reports, approve dispatch and verify recovery with a clear evidence trail.'
                      : role == 'public'
                      ? 'Your report stays visible from first review to verified closure.'
                      : 'Every action is recorded in the case ledger.',
                  style: const TextStyle(
                    color: Color(0xFFE0F2E4),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _miniMetric(String label, double value, IconData icon, bool wide) =>
      Container(
        width: wide ? 220 : 162,
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: DustColors.white,
          border: Border.all(color: DustColors.border),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value.toStringAsFixed(value % 1 == 0 ? 0 : 1),
                    style: const TextStyle(
                      color: DustColors.ink,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    label,
                    style: const TextStyle(
                      color: DustColors.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(icon, color: DustColors.green, size: 24),
          ],
        ),
      );

  Widget _operationPanel(
    BuildContext context, {
    required String number,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required int count,
    required List<Widget> children,
  }) => Container(
    decoration: BoxDecoration(
      color: DustColors.white,
      border: Border.all(color: DustColors.border),
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0A174D36),
          blurRadius: 18,
          offset: Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 5,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: DustColors.pale,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: DustColors.forest),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      number,
                      style: const TextStyle(
                        color: DustColors.muted,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: DustColors.pale,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$count',
                      style: const TextStyle(
                        color: DustColors.forest,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(color: DustColors.muted),
              ),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      ],
    ),
  );

  List<Widget> _caseRows(List<Incident> items) => items.isEmpty
      ? [_empty('All clear for now. New cases will appear here.')]
      : [
          for (final item in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Material(
                color: DustColors.canvas,
                borderRadius: BorderRadius.circular(13),
                child: InkWell(
                  borderRadius: BorderRadius.circular(13),
                  onTap: () => onCase(item),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 18,
                              backgroundColor: DustColors.pale,
                              child: Text(
                                '${item.id}',
                                style: const TextStyle(
                                  color: DustColors.forest,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: DustColors.ink,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    '${item.area} · ${_readable(item.status)}',
                                    style: const TextStyle(
                                      color: DustColors.muted,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (role == 'official')
                              Text(
                                'P${item.priority}',
                                style: const TextStyle(
                                  color: DustColors.forest,
                                  fontWeight: FontWeight.w900,
                                ),
                              )
                            else
                              const Icon(
                                Icons.chevron_right_rounded,
                                color: DustColors.green,
                              ),
                          ],
                        ),
                        if (role == 'official' &&
                            [
                              'approved',
                              'assignment_declined',
                            ].contains(item.status)) ...[
                          const SizedBox(height: 9),
                          Text(
                            assignmentHints[item.id] == null
                                ? 'Finding a matching crew and destination…'
                                : 'Suggested: ${crews.where((c) => c.id == assignmentHints[item.id]?.crewId).map((c) => c.name).firstOrNull ?? 'No eligible crew lead'} → ${assignmentHints[item.id]?.facilityId == null ? 'No facility' : _facilityName(assignmentHints[item.id]!.facilityId!)}',
                            style: const TextStyle(
                              color: DustColors.forest,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 7),
                          FilledButton.tonalIcon(
                            onPressed: onTaskAction == null
                                ? null
                                : () => onTaskAction!(item),
                            icon: const Icon(Icons.route_outlined, size: 18),
                            label: const Text('Review assignment'),
                          ),
                        ],
                        if (role == 'official' &&
                            item.status == 'under_review' &&
                            item.modelVersion != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            'Image suggests ${item.category} • ${item.sizeBand}',
                            style: const TextStyle(color: DustColors.green),
                          ),
                          if (assignmentHints[item.id] != null)
                            Text(
                              'Draft crew match: ${crews.where((c) => c.id == assignmentHints[item.id]?.crewId).map((c) => c.name).firstOrNull ?? 'No eligible crew lead'}',
                              style: const TextStyle(color: DustColors.forest),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ];

  Widget _empty(String message) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: Text(
      message,
      style: const TextStyle(color: DustColors.muted),
    ),
  );
}

class DustAnalytics extends StatelessWidget {
  const DustAnalytics({
    super.key,
    required this.totals,
    required this.onRefresh,
    required this.onCopyLedger,
  });

  final Map<String, double> totals;
  final Future<void> Function() onRefresh;
  final VoidCallback onCopyLedger;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= 820;
      final categories = [
        DustChartPoint(
          'Clean C&D',
          totals['cleanCdKg'] ?? 0,
          DustColors.forest,
        ),
        DustChartPoint('E-waste', totals['ewasteKg'] ?? 0, DustColors.green),
        DustChartPoint('Residual', totals['residualKg'] ?? 0, DustColors.leaf),
      ];
      final statuses =
          totals.entries
              .where(
                (entry) =>
                    entry.key.startsWith('status:') &&
                    entry.key.endsWith(':cases'),
              )
              .map(
                (entry) => DustChartPoint(
                  _readable(entry.key.substring(7, entry.key.length - 6)),
                  entry.value,
                  DustColors.green,
                ),
              )
              .toList()
            ..sort((a, b) => b.value.compareTo(a.value));
      final priorities = [
        DustChartPoint(
          'Critical · 75–100',
          totals['priority:critical:cases'] ?? 0,
          const Color(0xFFB44936),
        ),
        DustChartPoint(
          'High · 50–74',
          totals['priority:high:cases'] ?? 0,
          DustColors.warning,
        ),
        DustChartPoint(
          'Moderate · 25–49',
          totals['priority:moderate:cases'] ?? 0,
          DustColors.green,
        ),
        DustChartPoint(
          'Routine · 0–24',
          totals['priority:routine:cases'] ?? 0,
          DustColors.leaf,
        ),
      ];
      final areas =
          totals.entries
              .where(
                (entry) =>
                    entry.key.startsWith('area:') &&
                    entry.key.endsWith(':reports'),
              )
              .map(
                (entry) => DustChartPoint(
                  entry.key.substring(5, entry.key.length - 8),
                  entry.value,
                  DustColors.leaf,
                ),
              )
              .toList()
            ..sort((a, b) => b.value.compareTo(a.value));
      final destinations =
          totals.entries
              .where((entry) => entry.key.startsWith('destination:'))
              .map(
                (entry) => DustChartPoint(
                  entry.key.substring(12, entry.key.length - 11),
                  entry.value,
                  DustColors.forest,
                ),
              )
              .toList()
            ..sort((a, b) => b.value.compareTo(a.value));
      final today = DateTime.now().toUtc();
      final days = [
        for (var offset = 6; offset >= 0; offset--)
          DateTime.utc(today.year, today.month, today.day - offset),
      ];
      final labels = [
        for (final day in days)
          ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][day.weekday - 1],
      ];
      final reports = [
        for (final day in days)
          totals['day:${day.toIso8601String().substring(0, 10)}:reports'] ?? 0,
      ];
      final closures = [
        for (final day in days)
          totals['day:${day.toIso8601String().substring(0, 10)}:closures'] ?? 0,
      ];

      final material = _chartCard(
        context,
        'Verified material mix',
        'Only received weight on officially closed cases',
        DustDonutChart(points: categories, unit: 'verified kg'),
      );
      final pipeline = _chartCard(
        context,
        'Case pipeline',
        'Current status of every report',
        DustBarChart(points: statuses, unit: 'cases'),
      );
      final priority = _chartCard(
        context,
        'Priority distribution',
        'Open and closed reports grouped by recorded priority score',
        DustBarChart(points: priorities, unit: 'cases'),
      );
      final hotspots = _chartCard(
        context,
        'Areas for investigation',
        'Report volume by service area',
        DustBarChart(points: areas.take(6).toList(), unit: 'reports'),
      );
      final recovery = _chartCard(
        context,
        'Recovery destinations',
        'Verified weight received at each destination',
        DustBarChart(points: destinations, unit: 'kg'),
      );

      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: wide ? 30 : 16,
            vertical: 18,
          ),
          children: [
            _sectionTitle(
              context,
              'Material analytics',
              'Evidence before impact',
            ),
            const SizedBox(height: 10),
            const Text(
              'Follow the work from report to verified receipt. Figures below are case records, not measured air-quality changes.',
              style: TextStyle(color: DustColors.muted, height: 1.45),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                onPressed: onCopyLedger,
                icon: const Icon(Icons.copy_all_outlined),
                label: const Text('Copy case ledger CSV'),
              ),
            ),
            const SizedBox(height: 22),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _analyticsMetric('Reports', totals['reports'] ?? 0),
                _analyticsMetric('Open cases', totals['open'] ?? 0),
                _analyticsMetric('Overdue', totals['overdue'] ?? 0),
                _analyticsMetric('Closed', totals['closed'] ?? 0),
                _analyticsMetric(
                  'Awaiting check',
                  totals['awaitingVerification'] ?? 0,
                ),
                _analyticsMetric('Crew measured kg', totals['measuredKg'] ?? 0),
                _analyticsMetric('Verified kg', totals['verifiedKg'] ?? 0),
                _analyticsMetric(
                  'Avg review hours',
                  totals['avgReviewHours'] ?? 0,
                ),
                _analyticsMetric(
                  'Avg containment hours',
                  totals['avgContainmentHours'] ?? 0,
                ),
              ],
            ),
            const SizedBox(height: 18),
            _chartCard(
              context,
              'Seven-day activity',
              'New reports and recorded closures, by day (UTC)',
              DustTrendChart(
                labels: labels,
                reports: reports,
                closures: closures,
              ),
            ),
            const SizedBox(height: 14),
            priority,
            const SizedBox(height: 14),
            const SizedBox(height: 16),
            if (wide) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: material),
                  const SizedBox(width: 16),
                  Expanded(child: pipeline),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: hotspots),
                  const SizedBox(width: 16),
                  Expanded(child: recovery),
                ],
              ),
            ] else ...[
              material,
              const SizedBox(height: 16),
              pipeline,
              const SizedBox(height: 16),
              hotspots,
              const SizedBox(height: 16),
              recovery,
            ],
            const SizedBox(height: 80),
          ],
        ),
      );
    },
  );

  Widget _analyticsMetric(String label, double value) => Container(
    width: 164,
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: DustColors.white,
      border: Border.all(color: DustColors.border),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value.toStringAsFixed(value % 1 == 0 ? 0 : 1),
          style: const TextStyle(
            color: DustColors.forest,
            fontSize: 24,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            color: DustColors.muted,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );

  Widget _chartCard(
    BuildContext context,
    String title,
    String subtitle,
    Widget child,
  ) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: DustColors.white,
      border: Border.all(color: DustColors.border),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(color: DustColors.muted, fontSize: 13),
        ),
        const SizedBox(height: 22),
        child,
      ],
    ),
  );
}

class DustResources extends StatelessWidget {
  const DustResources({
    super.key,
    required this.crews,
    required this.facilities,
    required this.onEditCrew,
    required this.onEditFacility,
    required this.onRefresh,
  });

  final List<Crew> crews;
  final List<Facility> facilities;
  final void Function(Crew?) onEditCrew;
  final void Function(Facility?) onEditFacility;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final wide = constraints.maxWidth >= 820;
      final width = wide
          ? (constraints.maxWidth - 76) / 2
          : constraints.maxWidth - 32;
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: wide ? 30 : 16,
            vertical: 18,
          ),
          children: [
            _sectionTitle(
              context,
              'Workers & resources',
              'People and destinations',
            ),
            const SizedBox(height: 10),
            const Text(
              'Configure the teams and facilities available to the assignment proposal. All entries shown here are fictional demo data.',
              style: TextStyle(color: DustColors.muted, height: 1.45),
            ),
            const SizedBox(height: 24),
            _resourceHeader(
              context,
              'Crew groups',
              '${crews.length} available records',
              Icons.groups_outlined,
              'Add crew',
              () => onEditCrew(null),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                for (final crew in crews)
                  SizedBox(
                    width: width,
                    child: _resourceCard(
                      context,
                      crew.name,
                      '${crew.area} · ${crew.capacityKg.toStringAsFixed(0)} kg vehicle capacity',
                      'Skills: ${crew.skills.replaceAll(',', ', ')}\nTools: ${crew.tools.replaceAll(',', ', ')}',
                      Icons.local_shipping_outlined,
                      crew.available,
                      () => onEditCrew(crew),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 28),
            _resourceHeader(
              context,
              'Recovery facilities',
              '${facilities.length} demo destinations',
              Icons.recycling_outlined,
              'Add facility',
              () => onEditFacility(null),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                for (final facility in facilities)
                  SizedBox(
                    width: width,
                    child: _resourceCard(
                      context,
                      facility.name,
                      facility.area,
                      'Accepts: ${facility.acceptedStreams.replaceAll(',', ', ')}',
                      Icons.warehouse_outlined,
                      facility.available,
                      () => onEditFacility(facility),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 80),
          ],
        ),
      );
    },
  );

  Widget _resourceHeader(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    String button,
    VoidCallback onAdd,
  ) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: 12,
    runSpacing: 10,
    children: [
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: DustColors.forest),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              Text(subtitle, style: const TextStyle(color: DustColors.muted)),
            ],
          ),
        ],
      ),
      FilledButton.icon(
        onPressed: onAdd,
        icon: const Icon(Icons.add),
        label: Text(button),
      ),
    ],
  );

  Widget _resourceCard(
    BuildContext context,
    String title,
    String subtitle,
    String detail,
    IconData icon,
    bool available,
    VoidCallback onEdit,
  ) => Container(
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: DustColors.white,
      border: Border.all(color: DustColors.border),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: DustColors.pale,
              foregroundColor: DustColors.forest,
              child: Icon(icon),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: available ? DustColors.pale : DustColors.canvas,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                available ? 'AVAILABLE' : 'PAUSED',
                style: const TextStyle(
                  color: DustColors.forest,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            IconButton(
              tooltip: 'Edit $title',
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: const TextStyle(color: DustColors.muted, fontSize: 13),
        ),
        const SizedBox(height: 12),
        Text(
          detail,
          style: const TextStyle(color: DustColors.ink, height: 1.5),
        ),
      ],
    ),
  );
}

Widget _sectionTitle(BuildContext context, String title, String eyebrow) =>
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow.toUpperCase(),
          style: const TextStyle(
            color: DustColors.green,
            fontWeight: FontWeight.w800,
            fontSize: 11,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
      ],
    );

String _readable(String value) => value
    .split('_')
    .map(
      (part) =>
          part.isEmpty ? '' : '${part[0].toUpperCase()}${part.substring(1)}',
    )
    .join(' ');
