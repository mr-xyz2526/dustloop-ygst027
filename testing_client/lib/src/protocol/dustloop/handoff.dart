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

abstract class Handoff
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Handoff._({
    this.id,
    required this.incidentId,
    required this.facilityId,
    required this.category,
    required this.receivedKg,
    required this.receiptReference,
    this.receiptPhotoPath,
    required this.receivedAt,
  });

  factory Handoff({
    int? id,
    required int incidentId,
    required int facilityId,
    required String category,
    required double receivedKg,
    required String receiptReference,
    String? receiptPhotoPath,
    required DateTime receivedAt,
  }) = _HandoffImpl;

  factory Handoff.fromJson(Map<String, dynamic> jsonSerialization) {
    return Handoff(
      id: jsonSerialization['id'] as int?,
      incidentId: jsonSerialization['incidentId'] as int,
      facilityId: jsonSerialization['facilityId'] as int,
      category: jsonSerialization['category'] as String,
      receivedKg: (jsonSerialization['receivedKg'] as num).toDouble(),
      receiptReference: jsonSerialization['receiptReference'] as String,
      receiptPhotoPath: jsonSerialization['receiptPhotoPath'] as String?,
      receivedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int incidentId;

  int facilityId;

  String category;

  double receivedKg;

  String receiptReference;

  String? receiptPhotoPath;

  DateTime receivedAt;

  /// Returns a shallow copy of this [Handoff]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Handoff copyWith({
    int? id,
    int? incidentId,
    int? facilityId,
    String? category,
    double? receivedKg,
    String? receiptReference,
    String? receiptPhotoPath,
    DateTime? receivedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Handoff',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'facilityId': facilityId,
      'category': category,
      'receivedKg': receivedKg,
      'receiptReference': receiptReference,
      if (receiptPhotoPath != null) 'receiptPhotoPath': receiptPhotoPath,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Handoff',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'facilityId': facilityId,
      'category': category,
      'receivedKg': receivedKg,
      'receiptReference': receiptReference,
      if (receiptPhotoPath != null) 'receiptPhotoPath': receiptPhotoPath,
      'receivedAt': receivedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HandoffImpl extends Handoff {
  _HandoffImpl({
    int? id,
    required int incidentId,
    required int facilityId,
    required String category,
    required double receivedKg,
    required String receiptReference,
    String? receiptPhotoPath,
    required DateTime receivedAt,
  }) : super._(
         id: id,
         incidentId: incidentId,
         facilityId: facilityId,
         category: category,
         receivedKg: receivedKg,
         receiptReference: receiptReference,
         receiptPhotoPath: receiptPhotoPath,
         receivedAt: receivedAt,
       );

  /// Returns a shallow copy of this [Handoff]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Handoff copyWith({
    Object? id = _Undefined,
    int? incidentId,
    int? facilityId,
    String? category,
    double? receivedKg,
    String? receiptReference,
    Object? receiptPhotoPath = _Undefined,
    DateTime? receivedAt,
  }) {
    return Handoff(
      id: id is int? ? id : this.id,
      incidentId: incidentId ?? this.incidentId,
      facilityId: facilityId ?? this.facilityId,
      category: category ?? this.category,
      receivedKg: receivedKg ?? this.receivedKg,
      receiptReference: receiptReference ?? this.receiptReference,
      receiptPhotoPath: receiptPhotoPath is String?
          ? receiptPhotoPath
          : this.receiptPhotoPath,
      receivedAt: receivedAt ?? this.receivedAt,
    );
  }
}
