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

abstract class DustNotification
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DustNotification._({
    this.id,
    required this.userId,
    required this.incidentId,
    required this.message,
    required this.createdAt,
    required this.isRead,
  });

  factory DustNotification({
    int? id,
    required String userId,
    required int incidentId,
    required String message,
    required DateTime createdAt,
    required bool isRead,
  }) = _DustNotificationImpl;

  factory DustNotification.fromJson(Map<String, dynamic> jsonSerialization) {
    return DustNotification(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as String,
      incidentId: jsonSerialization['incidentId'] as int,
      message: jsonSerialization['message'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      isRead: _isc.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userId;

  int incidentId;

  String message;

  DateTime createdAt;

  bool isRead;

  /// Returns a shallow copy of this [DustNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DustNotification copyWith({
    int? id,
    String? userId,
    int? incidentId,
    String? message,
    DateTime? createdAt,
    bool? isRead,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DustNotification',
      if (id != null) 'id': id,
      'userId': userId,
      'incidentId': incidentId,
      'message': message,
      'createdAt': createdAt.toJson(),
      'isRead': isRead,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DustNotification',
      if (id != null) 'id': id,
      'userId': userId,
      'incidentId': incidentId,
      'message': message,
      'createdAt': createdAt.toJson(),
      'isRead': isRead,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DustNotificationImpl extends DustNotification {
  _DustNotificationImpl({
    int? id,
    required String userId,
    required int incidentId,
    required String message,
    required DateTime createdAt,
    required bool isRead,
  }) : super._(
         id: id,
         userId: userId,
         incidentId: incidentId,
         message: message,
         createdAt: createdAt,
         isRead: isRead,
       );

  /// Returns a shallow copy of this [DustNotification]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DustNotification copyWith({
    Object? id = _Undefined,
    String? userId,
    int? incidentId,
    String? message,
    DateTime? createdAt,
    bool? isRead,
  }) {
    return DustNotification(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      incidentId: incidentId ?? this.incidentId,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
    );
  }
}
