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

abstract class Assignment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Assignment._({
    this.id,
    required this.incidentId,
    required this.crewId,
    required this.facilityId,
    required this.status,
    required this.routeNote,
    required this.createdAt,
  });

  factory Assignment({
    int? id,
    required int incidentId,
    required int crewId,
    required int facilityId,
    required String status,
    required String routeNote,
    required DateTime createdAt,
  }) = _AssignmentImpl;

  factory Assignment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Assignment(
      id: jsonSerialization['id'] as int?,
      incidentId: jsonSerialization['incidentId'] as int,
      crewId: jsonSerialization['crewId'] as int,
      facilityId: jsonSerialization['facilityId'] as int,
      status: jsonSerialization['status'] as String,
      routeNote: jsonSerialization['routeNote'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int incidentId;

  int crewId;

  int facilityId;

  String status;

  String routeNote;

  DateTime createdAt;

  /// Returns a shallow copy of this [Assignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Assignment copyWith({
    int? id,
    int? incidentId,
    int? crewId,
    int? facilityId,
    String? status,
    String? routeNote,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Assignment',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'crewId': crewId,
      'facilityId': facilityId,
      'status': status,
      'routeNote': routeNote,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Assignment',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'crewId': crewId,
      'facilityId': facilityId,
      'status': status,
      'routeNote': routeNote,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignmentImpl extends Assignment {
  _AssignmentImpl({
    int? id,
    required int incidentId,
    required int crewId,
    required int facilityId,
    required String status,
    required String routeNote,
    required DateTime createdAt,
  }) : super._(
         id: id,
         incidentId: incidentId,
         crewId: crewId,
         facilityId: facilityId,
         status: status,
         routeNote: routeNote,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Assignment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Assignment copyWith({
    Object? id = _Undefined,
    int? incidentId,
    int? crewId,
    int? facilityId,
    String? status,
    String? routeNote,
    DateTime? createdAt,
  }) {
    return Assignment(
      id: id is int? ? id : this.id,
      incidentId: incidentId ?? this.incidentId,
      crewId: crewId ?? this.crewId,
      facilityId: facilityId ?? this.facilityId,
      status: status ?? this.status,
      routeNote: routeNote ?? this.routeNote,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
