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
import 'values/dj_set_analytics.dart' as _i2;
import 'package:syncroom_server/src/generated/protocol.dart' as _i3;

/// Desktop DJ booth session — v2 feature, table created now so the schema
/// is stable ahead of time.
abstract class DJSet
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  DJSet._({
    this.id,
    required this.hostId,
    required this.roomId,
    DateTime? startedAt,
    this.endedAt,
    required this.trackIds,
    required this.analytics,
  }) : startedAt = startedAt ?? DateTime.now();

  factory DJSet({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required _i1.UuidValue roomId,
    DateTime? startedAt,
    DateTime? endedAt,
    required List<String> trackIds,
    required _i2.DJSetAnalytics analytics,
  }) = _DJSetImpl;

  factory DJSet.fromJson(Map<String, dynamic> jsonSerialization) {
    return DJSet(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      hostId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['hostId']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      trackIds: _i3.Protocol().deserialize<List<String>>(
        jsonSerialization['trackIds'],
      ),
      analytics: _i3.Protocol().deserialize<_i2.DJSetAnalytics>(
        jsonSerialization['analytics'],
      ),
    );
  }

  static final t = DJSetTable();

  static const db = DJSetRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue hostId;

  _i1.UuidValue roomId;

  DateTime startedAt;

  DateTime? endedAt;

  List<String> trackIds;

  _i2.DJSetAnalytics analytics;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [DJSet]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DJSet copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? hostId,
    _i1.UuidValue? roomId,
    DateTime? startedAt,
    DateTime? endedAt,
    List<String>? trackIds,
    _i2.DJSetAnalytics? analytics,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DJSet',
      if (id != null) 'id': id?.toJson(),
      'hostId': hostId.toJson(),
      'roomId': roomId.toJson(),
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'trackIds': trackIds.toJson(),
      'analytics': analytics.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DJSet',
      if (id != null) 'id': id?.toJson(),
      'hostId': hostId.toJson(),
      'roomId': roomId.toJson(),
      'startedAt': startedAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'trackIds': trackIds.toJson(),
      'analytics': analytics.toJsonForProtocol(),
    };
  }

  static DJSetInclude include() {
    return DJSetInclude._();
  }

  static DJSetIncludeList includeList({
    _i1.WhereExpressionBuilder<DJSetTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DJSetTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DJSetTable>? orderByList,
    DJSetInclude? include,
  }) {
    return DJSetIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DJSet.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(DJSet.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DJSetImpl extends DJSet {
  _DJSetImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required _i1.UuidValue roomId,
    DateTime? startedAt,
    DateTime? endedAt,
    required List<String> trackIds,
    required _i2.DJSetAnalytics analytics,
  }) : super._(
         id: id,
         hostId: hostId,
         roomId: roomId,
         startedAt: startedAt,
         endedAt: endedAt,
         trackIds: trackIds,
         analytics: analytics,
       );

  /// Returns a shallow copy of this [DJSet]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DJSet copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? hostId,
    _i1.UuidValue? roomId,
    DateTime? startedAt,
    Object? endedAt = _Undefined,
    List<String>? trackIds,
    _i2.DJSetAnalytics? analytics,
  }) {
    return DJSet(
      id: id is _i1.UuidValue? ? id : this.id,
      hostId: hostId ?? this.hostId,
      roomId: roomId ?? this.roomId,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt is DateTime? ? endedAt : this.endedAt,
      trackIds: trackIds ?? this.trackIds.map((e0) => e0).toList(),
      analytics: analytics ?? this.analytics.copyWith(),
    );
  }
}

class DJSetUpdateTable extends _i1.UpdateTable<DJSetTable> {
  DJSetUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> hostId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.hostId,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> roomId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.roomId,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _i1.ColumnValue(
        table.startedAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.endedAt,
        value,
      );

  _i1.ColumnValue<List<String>, List<String>> trackIds(List<String> value) =>
      _i1.ColumnValue(
        table.trackIds,
        value,
      );

  _i1.ColumnValue<_i2.DJSetAnalytics, _i2.DJSetAnalytics> analytics(
    _i2.DJSetAnalytics value,
  ) => _i1.ColumnValue(
    table.analytics,
    value,
  );
}

class DJSetTable extends _i1.Table<_i1.UuidValue?> {
  DJSetTable({super.tableRelation}) : super(tableName: 'dj_sets') {
    updateTable = DJSetUpdateTable(this);
    hostId = _i1.ColumnUuid(
      'hostId',
      this,
    );
    roomId = _i1.ColumnUuid(
      'roomId',
      this,
    );
    startedAt = _i1.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    endedAt = _i1.ColumnDateTime(
      'endedAt',
      this,
    );
    trackIds = _i1.ColumnSerializable<List<String>>(
      'trackIds',
      this,
    );
    analytics = _i1.ColumnSerializable<_i2.DJSetAnalytics>(
      'analytics',
      this,
    );
  }

  late final DJSetUpdateTable updateTable;

  late final _i1.ColumnUuid hostId;

  late final _i1.ColumnUuid roomId;

  late final _i1.ColumnDateTime startedAt;

  late final _i1.ColumnDateTime endedAt;

  late final _i1.ColumnSerializable<List<String>> trackIds;

  late final _i1.ColumnSerializable<_i2.DJSetAnalytics> analytics;

  @override
  List<_i1.Column> get columns => [
    id,
    hostId,
    roomId,
    startedAt,
    endedAt,
    trackIds,
    analytics,
  ];
}

class DJSetInclude extends _i1.IncludeObject {
  DJSetInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => DJSet.t;
}

class DJSetIncludeList extends _i1.IncludeList {
  DJSetIncludeList._({
    _i1.WhereExpressionBuilder<DJSetTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(DJSet.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => DJSet.t;
}

class DJSetRepository {
  const DJSetRepository._();

  /// Returns a list of [DJSet]s matching the given query parameters.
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
  Future<List<DJSet>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<DJSetTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DJSetTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DJSetTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<DJSet>(
      where: where?.call(DJSet.t),
      orderBy: orderBy?.call(DJSet.t),
      orderByList: orderByList?.call(DJSet.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [DJSet] matching the given query parameters.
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
  Future<DJSet?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<DJSetTable>? where,
    int? offset,
    _i1.OrderByBuilder<DJSetTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<DJSetTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<DJSet>(
      where: where?.call(DJSet.t),
      orderBy: orderBy?.call(DJSet.t),
      orderByList: orderByList?.call(DJSet.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [DJSet] by its [id] or null if no such row exists.
  Future<DJSet?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<DJSet>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [DJSet]s in the list and returns the inserted rows.
  ///
  /// The returned [DJSet]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<DJSet>> insert(
    _i1.DatabaseSession session,
    List<DJSet> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<DJSet>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [DJSet] and returns the inserted row.
  ///
  /// The returned [DJSet] will have its `id` field set.
  Future<DJSet> insertRow(
    _i1.DatabaseSession session,
    DJSet row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<DJSet>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [DJSet]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<DJSet>> update(
    _i1.DatabaseSession session,
    List<DJSet> rows, {
    _i1.ColumnSelections<DJSetTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<DJSet>(
      rows,
      columns: columns?.call(DJSet.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DJSet]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<DJSet> updateRow(
    _i1.DatabaseSession session,
    DJSet row, {
    _i1.ColumnSelections<DJSetTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<DJSet>(
      row,
      columns: columns?.call(DJSet.t),
      transaction: transaction,
    );
  }

  /// Updates a single [DJSet] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<DJSet?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<DJSetUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<DJSet>(
      id,
      columnValues: columnValues(DJSet.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [DJSet]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<DJSet>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<DJSetUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<DJSetTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<DJSetTable>? orderBy,
    _i1.OrderByListBuilder<DJSetTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<DJSet>(
      columnValues: columnValues(DJSet.t.updateTable),
      where: where(DJSet.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(DJSet.t),
      orderByList: orderByList?.call(DJSet.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [DJSet]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<DJSet>> delete(
    _i1.DatabaseSession session,
    List<DJSet> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<DJSet>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [DJSet].
  Future<DJSet> deleteRow(
    _i1.DatabaseSession session,
    DJSet row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<DJSet>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<DJSet>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<DJSetTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<DJSet>(
      where: where(DJSet.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<DJSetTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<DJSet>(
      where: where?.call(DJSet.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [DJSet] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<DJSetTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<DJSet>(
      where: where(DJSet.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
