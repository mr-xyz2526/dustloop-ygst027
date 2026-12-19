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

abstract class MaterialLot
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = MaterialLotTable();

  static const db = MaterialLotRepository._();

  @override
  int? id;

  int incidentId;

  String category;

  String items;

  double measuredKg;

  String dustControl;

  String? afterPhotoPath;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MaterialLot]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static MaterialLotInclude include() {
    return MaterialLotInclude._();
  }

  static MaterialLotIncludeList includeList({
    _is.WhereExpressionBuilder<MaterialLotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    MaterialLotInclude? include,
  }) {
    return MaterialLotIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class MaterialLotUpdateTable extends _is.UpdateTable<MaterialLotTable> {
  MaterialLotUpdateTable(super.table);

  _is.ColumnValue<int, int> incidentId(int value) => _is.ColumnValue(
    table.incidentId,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> items(String value) => _is.ColumnValue(
    table.items,
    value,
  );

  _is.ColumnValue<double, double> measuredKg(double value) => _is.ColumnValue(
    table.measuredKg,
    value,
  );

  _is.ColumnValue<String, String> dustControl(String value) => _is.ColumnValue(
    table.dustControl,
    value,
  );

  _is.ColumnValue<String, String> afterPhotoPath(String? value) =>
      _is.ColumnValue(
        table.afterPhotoPath,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class MaterialLotTable extends _is.Table<int?> {
  MaterialLotTable({super.tableRelation}) : super(tableName: 'material_lot') {
    updateTable = MaterialLotUpdateTable(this);
    incidentId = _is.ColumnInt(
      'incidentId',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    items = _is.ColumnString(
      'items',
      this,
    );
    measuredKg = _is.ColumnDouble(
      'measuredKg',
      this,
    );
    dustControl = _is.ColumnString(
      'dustControl',
      this,
    );
    afterPhotoPath = _is.ColumnString(
      'afterPhotoPath',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
  }

  late final MaterialLotUpdateTable updateTable;

  late final _is.ColumnInt incidentId;

  late final _is.ColumnString category;

  late final _is.ColumnString items;

  late final _is.ColumnDouble measuredKg;

  late final _is.ColumnString dustControl;

  late final _is.ColumnString afterPhotoPath;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    incidentId,
    category,
    items,
    measuredKg,
    dustControl,
    afterPhotoPath,
    recordedAt,
  ];
}

class MaterialLotInclude extends _is.IncludeObject {
  MaterialLotInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MaterialLot.t;
}

class MaterialLotIncludeList extends _is.IncludeList {
  MaterialLotIncludeList._({
    _is.WhereExpressionBuilder<MaterialLotTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MaterialLot.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MaterialLot.t;
}

class MaterialLotRepository {
  const MaterialLotRepository._();

  /// Returns a list of [MaterialLot]s matching the given query parameters.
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
  Future<List<MaterialLot>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MaterialLot>(
      where: where?.call(MaterialLot.t),
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MaterialLot]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MaterialLot.t`.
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
  _ida.Stream<List<MaterialLot>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLotTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MaterialLot>(
      where: where?.call(MaterialLot.t),
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MaterialLot] matching the given query parameters.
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
  Future<MaterialLot?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLotTable>? where,
    int? offset,
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MaterialLot>(
      where: where?.call(MaterialLot.t),
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MaterialLot] by its [id] or null if no such row exists.
  Future<MaterialLot?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MaterialLot>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MaterialLot]s in the list and returns the inserted rows.
  ///
  /// The returned [MaterialLot]s will have their `id` fields set.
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
  Future<List<MaterialLot>> insert(
    _is.DatabaseSession session,
    List<MaterialLot> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MaterialLot>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MaterialLot] and returns the inserted row.
  ///
  /// The returned [MaterialLot] will have its `id` field set.
  Future<MaterialLot> insertRow(
    _is.DatabaseSession session,
    MaterialLot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MaterialLot>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MaterialLot]s in the list and returns the resulting rows.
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
  /// The returned [MaterialLot]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialLot>> upsert(
    _is.DatabaseSession session,
    List<MaterialLot> rows, {
    required _is.ColumnSelections<MaterialLotTable> conflictColumns,
    _is.ColumnSelections<MaterialLotTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialLotTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MaterialLot>(
      rows,
      conflictColumns: conflictColumns(MaterialLot.t),
      updateColumns: updateColumns?.call(MaterialLot.t),
      updateWhere: updateWhere?.call(MaterialLot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MaterialLot] and returns the resulting row.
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
  /// The returned [MaterialLot] will have its `id` field set.
  Future<MaterialLot?> upsertRow(
    _is.DatabaseSession session,
    MaterialLot row, {
    required _is.ColumnSelections<MaterialLotTable> conflictColumns,
    _is.ColumnSelections<MaterialLotTable>? updateColumns,
    _is.WhereExpressionBuilder<MaterialLotTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MaterialLot>(
      row,
      conflictColumns: conflictColumns(MaterialLot.t),
      updateColumns: updateColumns?.call(MaterialLot.t),
      updateWhere: updateWhere?.call(MaterialLot.t),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialLot]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialLot>> update(
    _is.DatabaseSession session,
    List<MaterialLot> rows, {
    _is.ColumnSelections<MaterialLotTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MaterialLot>(
      rows,
      columns: columns?.call(MaterialLot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MaterialLot]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MaterialLot> updateRow(
    _is.DatabaseSession session,
    MaterialLot row, {
    _is.ColumnSelections<MaterialLotTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MaterialLot>(
      row,
      columns: columns?.call(MaterialLot.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MaterialLot] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MaterialLot?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MaterialLotUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MaterialLot>(
      id,
      columnValues: columnValues(MaterialLot.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MaterialLot]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MaterialLot>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MaterialLotUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MaterialLotTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MaterialLot>(
      columnValues: columnValues(MaterialLot.t.updateTable),
      where: where(MaterialLot.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MaterialLot]s in the list and returns the deleted rows.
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
  Future<List<MaterialLot>> delete(
    _is.DatabaseSession session,
    List<MaterialLot> rows, {
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MaterialLot>(
      rows,
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MaterialLot].
  Future<MaterialLot> deleteRow(
    _is.DatabaseSession session,
    MaterialLot row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MaterialLot>(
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
  Future<List<MaterialLot>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialLotTable> where,
    _is.OrderByBuilder<MaterialLotTable>? orderBy,
    _is.OrderByListBuilder<MaterialLotTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MaterialLot>(
      where: where(MaterialLot.t),
      orderBy: orderBy?.call(MaterialLot.t),
      orderByList: orderByList?.call(MaterialLot.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MaterialLotTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MaterialLot>(
      where: where?.call(MaterialLot.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MaterialLot] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MaterialLotTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MaterialLot>(
      where: where(MaterialLot.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
