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
import 'package:serverpod/serverpod.dart' as _i1;
import 'enums/dj_action_type.dart' as _i2;

/// One row per DJ booth action in a room — crossfade moves, tempo syncs,
/// track loads. Backs [DjEndpoint.getAnalyticsSummary].
abstract class DjSessionEvent
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  DjSessionEvent._({
    this.id,
    required this.roomId,
    required this.userId,
    required this.actionType,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory DjSessionEvent({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.DjActionType actionType,
    DateTime? createdAt,
  }) = _DjSessionEventImpl;

  factory DjSessionEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return DjSessionEvent(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      actionType: _i2.DjActionType.fromJson(
        (jsonSerialization['actionType'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = DjSessionEventTable();

  static const db = DjSessionEventRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue userId;

  _i2.DjActionType actionType;

  DateTime createdAt;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [DjSessionEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DjSessionEvent copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.DjActionType? actionType,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DjSessionEvent',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'actionType': actionType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DjSessionEvent',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'actionType': actionType.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static DjSessionEventInclude include() {
    return DjSessionEventInclude._();
  }

  static DjSessionEventIncludeList includeList({
    _i1.WhereExpressionBuilder<DjSessionEventTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DjSessionEventTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DjSessionEventTable>? orderByList,
    DjSessionEventInclude? include,
  }) {
    return DjSessionEventIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DjSessionEvent.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(DjSessionEvent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DjSessionEventImpl extends DjSessionEvent {
  _DjSessionEventImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.DjActionType actionType,
    DateTime? createdAt,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         actionType: actionType,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [DjSessionEvent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DjSessionEvent copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.DjActionType? actionType,
    DateTime? createdAt,
  }) {
    return DjSessionEvent(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      actionType: actionType ?? this.actionType,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class DjSessionEventUpdateTable extends _i1.UpdateTable<DjSessionEventTable> {
  DjSessionEventUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> roomId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.roomId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> userId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.userId,
        value,
      );

  _i1.ColumnValue<_i2.DjActionType, _i2.DjActionType> actionType(
    _i2.DjActionType value,
  ) => _i1.ColumnValue(
    table.actionType,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class DjSessionEventTable extends _i1.Table<_i1.UuidValue?> {
  DjSessionEventTable({super.tableRelation})
    : super(tableName: 'dj_session_events') {
    updateTable = DjSessionEventUpdateTable(this);
    roomId = _i1.ColumnUuid(
      'roomId',
      this,
    );
    userId = _i1.ColumnUuid(
      'userId',
      this,
    );
    actionType = _i1.ColumnEnum(
      'actionType',
      this,
      _i1.EnumSerialization.byName,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final DjSessionEventUpdateTable updateTable;

  late final _i1.ColumnUuid roomId;

  late final _i1.ColumnUuid userId;

  late final _i1.ColumnEnum<_i2.DjActionType> actionType;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    roomId,
    userId,
    actionType,
    createdAt,
  ];
}

class DjSessionEventInclude extends _i1.IncludeObject {
  DjSessionEventInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => DjSessionEvent.t;
}

class DjSessionEventIncludeList extends _i1.IncludeList {
  DjSessionEventIncludeList._({
    _i1.WhereExpressionBuilder<DjSessionEventTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DjSessionEvent.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => DjSessionEvent.t;
}

class DjSessionEventRepository {
  const DjSessionEventRepository._();

  /// Returns a list of [DjSessionEvent]s matching the given query parameters.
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
  Future<List<DjSessionEvent>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<DjSessionEventTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DjSessionEventTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DjSessionEventTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DjSessionEvent>(
      where: where?.call(DjSessionEvent.t),
      orderBy: orderBy?.call(DjSessionEvent.t),
      orderByList: orderByList?.call(DjSessionEvent.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [DjSessionEvent] matching the given query parameters.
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
  Future<DjSessionEvent?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<DjSessionEventTable>? where,
    int? offset,
    _i1.OrderByBuilder<DjSessionEventTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DjSessionEventTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DjSessionEvent>(
      where: where?.call(DjSessionEvent.t),
      orderBy: orderBy?.call(DjSessionEvent.t),
      orderByList: orderByList?.call(DjSessionEvent.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DjSessionEvent] by its [id] or null if no such row exists.
  Future<DjSessionEvent?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DjSessionEvent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DjSessionEvent]s in the list and returns the inserted rows.
  ///
  /// The returned [DjSessionEvent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<DjSessionEvent>> insert(
    _i1.DatabaseSession session,
    List<DjSessionEvent> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<DjSessionEvent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [DjSessionEvent] and returns the inserted row.
  ///
  /// The returned [DjSessionEvent] will have its `id` field set.
  Future<DjSessionEvent> insertRow(
    _i1.DatabaseSession session,
    DjSessionEvent row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<DjSessionEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [DjSessionEvent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<DjSessionEvent>> update(
    _i1.DatabaseSession session,
    List<DjSessionEvent> rows, {
    _i1.ColumnSelections<DjSessionEventTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<DjSessionEvent>(
      rows,
      columns: columns?.call(DjSessionEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DjSessionEvent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DjSessionEvent> updateRow(
    _i1.DatabaseSession session,
    DjSessionEvent row, {
    _i1.ColumnSelections<DjSessionEventTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<DjSessionEvent>(
      row,
      columns: columns?.call(DjSessionEvent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DjSessionEvent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DjSessionEvent?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<DjSessionEventUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<DjSessionEvent>(
      id,
      columnValues: columnValues(DjSessionEvent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DjSessionEvent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<DjSessionEvent>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<DjSessionEventUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<DjSessionEventTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DjSessionEventTable>? orderBy,
    _i1.OrderByListBuilder<DjSessionEventTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<DjSessionEvent>(
      columnValues: columnValues(DjSessionEvent.t.updateTable),
      where: where(DjSessionEvent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DjSessionEvent.t),
      orderByList: orderByList?.call(DjSessionEvent.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [DjSessionEvent]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<DjSessionEvent>> delete(
    _i1.DatabaseSession session,
    List<DjSessionEvent> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<DjSessionEvent>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [DjSessionEvent].
  Future<DjSessionEvent> deleteRow(
    _i1.DatabaseSession session,
    DjSessionEvent row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DjSessionEvent>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<DjSessionEvent>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<DjSessionEventTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<DjSessionEvent>(
      where: where(DjSessionEvent.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<DjSessionEventTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<DjSessionEvent>(
      where: where?.call(DjSessionEvent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DjSessionEvent] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<DjSessionEventTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DjSessionEvent>(
      where: where(DjSessionEvent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
