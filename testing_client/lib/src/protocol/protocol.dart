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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:testing_client/src/protocol/dustloop/camera_candidate.dart'
    as _iqpp3n1l;
import 'package:testing_client/src/protocol/dustloop/case_event.dart'
    as _i6v72dug;
import 'package:testing_client/src/protocol/dustloop/crew.dart' as _ikxw7n2e;
import 'package:testing_client/src/protocol/dustloop/dust_notification.dart'
    as _ivkd5qyl;
import 'package:testing_client/src/protocol/dustloop/facility.dart'
    as _imkclfo6;
import 'package:testing_client/src/protocol/dustloop/incident.dart'
    as _isn33rmc;
import 'package:testing_client/src/protocol/dustloop/material_lot.dart'
    as _i5ezbz3l;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_in5xo426.Asset>,
          _isc.getType<_icgiq2dd.Assignment>,
          _isc.getType<_i3xio4ge.AssignmentSuggestion>,
          _isc.getType<_ie504ont.CameraCandidate>,
          _isc.getType<_ic808co7.CaseEvent>,
          _isc.getType<_ierwer1w.Crew>,
          _isc.getType<_iqdrynnr.DustNotification>,
          _isc.getType<_ivdc67iq.Facility>,
          _isc.getType<_im59wm7b.Handoff>,
          _isc.getType<_i2wq0xue.Incident>,
          _isc.getType<_idv1zy2t.MaterialLot>,
          _isc.getType<_i3afri8j.RoleProfile>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_in5xo426.Asset?>,
          _isc.getType<_icgiq2dd.Assignment?>,
          _isc.getType<_i3xio4ge.AssignmentSuggestion?>,
          _isc.getType<_ie504ont.CameraCandidate?>,
          _isc.getType<_ic808co7.CaseEvent?>,
          _isc.getType<_ierwer1w.Crew?>,
          _isc.getType<_iqdrynnr.DustNotification?>,
          _isc.getType<_ivdc67iq.Facility?>,
          _isc.getType<_im59wm7b.Handoff?>,
          _isc.getType<_i2wq0xue.Incident?>,
          _isc.getType<_idv1zy2t.MaterialLot?>,
          _isc.getType<_i3afri8j.RoleProfile?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<List<_isn33rmc.Incident>>,
          _isc.getType<List<_i6v72dug.CaseEvent>>,
          _isc.getType<List<_ivkd5qyl.DustNotification>>,
          _isc.getType<List<_i5ezbz3l.MaterialLot>>,
          _isc.getType<List<_ikxw7n2e.Crew>>,
          _isc.getType<List<_imkclfo6.Facility>>,
          _isc.getType<List<_iqpp3n1l.CameraCandidate>>,
          _isc.getType<Map<String, double>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_in5xo426.Asset?>()) {
      return (data != null ? _in5xo426.Asset.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icgiq2dd.Assignment?>()) {
      return (data != null ? _icgiq2dd.Assignment.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3xio4ge.AssignmentSuggestion?>()) {
      return (data != null
              ? _i3xio4ge.AssignmentSuggestion.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie504ont.CameraCandidate?>()) {
      return (data != null ? _ie504ont.CameraCandidate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic808co7.CaseEvent?>()) {
      return (data != null ? _ic808co7.CaseEvent.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ierwer1w.Crew?>()) {
      return (data != null ? _ierwer1w.Crew.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqdrynnr.DustNotification?>()) {
      return (data != null ? _iqdrynnr.DustNotification.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivdc67iq.Facility?>()) {
      return (data != null ? _ivdc67iq.Facility.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_im59wm7b.Handoff?>()) {
      return (data != null ? _im59wm7b.Handoff.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2wq0xue.Incident?>()) {
      return (data != null ? _i2wq0xue.Incident.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idv1zy2t.MaterialLot?>()) {
      return (data != null ? _idv1zy2t.MaterialLot.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3afri8j.RoleProfile?>()) {
      return (data != null ? _i3afri8j.RoleProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == List<_isn33rmc.Incident>) {
      return (data as List)
              .map((e) => deserialize<_isn33rmc.Incident>(e))
              .toList()
          as T;
    }
    if (t == List<_i6v72dug.CaseEvent>) {
      return (data as List)
              .map((e) => deserialize<_i6v72dug.CaseEvent>(e))
              .toList()
          as T;
    }
    if (t == List<_ivkd5qyl.DustNotification>) {
      return (data as List)
              .map((e) => deserialize<_ivkd5qyl.DustNotification>(e))
              .toList()
          as T;
    }
    if (t == List<_i5ezbz3l.MaterialLot>) {
      return (data as List)
              .map((e) => deserialize<_i5ezbz3l.MaterialLot>(e))
              .toList()
          as T;
    }
    if (t == List<_ikxw7n2e.Crew>) {
      return (data as List).map((e) => deserialize<_ikxw7n2e.Crew>(e)).toList()
          as T;
    }
    if (t == List<_imkclfo6.Facility>) {
      return (data as List)
              .map((e) => deserialize<_imkclfo6.Facility>(e))
              .toList()
          as T;
    }
    if (t == List<_iqpp3n1l.CameraCandidate>) {
      return (data as List)
              .map((e) => deserialize<_iqpp3n1l.CameraCandidate>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('testing', this);
    _iacc.Protocol().registerHostProtocol('testing', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
