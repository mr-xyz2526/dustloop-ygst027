/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class CameraCandidate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CameraCandidate._({
    this.id,
    required this.sourceName,
    required this.area,
    required this.latitude,
    required this.longitude,
    required this.observedAt,
    required this.status,
    required this.simulated,
    this.incidentId,
  });

  factory CameraCandidate({
    int? id,
    required String sourceName,
    required String area,
    required double latitude,
    required double longitude,
    required DateTime observedAt,
    required String status,
    required bool simulated,
    int? incidentId,
  }) = _CameraCandidateImpl;

  factory CameraCandidate.fromJson(Map<String, dynamic> jsonSerialization) {
    return CameraCandidate(
      id: jsonSerialization['id'] as int?,
      sourceName: jsonSerialization['sourceName'] as String,
      area: jsonSerialization['area'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      observedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['observedAt'],
      ),
      status: jsonSerialization['status'] as String,
      simulated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['simulated'],
      ),
      incidentId: jsonSerialization['incidentId'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String sourceName;

  String area;

  double latitude;

  double longitude;

  DateTime observedAt;

  String status;

  bool simulated;

  int? incidentId;

  /// Returns a shallow copy of this [CameraCandidate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CameraCandidate copyWith({
    int? id,
    String? sourceName,
    String? area,
    double? latitude,
    double? longitude,
    DateTime? observedAt,
    String? status,
    bool? simulated,
    int? incidentId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CameraCandidate',
      if (id != null) 'id': id,
      'sourceName': sourceName,
      'area': area,
      'latitude': latitude,
      'longitude': longitude,
      'observedAt': observedAt.toJson(),
      'status': status,
      'simulated': simulated,
      if (incidentId != null) 'incidentId': incidentId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CameraCandidate',
      if (id != null) 'id': id,
      'sourceName': sourceName,
      'area': area,
      'latitude': latitude,
      'longitude': longitude,
      'observedAt': observedAt.toJson(),
      'status': status,
      'simulated': simulated,
      if (incidentId != null) 'incidentId': incidentId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CameraCandidateImpl extends CameraCandidate {
  _CameraCandidateImpl({
    int? id,
    required String sourceName,
    required String area,
    required double latitude,
    required double longitude,
    required DateTime observedAt,
    required String status,
    required bool simulated,
    int? incidentId,
  }) : super._(
         id: id,
         sourceName: sourceName,
         area: area,
         latitude: latitude,
         longitude: longitude,
         observedAt: observedAt,
         status: status,
         simulated: simulated,
         incidentId: incidentId,
       );

  /// Returns a shallow copy of this [CameraCandidate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CameraCandidate copyWith({
    Object? id = _Undefined,
    String? sourceName,
    String? area,
    double? latitude,
    double? longitude,
    DateTime? observedAt,
    String? status,
    bool? simulated,
    Object? incidentId = _Undefined,
  }) {
    return CameraCandidate(
      id: id is int? ? id : this.id,
      sourceName: sourceName ?? this.sourceName,
      area: area ?? this.area,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      observedAt: observedAt ?? this.observedAt,
      status: status ?? this.status,
      simulated: simulated ?? this.simulated,
      incidentId: incidentId is int? ? incidentId : this.incidentId,
    );
  }
}
