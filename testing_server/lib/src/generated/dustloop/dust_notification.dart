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

abstract class DustNotification
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      isRead: _is.BoolJsonExtension.fromJson(jsonSerialization['isRead']),
    );
  }

  static final t = DustNotificationTable();

  static const db = DustNotificationRepository._();

  @override
  int? id;

  String userId;

  int incidentId;

  String message;

  DateTime createdAt;

  bool isRead;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [DustNotification]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static DustNotificationInclude include() {
    return DustNotificationInclude._();
  }

  static DustNotificationIncludeList includeList({
    _is.WhereExpressionBuilder<DustNotificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    DustNotificationInclude? include,
  }) {
    return DustNotificationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class DustNotificationUpdateTable
    extends _is.UpdateTable<DustNotificationTable> {
  DustNotificationUpdateTable(super.table);

  _is.ColumnValue<String, String> userId(String value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<int, int> incidentId(int value) => _is.ColumnValue(
    table.incidentId,
    value,
  );

  _is.ColumnValue<String, String> message(String value) => _is.ColumnValue(
    table.message,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<bool, bool> isRead(bool value) => _is.ColumnValue(
    table.isRead,
    value,
  );
}

class DustNotificationTable extends _is.Table<int?> {
  DustNotificationTable({super.tableRelation})
    : super(tableName: 'dust_notification') {
    updateTable = DustNotificationUpdateTable(this);
    userId = _is.ColumnString(
      'userId',
      this,
    );
    incidentId = _is.ColumnInt(
      'incidentId',
      this,
    );
    message = _is.ColumnString(
      'message',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    isRead = _is.ColumnBool(
      'isRead',
      this,
    );
  }

  late final DustNotificationUpdateTable updateTable;

  late final _is.ColumnString userId;

  late final _is.ColumnInt incidentId;

  late final _is.ColumnString message;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnBool isRead;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    incidentId,
    message,
    createdAt,
    isRead,
  ];
}

class DustNotificationInclude extends _is.IncludeObject {
  DustNotificationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => DustNotification.t;
}

class DustNotificationIncludeList extends _is.IncludeList {
  DustNotificationIncludeList._({
    _is.WhereExpressionBuilder<DustNotificationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DustNotification.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => DustNotification.t;
}

class DustNotificationRepository {
  const DustNotificationRepository._();

  /// Returns a list of [DustNotification]s matching the given query parameters.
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
  Future<List<DustNotification>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustNotificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DustNotification>(
      where: where?.call(DustNotification.t),
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [DustNotification]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `DustNotification.t`.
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
  _ida.Stream<List<DustNotification>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustNotificationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<DustNotification>(
      where: where?.call(DustNotification.t),
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [DustNotification] matching the given query parameters.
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
  Future<DustNotification?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustNotificationTable>? where,
    int? offset,
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DustNotification>(
      where: where?.call(DustNotification.t),
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DustNotification] by its [id] or null if no such row exists.
  Future<DustNotification?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DustNotification>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DustNotification]s in the list and returns the inserted rows.
  ///
  /// The returned [DustNotification]s will have their `id` fields set.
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
  Future<List<DustNotification>> insert(
    _is.DatabaseSession session,
    List<DustNotification> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<DustNotification>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [DustNotification] and returns the inserted row.
  ///
  /// The returned [DustNotification] will have its `id` field set.
  Future<DustNotification> insertRow(
    _is.DatabaseSession session,
    DustNotification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<DustNotification>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [DustNotification]s in the list and returns the resulting rows.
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
  /// The returned [DustNotification]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DustNotification>> upsert(
    _is.DatabaseSession session,
    List<DustNotification> rows, {
    required _is.ColumnSelections<DustNotificationTable> conflictColumns,
    _is.ColumnSelections<DustNotificationTable>? updateColumns,
    _is.WhereExpressionBuilder<DustNotificationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<DustNotification>(
      rows,
      conflictColumns: conflictColumns(DustNotification.t),
      updateColumns: updateColumns?.call(DustNotification.t),
      updateWhere: updateWhere?.call(DustNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [DustNotification] and returns the resulting row.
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
  /// The returned [DustNotification] will have its `id` field set.
  Future<DustNotification?> upsertRow(
    _is.DatabaseSession session,
    DustNotification row, {
    required _is.ColumnSelections<DustNotificationTable> conflictColumns,
    _is.ColumnSelections<DustNotificationTable>? updateColumns,
    _is.WhereExpressionBuilder<DustNotificationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<DustNotification>(
      row,
      conflictColumns: conflictColumns(DustNotification.t),
      updateColumns: updateColumns?.call(DustNotification.t),
      updateWhere: updateWhere?.call(DustNotification.t),
      transaction: transaction,
    );
  }

  /// Updates all [DustNotification]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DustNotification>> update(
    _is.DatabaseSession session,
    List<DustNotification> rows, {
    _is.ColumnSelections<DustNotificationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<DustNotification>(
      rows,
      columns: columns?.call(DustNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [DustNotification]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DustNotification> updateRow(
    _is.DatabaseSession session,
    DustNotification row, {
    _is.ColumnSelections<DustNotificationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<DustNotification>(
      row,
      columns: columns?.call(DustNotification.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DustNotification] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DustNotification?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<DustNotificationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<DustNotification>(
      id,
      columnValues: columnValues(DustNotification.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DustNotification]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<DustNotification>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<DustNotificationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<DustNotificationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<DustNotification>(
      columnValues: columnValues(DustNotification.t.updateTable),
      where: where(DustNotification.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [DustNotification]s in the list and returns the deleted rows.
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
  Future<List<DustNotification>> delete(
    _is.DatabaseSession session,
    List<DustNotification> rows, {
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<DustNotification>(
      rows,
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [DustNotification].
  Future<DustNotification> deleteRow(
    _is.DatabaseSession session,
    DustNotification row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DustNotification>(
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
  Future<List<DustNotification>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DustNotificationTable> where,
    _is.OrderByBuilder<DustNotificationTable>? orderBy,
    _is.OrderByListBuilder<DustNotificationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<DustNotification>(
      where: where(DustNotification.t),
      orderBy: orderBy?.call(DustNotification.t),
      orderByList: orderByList?.call(DustNotification.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<DustNotificationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<DustNotification>(
      where: where?.call(DustNotification.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DustNotification] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<DustNotificationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DustNotification>(
      where: where(DustNotification.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
