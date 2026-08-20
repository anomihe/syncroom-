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

abstract class QueueItem
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  QueueItem._({
    this.id,
    required this.roomId,
    required this.trackId,
    required this.position,
    required this.addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) : addedAt = addedAt ?? DateTime.now(),
       played = played ?? false;

  factory QueueItem({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue trackId,
    required int position,
    required _i1.UuidValue addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) = _QueueItemImpl;

  factory QueueItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueItem(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      trackId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['trackId'],
      ),
      position: jsonSerialization['position'] as int,
      addedByUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['addedByUserId'],
      ),
      addedAt: jsonSerialization['addedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['addedAt']),
      played: jsonSerialization['played'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['played']),
    );
  }

  static final t = QueueItemTable();

  static const db = QueueItemRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue trackId;

  int position;

  _i1.UuidValue addedByUserId;

  DateTime addedAt;

  bool played;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [QueueItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  QueueItem copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? trackId,
    int? position,
    _i1.UuidValue? addedByUserId,
    DateTime? addedAt,
    bool? played,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueItem',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'trackId': trackId.toJson(),
      'position': position,
      'addedByUserId': addedByUserId.toJson(),
      'addedAt': addedAt.toJson(),
      'played': played,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueItem',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'trackId': trackId.toJson(),
      'position': position,
      'addedByUserId': addedByUserId.toJson(),
      'addedAt': addedAt.toJson(),
      'played': played,
    };
  }

  static QueueItemInclude include() {
    return QueueItemInclude._();
  }

  static QueueItemIncludeList includeList({
    _i1.WhereExpressionBuilder<QueueItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<QueueItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<QueueItemTable>? orderByList,
    QueueItemInclude? include,
  }) {
    return QueueItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(QueueItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _QueueItemImpl extends QueueItem {
  _QueueItemImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue trackId,
    required int position,
    required _i1.UuidValue addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) : super._(
         id: id,
         roomId: roomId,
         trackId: trackId,
         position: position,
         addedByUserId: addedByUserId,
         addedAt: addedAt,
         played: played,
       );

  /// Returns a shallow copy of this [QueueItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  QueueItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? trackId,
    int? position,
    _i1.UuidValue? addedByUserId,
    DateTime? addedAt,
    bool? played,
  }) {
    return QueueItem(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      trackId: trackId ?? this.trackId,
      position: position ?? this.position,
      addedByUserId: addedByUserId ?? this.addedByUserId,
      addedAt: addedAt ?? this.addedAt,
      played: played ?? this.played,
    );
  }
}

class QueueItemUpdateTable extends _i1.UpdateTable<QueueItemTable> {
  QueueItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> roomId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.roomId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> trackId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.trackId,
        value,
      );

  _i1.ColumnValue<int, int> position(int value) => _i1.ColumnValue(
    table.position,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> addedByUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.addedByUserId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> addedAt(DateTime value) =>
      _i1.ColumnValue(
        table.addedAt,
        value,
      );

  _i1.ColumnValue<bool, bool> played(bool value) => _i1.ColumnValue(
    table.played,
    value,
  );
}

class QueueItemTable extends _i1.Table<_i1.UuidValue?> {
  QueueItemTable({super.tableRelation}) : super(tableName: 'queue_items') {
    updateTable = QueueItemUpdateTable(this);
    roomId = _i1.ColumnUuid(
      'roomId',
      this,
    );
    trackId = _i1.ColumnUuid(
      'trackId',
      this,
    );
    position = _i1.ColumnInt(
      'position',
      this,
    );
    addedByUserId = _i1.ColumnUuid(
      'addedByUserId',
      this,
    );
    addedAt = _i1.ColumnDateTime(
      'addedAt',
      this,
      hasDefault: true,
    );
    played = _i1.ColumnBool(
      'played',
      this,
    );
  }

  late final QueueItemUpdateTable updateTable;

  late final _i1.ColumnUuid roomId;

  late final _i1.ColumnUuid trackId;

  late final _i1.ColumnInt position;

  late final _i1.ColumnUuid addedByUserId;

  late final _i1.ColumnDateTime addedAt;

  late final _i1.ColumnBool played;

  @override
  List<_i1.Column> get columns => [
    id,
    roomId,
    trackId,
    position,
    addedByUserId,
    addedAt,
    played,
  ];
}

class QueueItemInclude extends _i1.IncludeObject {
  QueueItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => QueueItem.t;
}

class QueueItemIncludeList extends _i1.IncludeList {
  QueueItemIncludeList._({
    _i1.WhereExpressionBuilder<QueueItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(QueueItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => QueueItem.t;
}

class QueueItemRepository {
  const QueueItemRepository._();

  /// Returns a list of [QueueItem]s matching the given query parameters.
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
  Future<List<QueueItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<QueueItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<QueueItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<QueueItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<QueueItem>(
      where: where?.call(QueueItem.t),
      orderBy: orderBy?.call(QueueItem.t),
      orderByList: orderByList?.call(QueueItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [QueueItem] matching the given query parameters.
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
  Future<QueueItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<QueueItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<QueueItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<QueueItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<QueueItem>(
      where: where?.call(QueueItem.t),
      orderBy: orderBy?.call(QueueItem.t),
      orderByList: orderByList?.call(QueueItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [QueueItem] by its [id] or null if no such row exists.
  Future<QueueItem?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<QueueItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [QueueItem]s in the list and returns the inserted rows.
  ///
  /// The returned [QueueItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<QueueItem>> insert(
    _i1.DatabaseSession session,
    List<QueueItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<QueueItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [QueueItem] and returns the inserted row.
  ///
  /// The returned [QueueItem] will have its `id` field set.
  Future<QueueItem> insertRow(
    _i1.DatabaseSession session,
    QueueItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<QueueItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [QueueItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<QueueItem>> update(
    _i1.DatabaseSession session,
    List<QueueItem> rows, {
    _i1.ColumnSelections<QueueItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<QueueItem>(
      rows,
      columns: columns?.call(QueueItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QueueItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<QueueItem> updateRow(
    _i1.DatabaseSession session,
    QueueItem row, {
    _i1.ColumnSelections<QueueItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<QueueItem>(
      row,
      columns: columns?.call(QueueItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [QueueItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<QueueItem?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<QueueItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<QueueItem>(
      id,
      columnValues: columnValues(QueueItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [QueueItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<QueueItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<QueueItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<QueueItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<QueueItemTable>? orderBy,
    _i1.OrderByListBuilder<QueueItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<QueueItem>(
      columnValues: columnValues(QueueItem.t.updateTable),
      where: where(QueueItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(QueueItem.t),
      orderByList: orderByList?.call(QueueItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [QueueItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<QueueItem>> delete(
    _i1.DatabaseSession session,
    List<QueueItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<QueueItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [QueueItem].
  Future<QueueItem> deleteRow(
    _i1.DatabaseSession session,
    QueueItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<QueueItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<QueueItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<QueueItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<QueueItem>(
      where: where(QueueItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<QueueItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<QueueItem>(
      where: where?.call(QueueItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [QueueItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<QueueItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<QueueItem>(
      where: where(QueueItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
