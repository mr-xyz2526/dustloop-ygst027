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

abstract class Asset
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Asset._({
    this.id,
    required this.crewId,
    required this.kind,
    required this.label,
  });

  factory Asset({
    int? id,
    required int crewId,
    required String kind,
    required String label,
  }) = _AssetImpl;

  factory Asset.fromJson(Map<String, dynamic> jsonSerialization) {
    return Asset(
      id: jsonSerialization['id'] as int?,
      crewId: jsonSerialization['crewId'] as int,
      kind: jsonSerialization['kind'] as String,
      label: jsonSerialization['label'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int crewId;

  String kind;

  String label;

  /// Returns a shallow copy of this [Asset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Asset copyWith({
    int? id,
    int? crewId,
    String? kind,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Asset',
      if (id != null) 'id': id,
      'crewId': crewId,
      'kind': kind,
      'label': label,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Asset',
      if (id != null) 'id': id,
      'crewId': crewId,
      'kind': kind,
      'label': label,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssetImpl extends Asset {
  _AssetImpl({
    int? id,
    required int crewId,
    required String kind,
    required String label,
  }) : super._(
         id: id,
         crewId: crewId,
         kind: kind,
         label: label,
       );

  /// Returns a shallow copy of this [Asset]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Asset copyWith({
    Object? id = _Undefined,
    int? crewId,
    String? kind,
    String? label,
  }) {
    return Asset(
      id: id is int? ? id : this.id,
      crewId: crewId ?? this.crewId,
      kind: kind ?? this.kind,
      label: label ?? this.label,
    );
  }
}
