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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class CameraCandidate
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      observedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['observedAt'],
      ),
      status: jsonSerialization['status'] as String,
      simulated: _is.BoolJsonExtension.fromJson(jsonSerialization['simulated']),
      incidentId: jsonSerialization['incidentId'] as int?,
    );
  }

  static final t = CameraCandidateTable();

  static const db = CameraCandidateRepository._();

  @override
  int? id;

  String sourceName;

  String area;

  double latitude;

  double longitude;

  DateTime observedAt;

  String status;

  bool simulated;

  int? incidentId;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CameraCandidate]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static CameraCandidateInclude include() {
    return CameraCandidateInclude._();
  }

  static CameraCandidateIncludeList includeList({
    _is.WhereExpressionBuilder<CameraCandidateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    CameraCandidateInclude? include,
  }) {
    return CameraCandidateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class CameraCandidateUpdateTable extends _is.UpdateTable<CameraCandidateTable> {
  CameraCandidateUpdateTable(super.table);

  _is.ColumnValue<String, String> sourceName(String value) => _is.ColumnValue(
    table.sourceName,
    value,
  );

  _is.ColumnValue<String, String> area(String value) => _is.ColumnValue(
    table.area,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> observedAt(DateTime value) =>
      _is.ColumnValue(
        table.observedAt,
        value,
      );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<bool, bool> simulated(bool value) => _is.ColumnValue(
    table.simulated,
    value,
  );

  _is.ColumnValue<int, int> incidentId(int? value) => _is.ColumnValue(
    table.incidentId,
    value,
  );
}

class CameraCandidateTable extends _is.Table<int?> {
  CameraCandidateTable({super.tableRelation})
    : super(tableName: 'camera_candidate') {
    updateTable = CameraCandidateUpdateTable(this);
    sourceName = _is.ColumnString(
      'sourceName',
      this,
    );
    area = _is.ColumnString(
      'area',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    observedAt = _is.ColumnDateTime(
      'observedAt',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    simulated = _is.ColumnBool(
      'simulated',
      this,
    );
    incidentId = _is.ColumnInt(
      'incidentId',
      this,
    );
  }

  late final CameraCandidateUpdateTable updateTable;

  late final _is.ColumnString sourceName;

  late final _is.ColumnString area;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnDateTime observedAt;

  late final _is.ColumnString status;

  late final _is.ColumnBool simulated;

  late final _is.ColumnInt incidentId;

  @override
  List<_is.Column> get columns => [
    id,
    sourceName,
    area,
    latitude,
    longitude,
    observedAt,
    status,
    simulated,
    incidentId,
  ];
}

class CameraCandidateInclude extends _is.IncludeObject {
  CameraCandidateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CameraCandidate.t;
}

class CameraCandidateIncludeList extends _is.IncludeList {
  CameraCandidateIncludeList._({
    _is.WhereExpressionBuilder<CameraCandidateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CameraCandidate.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CameraCandidate.t;
}

class CameraCandidateRepository {
  const CameraCandidateRepository._();

  /// Returns a list of [CameraCandidate]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<CameraCandidate>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CameraCandidateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CameraCandidate>(
      where: where?.call(CameraCandidate.t),
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CameraCandidate]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `CameraCandidate.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<CameraCandidate>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CameraCandidateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CameraCandidate>(
      where: where?.call(CameraCandidate.t),
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CameraCandidate] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<CameraCandidate?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CameraCandidateTable>? where,
    int? offset,
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CameraCandidate>(
      where: where?.call(CameraCandidate.t),
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CameraCandidate] by its [id] or null if no such row exists.
  Future<CameraCandidate?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CameraCandidate>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CameraCandidate]s in the list and returns the inserted rows.
  ///
  /// The returned [CameraCandidate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CameraCandidate>> insert(
    _is.DatabaseSession session,
    List<CameraCandidate> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CameraCandidate>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CameraCandidate] and returns the inserted row.
  ///
  /// The returned [CameraCandidate] will have its `id` field set.
  Future<CameraCandidate> insertRow(
    _is.DatabaseSession session,
    CameraCandidate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CameraCandidate>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CameraCandidate]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [CameraCandidate]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CameraCandidate>> upsert(
    _is.DatabaseSession session,
    List<CameraCandidate> rows, {
    required _is.ColumnSelections<CameraCandidateTable> conflictColumns,
    _is.ColumnSelections<CameraCandidateTable>? updateColumns,
    _is.WhereExpressionBuilder<CameraCandidateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CameraCandidate>(
      rows,
      conflictColumns: conflictColumns(CameraCandidate.t),
      updateColumns: updateColumns?.call(CameraCandidate.t),
      updateWhere: updateWhere?.call(CameraCandidate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CameraCandidate] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [CameraCandidate] will have its `id` field set.
  Future<CameraCandidate?> upsertRow(
    _is.DatabaseSession session,
    CameraCandidate row, {
    required _is.ColumnSelections<CameraCandidateTable> conflictColumns,
    _is.ColumnSelections<CameraCandidateTable>? updateColumns,
    _is.WhereExpressionBuilder<CameraCandidateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CameraCandidate>(
      row,
      conflictColumns: conflictColumns(CameraCandidate.t),
      updateColumns: updateColumns?.call(CameraCandidate.t),
      updateWhere: updateWhere?.call(CameraCandidate.t),
      transaction: transaction,
    );
  }

  /// Updates all [CameraCandidate]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CameraCandidate>> update(
    _is.DatabaseSession session,
    List<CameraCandidate> rows, {
    _is.ColumnSelections<CameraCandidateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CameraCandidate>(
      rows,
      columns: columns?.call(CameraCandidate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CameraCandidate]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CameraCandidate> updateRow(
    _is.DatabaseSession session,
    CameraCandidate row, {
    _is.ColumnSelections<CameraCandidateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CameraCandidate>(
      row,
      columns: columns?.call(CameraCandidate.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CameraCandidate] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CameraCandidate?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CameraCandidateUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CameraCandidate>(
      id,
      columnValues: columnValues(CameraCandidate.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CameraCandidate]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CameraCandidate>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CameraCandidateUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<CameraCandidateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CameraCandidate>(
      columnValues: columnValues(CameraCandidate.t.updateTable),
      where: where(CameraCandidate.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CameraCandidate]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CameraCandidate>> delete(
    _is.DatabaseSession session,
    List<CameraCandidate> rows, {
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CameraCandidate>(
      rows,
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CameraCandidate].
  Future<CameraCandidate> deleteRow(
    _is.DatabaseSession session,
    CameraCandidate row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CameraCandidate>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CameraCandidate>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CameraCandidateTable> where,
    _is.OrderByBuilder<CameraCandidateTable>? orderBy,
    _is.OrderByListBuilder<CameraCandidateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CameraCandidate>(
      where: where(CameraCandidate.t),
      orderBy: orderBy?.call(CameraCandidate.t),
      orderByList: orderByList?.call(CameraCandidate.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CameraCandidateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CameraCandidate>(
      where: where?.call(CameraCandidate.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CameraCandidate] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CameraCandidateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CameraCandidate>(
      where: where(CameraCandidate.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
