/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'package:testing_server/src/generated/dustloop/camera_candidate.dart'
    as _ibovaqos;
import 'package:testing_server/src/generated/dustloop/case_event.dart'
    as _icmejxkk;
import 'package:testing_server/src/generated/dustloop/crew.dart' as _inqyt1me;
import 'package:testing_server/src/generated/dustloop/dust_notification.dart'
    as _ipb4fcog;
import 'package:testing_server/src/generated/dustloop/facility.dart'
    as _io39hi24;
import 'package:testing_server/src/generated/dustloop/incident.dart'
    as _i1at0r03;
import 'package:testing_server/src/generated/dustloop/material_lot.dart'
    as _i75zuokc;
import 'dustloop/asset.dart' as _in5xo426;
import 'dustloop/assignment.dart' as _icgiq2dd;
import 'dustloop/assignment_suggestion.dart' as _i3xio4ge;
import 'dustloop/camera_candidate.dart' as _ie504ont;
import 'dustloop/case_event.dart' as _ic808co7;
import 'dustloop/crew.dart' as _ierwer1w;
import 'dustloop/dust_notification.dart' as _iqdrynnr;
import 'dustloop/facility.dart' as _ivdc67iq;
import 'dustloop/handoff.dart' as _im59wm7b;
import 'dustloop/incident.dart' as _i2wq0xue;
import 'dustloop/material_lot.dart' as _idv1zy2t;
import 'dustloop/role_profile.dart' as _i3afri8j;
import 'greetings/greeting.dart' as _izw8z7ou;
export 'dustloop/asset.dart';
export 'dustloop/assignment.dart';
export 'dustloop/assignment_suggestion.dart';
export 'dustloop/camera_candidate.dart';
export 'dustloop/case_event.dart';
export 'dustloop/crew.dart';
export 'dustloop/dust_notification.dart';
export 'dustloop/facility.dart';
export 'dustloop/handoff.dart';
export 'dustloop/incident.dart';
export 'dustloop/material_lot.dart';
export 'dustloop/role_profile.dart';
export 'greetings/greeting.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_in5xo426.Asset>,
          _is.getType<_icgiq2dd.Assignment>,
          _is.getType<_i3xio4ge.AssignmentSuggestion>,
          _is.getType<_ie504ont.CameraCandidate>,
          _is.getType<_ic808co7.CaseEvent>,
          _is.getType<_ierwer1w.Crew>,
          _is.getType<_iqdrynnr.DustNotification>,
          _is.getType<_ivdc67iq.Facility>,
          _is.getType<_im59wm7b.Handoff>,
          _is.getType<_i2wq0xue.Incident>,
          _is.getType<_idv1zy2t.MaterialLot>,
          _is.getType<_i3afri8j.RoleProfile>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_in5xo426.Asset?>,
          _is.getType<_icgiq2dd.Assignment?>,
          _is.getType<_i3xio4ge.AssignmentSuggestion?>,
          _is.getType<_ie504ont.CameraCandidate?>,
          _is.getType<_ic808co7.CaseEvent?>,
          _is.getType<_ierwer1w.Crew?>,
          _is.getType<_iqdrynnr.DustNotification?>,
          _is.getType<_ivdc67iq.Facility?>,
          _is.getType<_im59wm7b.Handoff?>,
          _is.getType<_i2wq0xue.Incident?>,
          _is.getType<_idv1zy2t.MaterialLot?>,
          _is.getType<_i3afri8j.RoleProfile?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<List<_i1at0r03.Incident>>,
          _is.getType<List<_icmejxkk.CaseEvent>>,
          _is.getType<List<_ipb4fcog.DustNotification>>,
          _is.getType<List<_i75zuokc.MaterialLot>>,
          _is.getType<List<_inqyt1me.Crew>>,
          _is.getType<List<_io39hi24.Facility>>,
          _is.getType<List<_ibovaqos.CameraCandidate>>,
          _is.getType<Map<String, double>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Asset',
          'Assignment',
          'AssignmentSuggestion',
          'CameraCandidate',
          'CaseEvent',
          'Crew',
          'DustNotification',
          'Facility',
          'Handoff',
          'Incident',
          'MaterialLot',
          'RoleProfile',
          'Greeting',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'asset',
      dartName: 'Asset',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'crewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'label',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'assignment',
      dartName: 'Assignment',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'crewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'facilityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'routeNote',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'camera_candidate',
      dartName: 'CameraCandidate',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'sourceName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'area',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'observedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'simulated',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'case_event',
      dartName: 'CaseEvent',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'actorId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'fromStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'toStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'reason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'crew',
      dartName: 'Crew',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'area',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'skills',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tools',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'capacityKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'available',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'leadAuthId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'dust_notification',
      dartName: 'DustNotification',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'message',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isRead',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'facility',
      dartName: 'Facility',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'area',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'acceptedStreams',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'available',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'demo',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'handoff',
      dartName: 'Handoff',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'facilityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'receivedKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'receiptReference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'receiptPhotoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'receivedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'incident',
      dartName: 'Incident',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ownerId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'area',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'photoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sizeBand',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'confidence',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'modelVersion',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'flags',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'priority',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'priorityReason',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'duplicateOfId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'crewId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'facilityId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'material_lot',
      dartName: 'MaterialLot',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'incidentId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'items',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'measuredKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'dustControl',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'afterPhotoPath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'role_profile',
      dartName: 'RoleProfile',
      schema: 'public',
      module: 'testing',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'role_profile_auth_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _in5xo426.Asset) {
      return _in5xo426.Asset.fromJson(data) as T;
    }
    if (t == _icgiq2dd.Assignment) {
      return _icgiq2dd.Assignment.fromJson(data) as T;
    }
    if (t == _i3xio4ge.AssignmentSuggestion) {
      return _i3xio4ge.AssignmentSuggestion.fromJson(data) as T;
    }
    if (t == _ie504ont.CameraCandidate) {
      return _ie504ont.CameraCandidate.fromJson(data) as T;
    }
    if (t == _ic808co7.CaseEvent) {
      return _ic808co7.CaseEvent.fromJson(data) as T;
    }
    if (t == _ierwer1w.Crew) {
      return _ierwer1w.Crew.fromJson(data) as T;
    }
    if (t == _iqdrynnr.DustNotification) {
      return _iqdrynnr.DustNotification.fromJson(data) as T;
    }
    if (t == _ivdc67iq.Facility) {
      return _ivdc67iq.Facility.fromJson(data) as T;
    }
    if (t == _im59wm7b.Handoff) {
      return _im59wm7b.Handoff.fromJson(data) as T;
    }
    if (t == _i2wq0xue.Incident) {
      return _i2wq0xue.Incident.fromJson(data) as T;
    }
    if (t == _idv1zy2t.MaterialLot) {
      return _idv1zy2t.MaterialLot.fromJson(data) as T;
    }
    if (t == _i3afri8j.RoleProfile) {
      return _i3afri8j.RoleProfile.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _is.getType<_in5xo426.Asset?>()) {
      return (data != null ? _in5xo426.Asset.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icgiq2dd.Assignment?>()) {
      return (data != null ? _icgiq2dd.Assignment.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3xio4ge.AssignmentSuggestion?>()) {
      return (data != null
              ? _i3xio4ge.AssignmentSuggestion.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ie504ont.CameraCandidate?>()) {
      return (data != null ? _ie504ont.CameraCandidate.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic808co7.CaseEvent?>()) {
      return (data != null ? _ic808co7.CaseEvent.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ierwer1w.Crew?>()) {
      return (data != null ? _ierwer1w.Crew.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqdrynnr.DustNotification?>()) {
      return (data != null ? _iqdrynnr.DustNotification.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivdc67iq.Facility?>()) {
      return (data != null ? _ivdc67iq.Facility.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_im59wm7b.Handoff?>()) {
      return (data != null ? _im59wm7b.Handoff.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2wq0xue.Incident?>()) {
      return (data != null ? _i2wq0xue.Incident.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idv1zy2t.MaterialLot?>()) {
      return (data != null ? _idv1zy2t.MaterialLot.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3afri8j.RoleProfile?>()) {
      return (data != null ? _i3afri8j.RoleProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_i1at0r03.Incident>) {
      return (data as List)
              .map((e) => deserialize<_i1at0r03.Incident>(e))
              .toList()
          as T;
    }
    if (t == List<_icmejxkk.CaseEvent>) {
      return (data as List)
              .map((e) => deserialize<_icmejxkk.CaseEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ipb4fcog.DustNotification>) {
      return (data as List)
              .map((e) => deserialize<_ipb4fcog.DustNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_i75zuokc.MaterialLot>) {
      return (data as List)
              .map((e) => deserialize<_i75zuokc.MaterialLot>(e))
              .toList()
          as T;
    }
    if (t == List<_inqyt1me.Crew>) {
      return (data as List).map((e) => deserialize<_inqyt1me.Crew>(e)).toList()
          as T;
    }
    if (t == List<_io39hi24.Facility>) {
      return (data as List)
              .map((e) => deserialize<_io39hi24.Facility>(e))
              .toList()
          as T;
    }
    if (t == List<_ibovaqos.CameraCandidate>) {
      return (data as List)
              .map((e) => deserialize<_ibovaqos.CameraCandidate>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _in5xo426.Asset => 'Asset',
      _icgiq2dd.Assignment => 'Assignment',
      _i3xio4ge.AssignmentSuggestion => 'AssignmentSuggestion',
      _ie504ont.CameraCandidate => 'CameraCandidate',
      _ic808co7.CaseEvent => 'CaseEvent',
      _ierwer1w.Crew => 'Crew',
      _iqdrynnr.DustNotification => 'DustNotification',
      _ivdc67iq.Facility => 'Facility',
      _im59wm7b.Handoff => 'Handoff',
      _i2wq0xue.Incident => 'Incident',
      _idv1zy2t.MaterialLot => 'MaterialLot',
      _i3afri8j.RoleProfile => 'RoleProfile',
      _izw8z7ou.Greeting => 'Greeting',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('testing.', '');
    }

    switch (data) {
      case _in5xo426.Asset():
        return 'Asset';
      case _icgiq2dd.Assignment():
        return 'Assignment';
      case _i3xio4ge.AssignmentSuggestion():
        return 'AssignmentSuggestion';
      case _ie504ont.CameraCandidate():
        return 'CameraCandidate';
      case _ic808co7.CaseEvent():
        return 'CaseEvent';
      case _ierwer1w.Crew():
        return 'Crew';
      case _iqdrynnr.DustNotification():
        return 'DustNotification';
      case _ivdc67iq.Facility():
        return 'Facility';
      case _im59wm7b.Handoff():
        return 'Handoff';
      case _i2wq0xue.Incident():
        return 'Incident';
      case _idv1zy2t.MaterialLot():
        return 'MaterialLot';
      case _i3afri8j.RoleProfile():
        return 'RoleProfile';
      case _izw8z7ou.Greeting():
        return 'Greeting';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Asset') {
      return deserialize<_in5xo426.Asset>(data['data']);
    }
    if (dataClassName == 'Assignment') {
      return deserialize<_icgiq2dd.Assignment>(data['data']);
    }
    if (dataClassName == 'AssignmentSuggestion') {
      return deserialize<_i3xio4ge.AssignmentSuggestion>(data['data']);
    }
    if (dataClassName == 'CameraCandidate') {
      return deserialize<_ie504ont.CameraCandidate>(data['data']);
    }
    if (dataClassName == 'CaseEvent') {
      return deserialize<_ic808co7.CaseEvent>(data['data']);
    }
    if (dataClassName == 'Crew') {
      return deserialize<_ierwer1w.Crew>(data['data']);
    }
    if (dataClassName == 'DustNotification') {
      return deserialize<_iqdrynnr.DustNotification>(data['data']);
    }
    if (dataClassName == 'Facility') {
      return deserialize<_ivdc67iq.Facility>(data['data']);
    }
    if (dataClassName == 'Handoff') {
      return deserialize<_im59wm7b.Handoff>(data['data']);
    }
    if (dataClassName == 'Incident') {
      return deserialize<_i2wq0xue.Incident>(data['data']);
    }
    if (dataClassName == 'MaterialLot') {
      return deserialize<_idv1zy2t.MaterialLot>(data['data']);
    }
    if (dataClassName == 'RoleProfile') {
      return deserialize<_i3afri8j.RoleProfile>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('testing', this);
    _iacs.Protocol().registerHostProtocol('testing', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _in5xo426.Asset:
        return _in5xo426.Asset.t;
      case _icgiq2dd.Assignment:
        return _icgiq2dd.Assignment.t;
      case _ie504ont.CameraCandidate:
        return _ie504ont.CameraCandidate.t;
      case _ic808co7.CaseEvent:
        return _ic808co7.CaseEvent.t;
      case _ierwer1w.Crew:
        return _ierwer1w.Crew.t;
      case _iqdrynnr.DustNotification:
        return _iqdrynnr.DustNotification.t;
      case _ivdc67iq.Facility:
        return _ivdc67iq.Facility.t;
      case _im59wm7b.Handoff:
        return _im59wm7b.Handoff.t;
      case _i2wq0xue.Incident:
        return _i2wq0xue.Incident.t;
      case _idv1zy2t.MaterialLot:
        return _idv1zy2t.MaterialLot.t;
      case _i3afri8j.RoleProfile:
        return _i3afri8j.RoleProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'testing';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
