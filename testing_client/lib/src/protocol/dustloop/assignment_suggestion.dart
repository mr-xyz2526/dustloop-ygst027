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

abstract class AssignmentSuggestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AssignmentSuggestion._({
    this.crewId,
    this.facilityId,
    required this.explanation,
    required this.routeNote,
  });

  factory AssignmentSuggestion({
    int? crewId,
    int? facilityId,
    required String explanation,
    required String routeNote,
  }) = _AssignmentSuggestionImpl;

  factory AssignmentSuggestion.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AssignmentSuggestion(
      crewId: jsonSerialization['crewId'] as int?,
      facilityId: jsonSerialization['facilityId'] as int?,
      explanation: jsonSerialization['explanation'] as String,
      routeNote: jsonSerialization['routeNote'] as String,
    );
  }

  int? crewId;

  int? facilityId;

  String explanation;

  String routeNote;

  /// Returns a shallow copy of this [AssignmentSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AssignmentSuggestion copyWith({
    int? crewId,
    int? facilityId,
    String? explanation,
    String? routeNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AssignmentSuggestion',
      if (crewId != null) 'crewId': crewId,
      if (facilityId != null) 'facilityId': facilityId,
      'explanation': explanation,
      'routeNote': routeNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AssignmentSuggestion',
      if (crewId != null) 'crewId': crewId,
      if (facilityId != null) 'facilityId': facilityId,
      'explanation': explanation,
      'routeNote': routeNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AssignmentSuggestionImpl extends AssignmentSuggestion {
  _AssignmentSuggestionImpl({
    int? crewId,
    int? facilityId,
    required String explanation,
    required String routeNote,
  }) : super._(
         crewId: crewId,
         facilityId: facilityId,
         explanation: explanation,
         routeNote: routeNote,
       );

  /// Returns a shallow copy of this [AssignmentSuggestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AssignmentSuggestion copyWith({
    Object? crewId = _Undefined,
    Object? facilityId = _Undefined,
    String? explanation,
    String? routeNote,
  }) {
    return AssignmentSuggestion(
      crewId: crewId is int? ? crewId : this.crewId,
      facilityId: facilityId is int? ? facilityId : this.facilityId,
      explanation: explanation ?? this.explanation,
      routeNote: routeNote ?? this.routeNote,
    );
  }
}
