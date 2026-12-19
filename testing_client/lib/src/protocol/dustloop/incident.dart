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

abstract class Incident
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Incident._({
    this.id,
    required this.ownerId,
    required this.source,
    required this.description,
    required this.area,
    required this.latitude,
    required this.longitude,
    this.photoPath,
    required this.status,
    required this.category,
    required this.sizeBand,
    this.confidence,
    this.modelVersion,
    required this.flags,
    required this.priority,
    required this.priorityReason,
    this.duplicateOfId,
    this.crewId,
    this.facilityId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Incident({
    int? id,
    required String ownerId,
    required String source,
    required String description,
    required String area,
    required double latitude,
    required double longitude,
    String? photoPath,
    required String status,
    required String category,
    required String sizeBand,
    double? confidence,
    String? modelVersion,
    required String flags,
    required int priority,
    required String priorityReason,
    int? duplicateOfId,
    int? crewId,
    int? facilityId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _IncidentImpl;

  factory Incident.fromJson(Map<String, dynamic> jsonSerialization) {
    return Incident(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      source: jsonSerialization['source'] as String,
      description: jsonSerialization['description'] as String,
      area: jsonSerialization['area'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      photoPath: jsonSerialization['photoPath'] as String?,
      status: jsonSerialization['status'] as String,
      category: jsonSerialization['category'] as String,
      sizeBand: jsonSerialization['sizeBand'] as String,
      confidence: (jsonSerialization['confidence'] as num?)?.toDouble(),
      modelVersion: jsonSerialization['modelVersion'] as String?,
      flags: jsonSerialization['flags'] as String,
      priority: jsonSerialization['priority'] as int,
      priorityReason: jsonSerialization['priorityReason'] as String,
      duplicateOfId: jsonSerialization['duplicateOfId'] as int?,
      crewId: jsonSerialization['crewId'] as int?,
      facilityId: jsonSerialization['facilityId'] as int?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String ownerId;

  String source;

  String description;

  String area;

  double latitude;

  double longitude;

  String? photoPath;

  String status;

  String category;

  String sizeBand;

  double? confidence;

  String? modelVersion;

  String flags;

  int priority;

  String priorityReason;

  int? duplicateOfId;

  int? crewId;

  int? facilityId;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Incident copyWith({
    int? id,
    String? ownerId,
    String? source,
    String? description,
    String? area,
    double? latitude,
    double? longitude,
    String? photoPath,
    String? status,
    String? category,
    String? sizeBand,
    double? confidence,
    String? modelVersion,
    String? flags,
    int? priority,
    String? priorityReason,
    int? duplicateOfId,
    int? crewId,
    int? facilityId,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'source': source,
      'description': description,
      'area': area,
      'latitude': latitude,
      'longitude': longitude,
      if (photoPath != null) 'photoPath': photoPath,
      'status': status,
      'category': category,
      'sizeBand': sizeBand,
      if (confidence != null) 'confidence': confidence,
      if (modelVersion != null) 'modelVersion': modelVersion,
      'flags': flags,
      'priority': priority,
      'priorityReason': priorityReason,
      if (duplicateOfId != null) 'duplicateOfId': duplicateOfId,
      if (crewId != null) 'crewId': crewId,
      if (facilityId != null) 'facilityId': facilityId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Incident',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'source': source,
      'description': description,
      'area': area,
      'latitude': latitude,
      'longitude': longitude,
      if (photoPath != null) 'photoPath': photoPath,
      'status': status,
      'category': category,
      'sizeBand': sizeBand,
      if (confidence != null) 'confidence': confidence,
      if (modelVersion != null) 'modelVersion': modelVersion,
      'flags': flags,
      'priority': priority,
      'priorityReason': priorityReason,
      if (duplicateOfId != null) 'duplicateOfId': duplicateOfId,
      if (crewId != null) 'crewId': crewId,
      if (facilityId != null) 'facilityId': facilityId,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IncidentImpl extends Incident {
  _IncidentImpl({
    int? id,
    required String ownerId,
    required String source,
    required String description,
    required String area,
    required double latitude,
    required double longitude,
    String? photoPath,
    required String status,
    required String category,
    required String sizeBand,
    double? confidence,
    String? modelVersion,
    required String flags,
    required int priority,
    required String priorityReason,
    int? duplicateOfId,
    int? crewId,
    int? facilityId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         source: source,
         description: description,
         area: area,
         latitude: latitude,
         longitude: longitude,
         photoPath: photoPath,
         status: status,
         category: category,
         sizeBand: sizeBand,
         confidence: confidence,
         modelVersion: modelVersion,
         flags: flags,
         priority: priority,
         priorityReason: priorityReason,
         duplicateOfId: duplicateOfId,
         crewId: crewId,
         facilityId: facilityId,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Incident]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Incident copyWith({
    Object? id = _Undefined,
    String? ownerId,
    String? source,
    String? description,
    String? area,
    double? latitude,
    double? longitude,
    Object? photoPath = _Undefined,
    String? status,
    String? category,
    String? sizeBand,
    Object? confidence = _Undefined,
    Object? modelVersion = _Undefined,
    String? flags,
    int? priority,
    String? priorityReason,
    Object? duplicateOfId = _Undefined,
    Object? crewId = _Undefined,
    Object? facilityId = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Incident(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      source: source ?? this.source,
      description: description ?? this.description,
      area: area ?? this.area,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      photoPath: photoPath is String? ? photoPath : this.photoPath,
      status: status ?? this.status,
      category: category ?? this.category,
      sizeBand: sizeBand ?? this.sizeBand,
      confidence: confidence is double? ? confidence : this.confidence,
      modelVersion: modelVersion is String? ? modelVersion : this.modelVersion,
      flags: flags ?? this.flags,
      priority: priority ?? this.priority,
      priorityReason: priorityReason ?? this.priorityReason,
      duplicateOfId: duplicateOfId is int? ? duplicateOfId : this.duplicateOfId,
      crewId: crewId is int? ? crewId : this.crewId,
      facilityId: facilityId is int? ? facilityId : this.facilityId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
