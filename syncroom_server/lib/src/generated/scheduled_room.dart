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
import 'enums/price_tier.dart' as _i2;
import 'package:syncroom_server/src/generated/protocol.dart' as _i3;

abstract class ScheduledRoom
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  ScheduledRoom._({
    this.id,
    required this.hostId,
    required this.title,
    this.description,
    this.coverImageUrl,
    required this.scheduledAt,
    this.preloadedPlaylistId,
    bool? isPaid,
    this.priceTier,
    int? rsvpCount,
    required this.rsvpUserIds,
  }) : isPaid = isPaid ?? false,
       rsvpCount = rsvpCount ?? 0;

  factory ScheduledRoom({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required String title,
    String? description,
    String? coverImageUrl,
    required DateTime scheduledAt,
    _i1.UuidValue? preloadedPlaylistId,
    bool? isPaid,
    _i2.PriceTier? priceTier,
    int? rsvpCount,
    required List<String> rsvpUserIds,
  }) = _ScheduledRoomImpl;

  factory ScheduledRoom.fromJson(Map<String, dynamic> jsonSerialization) {
    return ScheduledRoom(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      hostId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['hostId']),
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String?,
      coverImageUrl: jsonSerialization['coverImageUrl'] as String?,
      scheduledAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      preloadedPlaylistId: jsonSerialization['preloadedPlaylistId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['preloadedPlaylistId'],
            ),
      isPaid: jsonSerialization['isPaid'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isPaid']),
      priceTier: jsonSerialization['priceTier'] == null
          ? null
          : _i2.PriceTier.fromJson((jsonSerialization['priceTier'] as String)),
      rsvpCount: jsonSerialization['rsvpCount'] as int?,
      rsvpUserIds: _i3.Protocol().deserialize<List<String>>(
        jsonSerialization['rsvpUserIds'],
      ),
    );
  }

  static final t = ScheduledRoomTable();

  static const db = ScheduledRoomRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue hostId;

  String title;

  String? description;

  String? coverImageUrl;

  DateTime scheduledAt;

  _i1.UuidValue? preloadedPlaylistId;

  bool isPaid;

  _i2.PriceTier? priceTier;

  int rsvpCount;

  List<String> rsvpUserIds;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [ScheduledRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ScheduledRoom copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? hostId,
    String? title,
    String? description,
    String? coverImageUrl,
    DateTime? scheduledAt,
    _i1.UuidValue? preloadedPlaylistId,
    bool? isPaid,
    _i2.PriceTier? priceTier,
    int? rsvpCount,
    List<String>? rsvpUserIds,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ScheduledRoom',
      if (id != null) 'id': id?.toJson(),
      'hostId': hostId.toJson(),
      'title': title,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'coverImageUrl': coverImageUrl,
      'scheduledAt': scheduledAt.toJson(),
      if (preloadedPlaylistId != null)
        'preloadedPlaylistId': preloadedPlaylistId?.toJson(),
      'isPaid': isPaid,
      if (priceTier != null) 'priceTier': priceTier?.toJson(),
      'rsvpCount': rsvpCount,
      'rsvpUserIds': rsvpUserIds.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ScheduledRoom',
      if (id != null) 'id': id?.toJson(),
      'hostId': hostId.toJson(),
      'title': title,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'coverImageUrl': coverImageUrl,
      'scheduledAt': scheduledAt.toJson(),
      if (preloadedPlaylistId != null)
        'preloadedPlaylistId': preloadedPlaylistId?.toJson(),
      'isPaid': isPaid,
      if (priceTier != null) 'priceTier': priceTier?.toJson(),
      'rsvpCount': rsvpCount,
      'rsvpUserIds': rsvpUserIds.toJson(),
    };
  }

  static ScheduledRoomInclude include() {
    return ScheduledRoomInclude._();
  }

  static ScheduledRoomIncludeList includeList({
    _i1.WhereExpressionBuilder<ScheduledRoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ScheduledRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ScheduledRoomTable>? orderByList,
    ScheduledRoomInclude? include,
  }) {
    return ScheduledRoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScheduledRoom.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ScheduledRoom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ScheduledRoomImpl extends ScheduledRoom {
  _ScheduledRoomImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue hostId,
    required String title,
    String? description,
    String? coverImageUrl,
    required DateTime scheduledAt,
    _i1.UuidValue? preloadedPlaylistId,
    bool? isPaid,
    _i2.PriceTier? priceTier,
    int? rsvpCount,
    required List<String> rsvpUserIds,
  }) : super._(
         id: id,
         hostId: hostId,
         title: title,
         description: description,
         coverImageUrl: coverImageUrl,
         scheduledAt: scheduledAt,
         preloadedPlaylistId: preloadedPlaylistId,
         isPaid: isPaid,
         priceTier: priceTier,
         rsvpCount: rsvpCount,
         rsvpUserIds: rsvpUserIds,
       );

  /// Returns a shallow copy of this [ScheduledRoom]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ScheduledRoom copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? hostId,
    String? title,
    Object? description = _Undefined,
    Object? coverImageUrl = _Undefined,
    DateTime? scheduledAt,
    Object? preloadedPlaylistId = _Undefined,
    bool? isPaid,
    Object? priceTier = _Undefined,
    int? rsvpCount,
    List<String>? rsvpUserIds,
  }) {
    return ScheduledRoom(
      id: id is _i1.UuidValue? ? id : this.id,
      hostId: hostId ?? this.hostId,
      title: title ?? this.title,
      description: description is String? ? description : this.description,
      coverImageUrl: coverImageUrl is String?
          ? coverImageUrl
          : this.coverImageUrl,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      preloadedPlaylistId: preloadedPlaylistId is _i1.UuidValue?
          ? preloadedPlaylistId
          : this.preloadedPlaylistId,
      isPaid: isPaid ?? this.isPaid,
      priceTier: priceTier is _i2.PriceTier? ? priceTier : this.priceTier,
      rsvpCount: rsvpCount ?? this.rsvpCount,
      rsvpUserIds: rsvpUserIds ?? this.rsvpUserIds.map((e0) => e0).toList(),
    );
  }
}

class ScheduledRoomUpdateTable extends _i1.UpdateTable<ScheduledRoomTable> {
  ScheduledRoomUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> hostId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.hostId,
        value,
      );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> description(String? value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<String, String> coverImageUrl(String? value) =>
      _i1.ColumnValue(
        table.coverImageUrl,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> scheduledAt(DateTime value) =>
      _i1.ColumnValue(
        table.scheduledAt,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> preloadedPlaylistId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.preloadedPlaylistId,
    value,
  );

  _i1.ColumnValue<bool, bool> isPaid(bool value) => _i1.ColumnValue(
    table.isPaid,
    value,
  );

  _i1.ColumnValue<_i2.PriceTier, _i2.PriceTier> priceTier(
    _i2.PriceTier? value,
  ) => _i1.ColumnValue(
    table.priceTier,
    value,
  );

  _i1.ColumnValue<int, int> rsvpCount(int value) => _i1.ColumnValue(
    table.rsvpCount,
    value,
  );

  _i1.ColumnValue<List<String>, List<String>> rsvpUserIds(List<String> value) =>
      _i1.ColumnValue(
        table.rsvpUserIds,
        value,
      );
}

class ScheduledRoomTable extends _i1.Table<_i1.UuidValue?> {
  ScheduledRoomTable({super.tableRelation})
    : super(tableName: 'scheduled_rooms') {
    updateTable = ScheduledRoomUpdateTable(this);
    hostId = _i1.ColumnUuid(
      'hostId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    coverImageUrl = _i1.ColumnString(
      'coverImageUrl',
      this,
    );
    scheduledAt = _i1.ColumnDateTime(
      'scheduledAt',
      this,
    );
    preloadedPlaylistId = _i1.ColumnUuid(
      'preloadedPlaylistId',
      this,
    );
    isPaid = _i1.ColumnBool(
      'isPaid',
      this,
    );
    priceTier = _i1.ColumnEnum(
      'priceTier',
      this,
      _i1.EnumSerialization.byName,
    );
    rsvpCount = _i1.ColumnInt(
      'rsvpCount',
      this,
    );
    rsvpUserIds = _i1.ColumnSerializable<List<String>>(
      'rsvpUserIds',
      this,
    );
  }

  late final ScheduledRoomUpdateTable updateTable;

  late final _i1.ColumnUuid hostId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString description;

  late final _i1.ColumnString coverImageUrl;

  late final _i1.ColumnDateTime scheduledAt;

  late final _i1.ColumnUuid preloadedPlaylistId;

  late final _i1.ColumnBool isPaid;

  late final _i1.ColumnEnum<_i2.PriceTier> priceTier;

  late final _i1.ColumnInt rsvpCount;

  late final _i1.ColumnSerializable<List<String>> rsvpUserIds;

  @override
  List<_i1.Column> get columns => [
    id,
    hostId,
    title,
    description,
    coverImageUrl,
    scheduledAt,
    preloadedPlaylistId,
    isPaid,
    priceTier,
    rsvpCount,
    rsvpUserIds,
  ];
}

class ScheduledRoomInclude extends _i1.IncludeObject {
  ScheduledRoomInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => ScheduledRoom.t;
}

class ScheduledRoomIncludeList extends _i1.IncludeList {
  ScheduledRoomIncludeList._({
    _i1.WhereExpressionBuilder<ScheduledRoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ScheduledRoom.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => ScheduledRoom.t;
}

class ScheduledRoomRepository {
  const ScheduledRoomRepository._();

  /// Returns a list of [ScheduledRoom]s matching the given query parameters.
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
  Future<List<ScheduledRoom>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ScheduledRoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ScheduledRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ScheduledRoomTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ScheduledRoom>(
      where: where?.call(ScheduledRoom.t),
      orderBy: orderBy?.call(ScheduledRoom.t),
      orderByList: orderByList?.call(ScheduledRoom.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [ScheduledRoom] matching the given query parameters.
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
  Future<ScheduledRoom?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ScheduledRoomTable>? where,
    int? offset,
    _i1.OrderByBuilder<ScheduledRoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ScheduledRoomTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ScheduledRoom>(
      where: where?.call(ScheduledRoom.t),
      orderBy: orderBy?.call(ScheduledRoom.t),
      orderByList: orderByList?.call(ScheduledRoom.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ScheduledRoom] by its [id] or null if no such row exists.
  Future<ScheduledRoom?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ScheduledRoom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ScheduledRoom]s in the list and returns the inserted rows.
  ///
  /// The returned [ScheduledRoom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<ScheduledRoom>> insert(
    _i1.DatabaseSession session,
    List<ScheduledRoom> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<ScheduledRoom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [ScheduledRoom] and returns the inserted row.
  ///
  /// The returned [ScheduledRoom] will have its `id` field set.
  Future<ScheduledRoom> insertRow(
    _i1.DatabaseSession session,
    ScheduledRoom row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ScheduledRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ScheduledRoom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ScheduledRoom>> update(
    _i1.DatabaseSession session,
    List<ScheduledRoom> rows, {
    _i1.ColumnSelections<ScheduledRoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ScheduledRoom>(
      rows,
      columns: columns?.call(ScheduledRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ScheduledRoom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ScheduledRoom> updateRow(
    _i1.DatabaseSession session,
    ScheduledRoom row, {
    _i1.ColumnSelections<ScheduledRoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ScheduledRoom>(
      row,
      columns: columns?.call(ScheduledRoom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ScheduledRoom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ScheduledRoom?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<ScheduledRoomUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ScheduledRoom>(
      id,
      columnValues: columnValues(ScheduledRoom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ScheduledRoom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ScheduledRoom>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<ScheduledRoomUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ScheduledRoomTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ScheduledRoomTable>? orderBy,
    _i1.OrderByListBuilder<ScheduledRoomTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ScheduledRoom>(
      columnValues: columnValues(ScheduledRoom.t.updateTable),
      where: where(ScheduledRoom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ScheduledRoom.t),
      orderByList: orderByList?.call(ScheduledRoom.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ScheduledRoom]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ScheduledRoom>> delete(
    _i1.DatabaseSession session,
    List<ScheduledRoom> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ScheduledRoom>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ScheduledRoom].
  Future<ScheduledRoom> deleteRow(
    _i1.DatabaseSession session,
    ScheduledRoom row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ScheduledRoom>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ScheduledRoom>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ScheduledRoomTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ScheduledRoom>(
      where: where(ScheduledRoom.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<ScheduledRoomTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ScheduledRoom>(
      where: where?.call(ScheduledRoom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ScheduledRoom] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<ScheduledRoomTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ScheduledRoom>(
      where: where(ScheduledRoom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
