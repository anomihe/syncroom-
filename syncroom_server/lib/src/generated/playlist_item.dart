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

abstract class PlaylistItem
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  PlaylistItem._({
    this.id,
    required this.playlistId,
    required this.trackId,
    required this.position,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  factory PlaylistItem({
    _i1.UuidValue? id,
    required _i1.UuidValue playlistId,
    required _i1.UuidValue trackId,
    required int position,
    DateTime? addedAt,
  }) = _PlaylistItemImpl;

  factory PlaylistItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlaylistItem(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      playlistId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['playlistId'],
      ),
      trackId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['trackId'],
      ),
      position: jsonSerialization['position'] as int,
      addedAt: jsonSerialization['addedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['addedAt']),
    );
  }

  static final t = PlaylistItemTable();

  static const db = PlaylistItemRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue playlistId;

  _i1.UuidValue trackId;

  int position;

  DateTime addedAt;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [PlaylistItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  PlaylistItem copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? playlistId,
    _i1.UuidValue? trackId,
    int? position,
    DateTime? addedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlaylistItem',
      if (id != null) 'id': id?.toJson(),
      'playlistId': playlistId.toJson(),
      'trackId': trackId.toJson(),
      'position': position,
      'addedAt': addedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlaylistItem',
      if (id != null) 'id': id?.toJson(),
      'playlistId': playlistId.toJson(),
      'trackId': trackId.toJson(),
      'position': position,
      'addedAt': addedAt.toJson(),
    };
  }

  static PlaylistItemInclude include() {
    return PlaylistItemInclude._();
  }

  static PlaylistItemIncludeList includeList({
    _i1.WhereExpressionBuilder<PlaylistItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PlaylistItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PlaylistItemTable>? orderByList,
    PlaylistItemInclude? include,
  }) {
    return PlaylistItemIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlaylistItem.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(PlaylistItem.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlaylistItemImpl extends PlaylistItem {
  _PlaylistItemImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue playlistId,
    required _i1.UuidValue trackId,
    required int position,
    DateTime? addedAt,
  }) : super._(
         id: id,
         playlistId: playlistId,
         trackId: trackId,
         position: position,
         addedAt: addedAt,
       );

  /// Returns a shallow copy of this [PlaylistItem]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  PlaylistItem copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? playlistId,
    _i1.UuidValue? trackId,
    int? position,
    DateTime? addedAt,
  }) {
    return PlaylistItem(
      id: id is _i1.UuidValue? ? id : this.id,
      playlistId: playlistId ?? this.playlistId,
      trackId: trackId ?? this.trackId,
      position: position ?? this.position,
      addedAt: addedAt ?? this.addedAt,
    );
  }
}

class PlaylistItemUpdateTable extends _i1.UpdateTable<PlaylistItemTable> {
  PlaylistItemUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> playlistId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.playlistId,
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

  _i1.ColumnValue<DateTime, DateTime> addedAt(DateTime value) =>
      _i1.ColumnValue(
        table.addedAt,
        value,
      );
}

class PlaylistItemTable extends _i1.Table<_i1.UuidValue?> {
  PlaylistItemTable({super.tableRelation})
    : super(tableName: 'playlist_items') {
    updateTable = PlaylistItemUpdateTable(this);
    playlistId = _i1.ColumnUuid(
      'playlistId',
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
    addedAt = _i1.ColumnDateTime(
      'addedAt',
      this,
      hasDefault: true,
    );
  }

  late final PlaylistItemUpdateTable updateTable;

  late final _i1.ColumnUuid playlistId;

  late final _i1.ColumnUuid trackId;

  late final _i1.ColumnInt position;

  late final _i1.ColumnDateTime addedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    playlistId,
    trackId,
    position,
    addedAt,
  ];
}

class PlaylistItemInclude extends _i1.IncludeObject {
  PlaylistItemInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => PlaylistItem.t;
}

class PlaylistItemIncludeList extends _i1.IncludeList {
  PlaylistItemIncludeList._({
    _i1.WhereExpressionBuilder<PlaylistItemTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlaylistItem.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => PlaylistItem.t;
}

class PlaylistItemRepository {
  const PlaylistItemRepository._();

  /// Returns a list of [PlaylistItem]s matching the given query parameters.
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
  Future<List<PlaylistItem>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PlaylistItemTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PlaylistItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PlaylistItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlaylistItem>(
      where: where?.call(PlaylistItem.t),
      orderBy: orderBy?.call(PlaylistItem.t),
      orderByList: orderByList?.call(PlaylistItem.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [PlaylistItem] matching the given query parameters.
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
  Future<PlaylistItem?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PlaylistItemTable>? where,
    int? offset,
    _i1.OrderByBuilder<PlaylistItemTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<PlaylistItemTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlaylistItem>(
      where: where?.call(PlaylistItem.t),
      orderBy: orderBy?.call(PlaylistItem.t),
      orderByList: orderByList?.call(PlaylistItem.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlaylistItem] by its [id] or null if no such row exists.
  Future<PlaylistItem?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlaylistItem>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlaylistItem]s in the list and returns the inserted rows.
  ///
  /// The returned [PlaylistItem]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<PlaylistItem>> insert(
    _i1.DatabaseSession session,
    List<PlaylistItem> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<PlaylistItem>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [PlaylistItem] and returns the inserted row.
  ///
  /// The returned [PlaylistItem] will have its `id` field set.
  Future<PlaylistItem> insertRow(
    _i1.DatabaseSession session,
    PlaylistItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlaylistItem>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [PlaylistItem]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<PlaylistItem>> update(
    _i1.DatabaseSession session,
    List<PlaylistItem> rows, {
    _i1.ColumnSelections<PlaylistItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<PlaylistItem>(
      rows,
      columns: columns?.call(PlaylistItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlaylistItem]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlaylistItem> updateRow(
    _i1.DatabaseSession session,
    PlaylistItem row, {
    _i1.ColumnSelections<PlaylistItemTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlaylistItem>(
      row,
      columns: columns?.call(PlaylistItem.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlaylistItem] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlaylistItem?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<PlaylistItemUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<PlaylistItem>(
      id,
      columnValues: columnValues(PlaylistItem.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlaylistItem]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<PlaylistItem>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<PlaylistItemUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<PlaylistItemTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<PlaylistItemTable>? orderBy,
    _i1.OrderByListBuilder<PlaylistItemTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<PlaylistItem>(
      columnValues: columnValues(PlaylistItem.t.updateTable),
      where: where(PlaylistItem.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlaylistItem.t),
      orderByList: orderByList?.call(PlaylistItem.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [PlaylistItem]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<PlaylistItem>> delete(
    _i1.DatabaseSession session,
    List<PlaylistItem> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<PlaylistItem>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [PlaylistItem].
  Future<PlaylistItem> deleteRow(
    _i1.DatabaseSession session,
    PlaylistItem row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlaylistItem>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<PlaylistItem>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PlaylistItemTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<PlaylistItem>(
      where: where(PlaylistItem.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<PlaylistItemTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<PlaylistItem>(
      where: where?.call(PlaylistItem.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlaylistItem] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<PlaylistItemTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlaylistItem>(
      where: where(PlaylistItem.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
