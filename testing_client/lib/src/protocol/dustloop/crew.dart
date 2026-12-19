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

abstract class Crew
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Crew._({
    this.id,
    required this.name,
    required this.area,
    required this.skills,
    required this.tools,
    required this.capacityKg,
    required this.available,
    this.leadAuthId,
  });

  factory Crew({
    int? id,
    required String name,
    required String area,
    required String skills,
    required String tools,
    required double capacityKg,
    required bool available,
    String? leadAuthId,
  }) = _CrewImpl;

  factory Crew.fromJson(Map<String, dynamic> jsonSerialization) {
    return Crew(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      area: jsonSerialization['area'] as String,
      skills: jsonSerialization['skills'] as String,
      tools: jsonSerialization['tools'] as String,
      capacityKg: (jsonSerialization['capacityKg'] as num).toDouble(),
      available: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['available'],
      ),
      leadAuthId: jsonSerialization['leadAuthId'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  String area;

  String skills;

  String tools;

  double capacityKg;

  bool available;

  String? leadAuthId;

  /// Returns a shallow copy of this [Crew]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Crew copyWith({
    int? id,
    String? name,
    String? area,
    String? skills,
    String? tools,
    double? capacityKg,
    bool? available,
    String? leadAuthId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Crew',
      if (id != null) 'id': id,
      'name': name,
      'area': area,
      'skills': skills,
      'tools': tools,
      'capacityKg': capacityKg,
      'available': available,
      if (leadAuthId != null) 'leadAuthId': leadAuthId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Crew',
      if (id != null) 'id': id,
      'name': name,
      'area': area,
      'skills': skills,
      'tools': tools,
      'capacityKg': capacityKg,
      'available': available,
      if (leadAuthId != null) 'leadAuthId': leadAuthId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CrewImpl extends Crew {
  _CrewImpl({
    int? id,
    required String name,
    required String area,
    required String skills,
    required String tools,
    required double capacityKg,
    required bool available,
    String? leadAuthId,
  }) : super._(
         id: id,
         name: name,
         area: area,
         skills: skills,
         tools: tools,
         capacityKg: capacityKg,
         available: available,
         leadAuthId: leadAuthId,
       );

  /// Returns a shallow copy of this [Crew]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Crew copyWith({
    Object? id = _Undefined,
    String? name,
    String? area,
    String? skills,
    String? tools,
    double? capacityKg,
    bool? available,
    Object? leadAuthId = _Undefined,
  }) {
    return Crew(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      area: area ?? this.area,
      skills: skills ?? this.skills,
      tools: tools ?? this.tools,
      capacityKg: capacityKg ?? this.capacityKg,
      available: available ?? this.available,
      leadAuthId: leadAuthId is String? ? leadAuthId : this.leadAuthId,
    );
  }
}
