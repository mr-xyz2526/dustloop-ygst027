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

abstract class RoleProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  RoleProfile._({
    this.id,
    required this.authId,
    required this.role,
    required this.displayName,
    required this.createdAt,
  });

  factory RoleProfile({
    int? id,
    required String authId,
    required String role,
    required String displayName,
    required DateTime createdAt,
  }) = _RoleProfileImpl;

  factory RoleProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoleProfile(
      id: jsonSerialization['id'] as int?,
      authId: jsonSerialization['authId'] as String,
      role: jsonSerialization['role'] as String,
      displayName: jsonSerialization['displayName'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = RoleProfileTable();

  static const db = RoleProfileRepository._();

  @override
  int? id;

  String authId;

  String role;

  String displayName;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [RoleProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RoleProfile copyWith({
    int? id,
    String? authId,
    String? role,
    String? displayName,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoleProfile',
      if (id != null) 'id': id,
      'authId': authId,
      'role': role,
      'displayName': displayName,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoleProfile',
      if (id != null) 'id': id,
      'authId': authId,
      'role': role,
      'displayName': displayName,
      'createdAt': createdAt.toJson(),
    };
  }

  static RoleProfileInclude include() {
    return RoleProfileInclude._();
  }

  static RoleProfileIncludeList includeList({
    _is.WhereExpressionBuilder<RoleProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    RoleProfileInclude? include,
  }) {
    return RoleProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoleProfileImpl extends RoleProfile {
  _RoleProfileImpl({
    int? id,
    required String authId,
    required String role,
    required String displayName,
    required DateTime createdAt,
  }) : super._(
         id: id,
         authId: authId,
         role: role,
         displayName: displayName,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [RoleProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RoleProfile copyWith({
    Object? id = _Undefined,
    String? authId,
    String? role,
    String? displayName,
    DateTime? createdAt,
  }) {
    return RoleProfile(
      id: id is int? ? id : this.id,
      authId: authId ?? this.authId,
      role: role ?? this.role,
      displayName: displayName ?? this.displayName,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class RoleProfileUpdateTable extends _is.UpdateTable<RoleProfileTable> {
  RoleProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> authId(String value) => _is.ColumnValue(
    table.authId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> displayName(String value) => _is.ColumnValue(
    table.displayName,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class RoleProfileTable extends _is.Table<int?> {
  RoleProfileTable({super.tableRelation}) : super(tableName: 'role_profile') {
    updateTable = RoleProfileUpdateTable(this);
    authId = _is.ColumnString(
      'authId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    displayName = _is.ColumnString(
      'displayName',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final RoleProfileUpdateTable updateTable;

  late final _is.ColumnString authId;

  late final _is.ColumnString role;

  late final _is.ColumnString displayName;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authId,
    role,
    displayName,
    createdAt,
  ];
}

class RoleProfileInclude extends _is.IncludeObject {
  RoleProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => RoleProfile.t;
}

class RoleProfileIncludeList extends _is.IncludeList {
  RoleProfileIncludeList._({
    _is.WhereExpressionBuilder<RoleProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoleProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => RoleProfile.t;
}

class RoleProfileRepository {
  const RoleProfileRepository._();

  /// Returns a list of [RoleProfile]s matching the given query parameters.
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
  Future<List<RoleProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoleProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoleProfile>(
      where: where?.call(RoleProfile.t),
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RoleProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RoleProfile.t`.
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
  _ida.Stream<List<RoleProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoleProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RoleProfile>(
      where: where?.call(RoleProfile.t),
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RoleProfile] matching the given query parameters.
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
  Future<RoleProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoleProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoleProfile>(
      where: where?.call(RoleProfile.t),
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoleProfile] by its [id] or null if no such row exists.
  Future<RoleProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoleProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoleProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [RoleProfile]s will have their `id` fields set.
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
  Future<List<RoleProfile>> insert(
    _is.DatabaseSession session,
    List<RoleProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RoleProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RoleProfile] and returns the inserted row.
  ///
  /// The returned [RoleProfile] will have its `id` field set.
  Future<RoleProfile> insertRow(
    _is.DatabaseSession session,
    RoleProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoleProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RoleProfile]s in the list and returns the resulting rows.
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
  /// The returned [RoleProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoleProfile>> upsert(
    _is.DatabaseSession session,
    List<RoleProfile> rows, {
    required _is.ColumnSelections<RoleProfileTable> conflictColumns,
    _is.ColumnSelections<RoleProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<RoleProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RoleProfile>(
      rows,
      conflictColumns: conflictColumns(RoleProfile.t),
      updateColumns: updateColumns?.call(RoleProfile.t),
      updateWhere: updateWhere?.call(RoleProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RoleProfile] and returns the resulting row.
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
  /// The returned [RoleProfile] will have its `id` field set.
  Future<RoleProfile?> upsertRow(
    _is.DatabaseSession session,
    RoleProfile row, {
    required _is.ColumnSelections<RoleProfileTable> conflictColumns,
    _is.ColumnSelections<RoleProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<RoleProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RoleProfile>(
      row,
      conflictColumns: conflictColumns(RoleProfile.t),
      updateColumns: updateColumns?.call(RoleProfile.t),
      updateWhere: updateWhere?.call(RoleProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [RoleProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoleProfile>> update(
    _is.DatabaseSession session,
    List<RoleProfile> rows, {
    _is.ColumnSelections<RoleProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RoleProfile>(
      rows,
      columns: columns?.call(RoleProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RoleProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoleProfile> updateRow(
    _is.DatabaseSession session,
    RoleProfile row, {
    _is.ColumnSelections<RoleProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoleProfile>(
      row,
      columns: columns?.call(RoleProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoleProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoleProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<RoleProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RoleProfile>(
      id,
      columnValues: columnValues(RoleProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoleProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RoleProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RoleProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RoleProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RoleProfile>(
      columnValues: columnValues(RoleProfile.t.updateTable),
      where: where(RoleProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RoleProfile]s in the list and returns the deleted rows.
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
  Future<List<RoleProfile>> delete(
    _is.DatabaseSession session,
    List<RoleProfile> rows, {
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RoleProfile>(
      rows,
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RoleProfile].
  Future<RoleProfile> deleteRow(
    _is.DatabaseSession session,
    RoleProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoleProfile>(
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
  Future<List<RoleProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoleProfileTable> where,
    _is.OrderByBuilder<RoleProfileTable>? orderBy,
    _is.OrderByListBuilder<RoleProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RoleProfile>(
      where: where(RoleProfile.t),
      orderBy: orderBy?.call(RoleProfile.t),
      orderByList: orderByList?.call(RoleProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RoleProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RoleProfile>(
      where: where?.call(RoleProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoleProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RoleProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoleProfile>(
      where: where(RoleProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
