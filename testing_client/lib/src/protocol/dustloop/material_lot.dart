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

abstract class MaterialLot
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MaterialLot._({
    this.id,
    required this.incidentId,
    required this.category,
    required this.items,
    required this.measuredKg,
    required this.dustControl,
    this.afterPhotoPath,
    required this.recordedAt,
  });

  factory MaterialLot({
    int? id,
    required int incidentId,
    required String category,
    required String items,
    required double measuredKg,
    required String dustControl,
    String? afterPhotoPath,
    required DateTime recordedAt,
  }) = _MaterialLotImpl;

  factory MaterialLot.fromJson(Map<String, dynamic> jsonSerialization) {
    return MaterialLot(
      id: jsonSerialization['id'] as int?,
      incidentId: jsonSerialization['incidentId'] as int,
      category: jsonSerialization['category'] as String,
      items: jsonSerialization['items'] as String,
      measuredKg: (jsonSerialization['measuredKg'] as num).toDouble(),
      dustControl: jsonSerialization['dustControl'] as String,
      afterPhotoPath: jsonSerialization['afterPhotoPath'] as String?,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int incidentId;

  String category;

  String items;

  double measuredKg;

  String dustControl;

  String? afterPhotoPath;

  DateTime recordedAt;

  /// Returns a shallow copy of this [MaterialLot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MaterialLot copyWith({
    int? id,
    int? incidentId,
    String? category,
    String? items,
    double? measuredKg,
    String? dustControl,
    String? afterPhotoPath,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MaterialLot',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'category': category,
      'items': items,
      'measuredKg': measuredKg,
      'dustControl': dustControl,
      if (afterPhotoPath != null) 'afterPhotoPath': afterPhotoPath,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MaterialLot',
      if (id != null) 'id': id,
      'incidentId': incidentId,
      'category': category,
      'items': items,
      'measuredKg': measuredKg,
      'dustControl': dustControl,
      if (afterPhotoPath != null) 'afterPhotoPath': afterPhotoPath,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MaterialLotImpl extends MaterialLot {
  _MaterialLotImpl({
    int? id,
    required int incidentId,
    required String category,
    required String items,
    required double measuredKg,
    required String dustControl,
    String? afterPhotoPath,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         incidentId: incidentId,
         category: category,
         items: items,
         measuredKg: measuredKg,
         dustControl: dustControl,
         afterPhotoPath: afterPhotoPath,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [MaterialLot]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MaterialLot copyWith({
    Object? id = _Undefined,
    int? incidentId,
    String? category,
    String? items,
    double? measuredKg,
    String? dustControl,
    Object? afterPhotoPath = _Undefined,
    DateTime? recordedAt,
  }) {
    return MaterialLot(
      id: id is int? ? id : this.id,
      incidentId: incidentId ?? this.incidentId,
      category: category ?? this.category,
      items: items ?? this.items,
      measuredKg: measuredKg ?? this.measuredKg,
      dustControl: dustControl ?? this.dustControl,
      afterPhotoPath: afterPhotoPath is String?
          ? afterPhotoPath
          : this.afterPhotoPath,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}
