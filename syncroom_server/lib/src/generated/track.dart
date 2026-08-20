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
import 'enums/track_source.dart' as _i2;

/// [streamUrl] is only permanent for podcast/upload sources. YouTube stream
/// URLs expire (~6h) and are resolved fresh at play time — never persisted.
abstract class Track
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  Track._({
    this.id,
    required this.source,
    required this.sourceId,
    required this.title,
    this.artist,
    this.albumArt,
    required this.durationMs,
    this.streamUrl,
    DateTime? addedAt,
    required this.addedByUserId,
    this.bpm,
  }) : addedAt = addedAt ?? DateTime.now();

  factory Track({
    _i1.UuidValue? id,
    required _i2.TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    required int durationMs,
    String? streamUrl,
    DateTime? addedAt,
    required _i1.UuidValue addedByUserId,
    double? bpm,
  }) = _TrackImpl;

  factory Track.fromJson(Map<String, dynamic> jsonSerialization) {
    return Track(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      source: _i2.TrackSource.fromJson((jsonSerialization['source'] as String)),
      sourceId: jsonSerialization['sourceId'] as String,
      title: jsonSerialization['title'] as String,
      artist: jsonSerialization['artist'] as String?,
      albumArt: jsonSerialization['albumArt'] as String?,
      durationMs: jsonSerialization['durationMs'] as int,
      streamUrl: jsonSerialization['streamUrl'] as String?,
      addedAt: jsonSerialization['addedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['addedAt']),
      addedByUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['addedByUserId'],
      ),
      bpm: (jsonSerialization['bpm'] as num?)?.toDouble(),
    );
  }

  static final t = TrackTable();

  static const db = TrackRepository._();

  @override
  _i1.UuidValue? id;

  _i2.TrackSource source;

  String sourceId;

  String title;

  String? artist;

  String? albumArt;

  int durationMs;

  String? streamUrl;

  DateTime addedAt;

  _i1.UuidValue addedByUserId;

  double? bpm;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Track]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Track copyWith({
    _i1.UuidValue? id,
    _i2.TrackSource? source,
    String? sourceId,
    String? title,
    String? artist,
    String? albumArt,
    int? durationMs,
    String? streamUrl,
    DateTime? addedAt,
    _i1.UuidValue? addedByUserId,
    double? bpm,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Track',
      if (id != null) 'id': id?.toJson(),
      'source': source.toJson(),
      'sourceId': sourceId,
      'title': title,
      if (artist != null) 'artist': artist,
      if (albumArt != null) 'albumArt': albumArt,
      'durationMs': durationMs,
      if (streamUrl != null) 'streamUrl': streamUrl,
      'addedAt': addedAt.toJson(),
      'addedByUserId': addedByUserId.toJson(),
      if (bpm != null) 'bpm': bpm,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Track',
      if (id != null) 'id': id?.toJson(),
      'source': source.toJson(),
      'sourceId': sourceId,
      'title': title,
      if (artist != null) 'artist': artist,
      if (albumArt != null) 'albumArt': albumArt,
      'durationMs': durationMs,
      if (streamUrl != null) 'streamUrl': streamUrl,
      'addedAt': addedAt.toJson(),
      'addedByUserId': addedByUserId.toJson(),
      if (bpm != null) 'bpm': bpm,
    };
  }

  static TrackInclude include() {
    return TrackInclude._();
  }

  static TrackIncludeList includeList({
    _i1.WhereExpressionBuilder<TrackTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TrackTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TrackTable>? orderByList,
    TrackInclude? include,
  }) {
    return TrackIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Track.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Track.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrackImpl extends Track {
  _TrackImpl({
    _i1.UuidValue? id,
    required _i2.TrackSource source,
    required String sourceId,
    required String title,
    String? artist,
    String? albumArt,
    required int durationMs,
    String? streamUrl,
    DateTime? addedAt,
    required _i1.UuidValue addedByUserId,
    double? bpm,
  }) : super._(
         id: id,
         source: source,
         sourceId: sourceId,
         title: title,
         artist: artist,
         albumArt: albumArt,
         durationMs: durationMs,
         streamUrl: streamUrl,
         addedAt: addedAt,
         addedByUserId: addedByUserId,
         bpm: bpm,
       );

  /// Returns a shallow copy of this [Track]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Track copyWith({
    Object? id = _Undefined,
    _i2.TrackSource? source,
    String? sourceId,
    String? title,
    Object? artist = _Undefined,
    Object? albumArt = _Undefined,
    int? durationMs,
    Object? streamUrl = _Undefined,
    DateTime? addedAt,
    _i1.UuidValue? addedByUserId,
    Object? bpm = _Undefined,
  }) {
    return Track(
      id: id is _i1.UuidValue? ? id : this.id,
      source: source ?? this.source,
      sourceId: sourceId ?? this.sourceId,
      title: title ?? this.title,
      artist: artist is String? ? artist : this.artist,
      albumArt: albumArt is String? ? albumArt : this.albumArt,
      durationMs: durationMs ?? this.durationMs,
      streamUrl: streamUrl is String? ? streamUrl : this.streamUrl,
      addedAt: addedAt ?? this.addedAt,
      addedByUserId: addedByUserId ?? this.addedByUserId,
      bpm: bpm is double? ? bpm : this.bpm,
    );
  }
}

class TrackUpdateTable extends _i1.UpdateTable<TrackTable> {
  TrackUpdateTable(super.table);

  _i1.ColumnValue<_i2.TrackSource, _i2.TrackSource> source(
    _i2.TrackSource value,
  ) => _i1.ColumnValue(
    table.source,
    value,
  );

  _i1.ColumnValue<String, String> sourceId(String value) => _i1.ColumnValue(
    table.sourceId,
    value,
  );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> artist(String? value) => _i1.ColumnValue(
    table.artist,
    value,
  );

  _i1.ColumnValue<String, String> albumArt(String? value) => _i1.ColumnValue(
    table.albumArt,
    value,
  );

  _i1.ColumnValue<int, int> durationMs(int value) => _i1.ColumnValue(
    table.durationMs,
    value,
  );

  _i1.ColumnValue<String, String> streamUrl(String? value) => _i1.ColumnValue(
    table.streamUrl,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> addedAt(DateTime value) =>
      _i1.ColumnValue(
        table.addedAt,
        value,
      );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> addedByUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.addedByUserId,
    value,
  );

  _i1.ColumnValue<double, double> bpm(double? value) => _i1.ColumnValue(
    table.bpm,
    value,
  );
}

class TrackTable extends _i1.Table<_i1.UuidValue?> {
  TrackTable({super.tableRelation}) : super(tableName: 'tracks') {
    updateTable = TrackUpdateTable(this);
    source = _i1.ColumnEnum(
      'source',
      this,
      _i1.EnumSerialization.byName,
    );
    sourceId = _i1.ColumnString(
      'sourceId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    artist = _i1.ColumnString(
      'artist',
      this,
    );
    albumArt = _i1.ColumnString(
      'albumArt',
      this,
    );
    durationMs = _i1.ColumnInt(
      'durationMs',
      this,
    );
    streamUrl = _i1.ColumnString(
      'streamUrl',
      this,
    );
    addedAt = _i1.ColumnDateTime(
      'addedAt',
      this,
      hasDefault: true,
    );
    addedByUserId = _i1.ColumnUuid(
      'addedByUserId',
      this,
    );
    bpm = _i1.ColumnDouble(
      'bpm',
      this,
    );
  }

  late final TrackUpdateTable updateTable;

  late final _i1.ColumnEnum<_i2.TrackSource> source;

  late final _i1.ColumnString sourceId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString artist;

  late final _i1.ColumnString albumArt;

  late final _i1.ColumnInt durationMs;

  late final _i1.ColumnString streamUrl;

  late final _i1.ColumnDateTime addedAt;

  late final _i1.ColumnUuid addedByUserId;

  late final _i1.ColumnDouble bpm;

  @override
  List<_i1.Column> get columns => [
    id,
    source,
    sourceId,
    title,
    artist,
    albumArt,
    durationMs,
    streamUrl,
    addedAt,
    addedByUserId,
    bpm,
  ];
}

class TrackInclude extends _i1.IncludeObject {
  TrackInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => Track.t;
}

class TrackIncludeList extends _i1.IncludeList {
  TrackIncludeList._({
    _i1.WhereExpressionBuilder<TrackTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Track.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => Track.t;
}

class TrackRepository {
  const TrackRepository._();

  /// Returns a list of [Track]s matching the given query parameters.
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
  Future<List<Track>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TrackTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TrackTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TrackTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Track>(
      where: where?.call(Track.t),
      orderBy: orderBy?.call(Track.t),
      orderByList: orderByList?.call(Track.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Track] matching the given query parameters.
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
  Future<Track?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TrackTable>? where,
    int? offset,
    _i1.OrderByBuilder<TrackTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TrackTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Track>(
      where: where?.call(Track.t),
      orderBy: orderBy?.call(Track.t),
      orderByList: orderByList?.call(Track.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Track] by its [id] or null if no such row exists.
  Future<Track?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Track>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Track]s in the list and returns the inserted rows.
  ///
  /// The returned [Track]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Track>> insert(
    _i1.DatabaseSession session,
    List<Track> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Track>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Track] and returns the inserted row.
  ///
  /// The returned [Track] will have its `id` field set.
  Future<Track> insertRow(
    _i1.DatabaseSession session,
    Track row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Track>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Track]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Track>> update(
    _i1.DatabaseSession session,
    List<Track> rows, {
    _i1.ColumnSelections<TrackTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Track>(
      rows,
      columns: columns?.call(Track.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Track]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Track> updateRow(
    _i1.DatabaseSession session,
    Track row, {
    _i1.ColumnSelections<TrackTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Track>(
      row,
      columns: columns?.call(Track.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Track] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Track?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<TrackUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Track>(
      id,
      columnValues: columnValues(Track.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Track]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Track>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TrackUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TrackTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TrackTable>? orderBy,
    _i1.OrderByListBuilder<TrackTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Track>(
      columnValues: columnValues(Track.t.updateTable),
      where: where(Track.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Track.t),
      orderByList: orderByList?.call(Track.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Track]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Track>> delete(
    _i1.DatabaseSession session,
    List<Track> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Track>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Track].
  Future<Track> deleteRow(
    _i1.DatabaseSession session,
    Track row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Track>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Track>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TrackTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Track>(
      where: where(Track.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TrackTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Track>(
      where: where?.call(Track.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Track] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TrackTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Track>(
      where: where(Track.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
