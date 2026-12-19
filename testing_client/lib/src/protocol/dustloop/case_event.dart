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

abstract class CaseEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CaseEvent._({
    this.id,
    required this.incidentId,
    required this.actorId,
    required this.fromStatus,
    required this.toStatus,
    required this.reason,
    required this.createdAt,
  });

  factory CaseEvent({
    int? id,
    required int incidentId,
    required String actorId,
    required String fromStatus,
    required String toStatus,
    required String reason,
    required DateTime createdAt,
  }) = _CaseEventImpl;

  factory CaseEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return CaseEvent(
      id: jsonSerialization['id'] as int?,
      incidentId: jsonSerialization['incidentId'] as int,
      actorId: jsonSerialization['actorId'] as String,
      fromStatus: jsonSerialization['fromStatus'] as String,
      toStatus: jsonSerialization['toStatus'] as String,
      reason: jsonSerialization['reason'] as String,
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

  String actorId;

  String fromStatus;

  String toStatus;

  String reason;

  DateTime createdAt;

  /// Returns a shallow copy of this [CaseEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CaseEvent copyWith({
    int? id,
    int? incidentId,
    String? actorId,
    String? fromStatus,
    String? toStatus,
    String? reason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CaseEvent',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'actorId': actorId,
      'fromStatus': fromStatus,
      'toStatus': toStatus,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CaseEvent',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'actorId': actorId,
      'fromStatus': fromStatus,
      'toStatus': toStatus,
      'reason': reason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CaseEventImpl extends CaseEvent {
  _CaseEventImpl({
    int? id,
    required int incidentId,
    required String actorId,
    required String fromStatus,
    required String toStatus,
    required String reason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         incidentId: incidentId,
         actorId: actorId,
         fromStatus: fromStatus,
         toStatus: toStatus,
         reason: reason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CaseEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CaseEvent copyWith({
    Object? id = _Undefined,
    int? incidentId,
    String? actorId,
    String? fromStatus,
    String? toStatus,
    String? reason,
    DateTime? createdAt,
  }) {
    return CaseEvent(
      id: id is int? ? id : this.id,
      incidentId: incidentId ?? this.incidentId,
      actorId: actorId ?? this.actorId,
      fromStatus: fromStatus ?? this.fromStatus,
      toStatus: toStatus ?? this.toStatus,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
