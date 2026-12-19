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

abstract class Handoff
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      receivedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['receivedAt'],
      ),
    );
  }

  static final t = HandoffTable();

  static const db = HandoffRepository._();

  @override
  int? id;

  int incidentId;

  int facilityId;

  String category;

  double receivedKg;

  String receiptReference;

  String? receiptPhotoPath;

  DateTime receivedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Handoff]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static HandoffInclude include() {
    return HandoffInclude._();
  }

  static HandoffIncludeList includeList({
    _is.WhereExpressionBuilder<HandoffTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    HandoffInclude? include,
  }) {
    return HandoffIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class HandoffUpdateTable extends _is.UpdateTable<HandoffTable> {
  HandoffUpdateTable(super.table);

  _is.ColumnValue<int, int> incidentId(int value) => _is.ColumnValue(
    table.incidentId,
    value,
  );

  _is.ColumnValue<int, int> facilityId(int value) => _is.ColumnValue(
    table.facilityId,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<double, double> receivedKg(double value) => _is.ColumnValue(
    table.receivedKg,
    value,
  );

  _is.ColumnValue<String, String> receiptReference(String value) =>
      _is.ColumnValue(
        table.receiptReference,
        value,
      );

  _is.ColumnValue<String, String> receiptPhotoPath(String? value) =>
      _is.ColumnValue(
        table.receiptPhotoPath,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> receivedAt(DateTime value) =>
      _is.ColumnValue(
        table.receivedAt,
        value,
      );
}

class HandoffTable extends _is.Table<int?> {
  HandoffTable({super.tableRelation}) : super(tableName: 'handoff') {
    updateTable = HandoffUpdateTable(this);
    incidentId = _is.ColumnInt(
      'incidentId',
      this,
    );
    facilityId = _is.ColumnInt(
      'facilityId',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    receivedKg = _is.ColumnDouble(
      'receivedKg',
      this,
    );
    receiptReference = _is.ColumnString(
      'receiptReference',
      this,
    );
    receiptPhotoPath = _is.ColumnString(
      'receiptPhotoPath',
      this,
    );
    receivedAt = _is.ColumnDateTime(
      'receivedAt',
      this,
    );
  }

  late final HandoffUpdateTable updateTable;

  late final _is.ColumnInt incidentId;

  late final _is.ColumnInt facilityId;

  late final _is.ColumnString category;

  late final _is.ColumnDouble receivedKg;

  late final _is.ColumnString receiptReference;

  late final _is.ColumnString receiptPhotoPath;

  late final _is.ColumnDateTime receivedAt;

  @override
  List<_is.Column> get columns => [
    id,
    incidentId,
    facilityId,
    category,
    receivedKg,
    receiptReference,
    receiptPhotoPath,
    receivedAt,
  ];
}

class HandoffInclude extends _is.IncludeObject {
  HandoffInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Handoff.t;
}

class HandoffIncludeList extends _is.IncludeList {
  HandoffIncludeList._({
    _is.WhereExpressionBuilder<HandoffTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Handoff.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Handoff.t;
}

class HandoffRepository {
  const HandoffRepository._();

  /// Returns a list of [Handoff]s matching the given query parameters.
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
  Future<List<Handoff>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Handoff>(
      where: where?.call(Handoff.t),
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Handoff]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Handoff.t`.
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
  _ida.Stream<List<Handoff>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Handoff>(
      where: where?.call(Handoff.t),
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Handoff] matching the given query parameters.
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
  Future<Handoff?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffTable>? where,
    int? offset,
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Handoff>(
      where: where?.call(Handoff.t),
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Handoff] by its [id] or null if no such row exists.
  Future<Handoff?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Handoff>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Handoff]s in the list and returns the inserted rows.
  ///
  /// The returned [Handoff]s will have their `id` fields set.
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
  Future<List<Handoff>> insert(
    _is.DatabaseSession session,
    List<Handoff> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Handoff>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Handoff] and returns the inserted row.
  ///
  /// The returned [Handoff] will have its `id` field set.
  Future<Handoff> insertRow(
    _is.DatabaseSession session,
    Handoff row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Handoff>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Handoff]s in the list and returns the resulting rows.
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
  /// The returned [Handoff]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Handoff>> upsert(
    _is.DatabaseSession session,
    List<Handoff> rows, {
    required _is.ColumnSelections<HandoffTable> conflictColumns,
    _is.ColumnSelections<HandoffTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoffTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Handoff>(
      rows,
      conflictColumns: conflictColumns(Handoff.t),
      updateColumns: updateColumns?.call(Handoff.t),
      updateWhere: updateWhere?.call(Handoff.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Handoff] and returns the resulting row.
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
  /// The returned [Handoff] will have its `id` field set.
  Future<Handoff?> upsertRow(
    _is.DatabaseSession session,
    Handoff row, {
    required _is.ColumnSelections<HandoffTable> conflictColumns,
    _is.ColumnSelections<HandoffTable>? updateColumns,
    _is.WhereExpressionBuilder<HandoffTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Handoff>(
      row,
      conflictColumns: conflictColumns(Handoff.t),
      updateColumns: updateColumns?.call(Handoff.t),
      updateWhere: updateWhere?.call(Handoff.t),
      transaction: transaction,
    );
  }

  /// Updates all [Handoff]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Handoff>> update(
    _is.DatabaseSession session,
    List<Handoff> rows, {
    _is.ColumnSelections<HandoffTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Handoff>(
      rows,
      columns: columns?.call(Handoff.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Handoff]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Handoff> updateRow(
    _is.DatabaseSession session,
    Handoff row, {
    _is.ColumnSelections<HandoffTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Handoff>(
      row,
      columns: columns?.call(Handoff.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Handoff] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Handoff?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HandoffUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Handoff>(
      id,
      columnValues: columnValues(Handoff.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Handoff]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Handoff>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HandoffUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HandoffTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Handoff>(
      columnValues: columnValues(Handoff.t.updateTable),
      where: where(Handoff.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Handoff]s in the list and returns the deleted rows.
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
  Future<List<Handoff>> delete(
    _is.DatabaseSession session,
    List<Handoff> rows, {
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Handoff>(
      rows,
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Handoff].
  Future<Handoff> deleteRow(
    _is.DatabaseSession session,
    Handoff row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Handoff>(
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
  Future<List<Handoff>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoffTable> where,
    _is.OrderByBuilder<HandoffTable>? orderBy,
    _is.OrderByListBuilder<HandoffTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Handoff>(
      where: where(Handoff.t),
      orderBy: orderBy?.call(Handoff.t),
      orderByList: orderByList?.call(Handoff.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HandoffTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Handoff>(
      where: where?.call(Handoff.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Handoff] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HandoffTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Handoff>(
      where: where(Handoff.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
