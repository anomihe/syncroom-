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
import 'enums/room_status.dart' as _i2;
import 'enums/room_type.dart' as _i3;
import 'values/room_permissions.dart' as _i4;
import 'enums/price_tier.dart' as _i5;
import 'package:syncroom_server/src/generated/protocol.dart' as _i6;

abstract class Room
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  Room._({
    this.id,
    required this.name,
    this.description,
    this.coverImageUrl,
    required this.hostId,
    required this.status,
    required this.type,
    int? maxListeners,
    DateTime? createdAt,
    this.endedAt,
    this.scheduledAt,
    required this.defaultPermissions,
    this.lastPlayedTrackId,
    this.lastPlayedPositionMs,
    bool? isPaidRoom,
    this.priceTier,
    this.entryPriceKobo,
    this.paystackPlanCode,
    required this.inviteCode,
  }) : maxListeners = maxListeners ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       isPaidRoom = isPaidRoom ?? false;

  factory Room({
    _i1.UuidValue? id,
    required String name,
    String? description,
    String? coverImageUrl,
    required _i1.UuidValue hostId,
    required _i2.RoomStatus status,
    required _i3.RoomType type,
    int? maxListeners,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? scheduledAt,
    required _i4.RoomPermissions defaultPermissions,
    _i1.UuidValue? lastPlayedTrackId,
    double? lastPlayedPositionMs,
    bool? isPaidRoom,
    _i5.PriceTier? priceTier,
    int? entryPriceKobo,
    String? paystackPlanCode,
    required String inviteCode,
  }) = _RoomImpl;

  factory Room.fromJson(Map<String, dynamic> jsonSerialization) {
    return Room(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String?,
      coverImageUrl: jsonSerialization['coverImageUrl'] as String?,
      hostId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['hostId']),
      status: _i2.RoomStatus.fromJson((jsonSerialization['status'] as String)),
      type: _i3.RoomType.fromJson((jsonSerialization['type'] as String)),
      maxListeners: jsonSerialization['maxListeners'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      scheduledAt: jsonSerialization['scheduledAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['scheduledAt'],
            ),
      defaultPermissions: _i6.Protocol().deserialize<_i4.RoomPermissions>(
        jsonSerialization['defaultPermissions'],
      ),
      lastPlayedTrackId: jsonSerialization['lastPlayedTrackId'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(
              jsonSerialization['lastPlayedTrackId'],
            ),
      lastPlayedPositionMs: (jsonSerialization['lastPlayedPositionMs'] as num?)
          ?.toDouble(),
      isPaidRoom: jsonSerialization['isPaidRoom'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isPaidRoom']),
      priceTier: jsonSerialization['priceTier'] == null
          ? null
          : _i5.PriceTier.fromJson((jsonSerialization['priceTier'] as String)),
      entryPriceKobo: jsonSerialization['entryPriceKobo'] as int?,
      paystackPlanCode: jsonSerialization['paystackPlanCode'] as String?,
      inviteCode: jsonSerialization['inviteCode'] as String,
    );
  }

  static final t = RoomTable();

  static const db = RoomRepository._();

  @override
  _i1.UuidValue? id;

  String name;

  String? description;

  String? coverImageUrl;

  _i1.UuidValue hostId;

  _i2.RoomStatus status;

  _i3.RoomType type;

  int maxListeners;

  DateTime createdAt;

  DateTime? endedAt;

  DateTime? scheduledAt;

  _i4.RoomPermissions defaultPermissions;

  _i1.UuidValue? lastPlayedTrackId;

  double? lastPlayedPositionMs;

  /// Paid room fields — provisioned, inactive until PAYMENTS_ENABLED=true.
  bool isPaidRoom;

  _i5.PriceTier? priceTier;

  int? entryPriceKobo;

  String? paystackPlanCode;

  /// Short shareable code, e.g. "SYNC-A7X2".
  String inviteCode;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Room copyWith({
    _i1.UuidValue? id,
    String? name,
    String? description,
    String? coverImageUrl,
    _i1.UuidValue? hostId,
    _i2.RoomStatus? status,
    _i3.RoomType? type,
    int? maxListeners,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? scheduledAt,
    _i4.RoomPermissions? defaultPermissions,
    _i1.UuidValue? lastPlayedTrackId,
    double? lastPlayedPositionMs,
    bool? isPaidRoom,
    _i5.PriceTier? priceTier,
    int? entryPriceKobo,
    String? paystackPlanCode,
    String? inviteCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'coverImageUrl': coverImageUrl,
      'hostId': hostId.toJson(),
      'status': status.toJson(),
      'type': type.toJson(),
      'maxListeners': maxListeners,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      'defaultPermissions': defaultPermissions.toJson(),
      if (lastPlayedTrackId != null)
        'lastPlayedTrackId': lastPlayedTrackId?.toJson(),
      if (lastPlayedPositionMs != null)
        'lastPlayedPositionMs': lastPlayedPositionMs,
      'isPaidRoom': isPaidRoom,
      if (priceTier != null) 'priceTier': priceTier?.toJson(),
      if (entryPriceKobo != null) 'entryPriceKobo': entryPriceKobo,
      if (paystackPlanCode != null) 'paystackPlanCode': paystackPlanCode,
      'inviteCode': inviteCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Room',
      if (id != null) 'id': id?.toJson(),
      'name': name,
      if (description != null) 'description': description,
      if (coverImageUrl != null) 'coverImageUrl': coverImageUrl,
      'hostId': hostId.toJson(),
      'status': status.toJson(),
      'type': type.toJson(),
      'maxListeners': maxListeners,
      'createdAt': createdAt.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      if (scheduledAt != null) 'scheduledAt': scheduledAt?.toJson(),
      'defaultPermissions': defaultPermissions.toJsonForProtocol(),
      if (lastPlayedTrackId != null)
        'lastPlayedTrackId': lastPlayedTrackId?.toJson(),
      if (lastPlayedPositionMs != null)
        'lastPlayedPositionMs': lastPlayedPositionMs,
      'isPaidRoom': isPaidRoom,
      if (priceTier != null) 'priceTier': priceTier?.toJson(),
      if (entryPriceKobo != null) 'entryPriceKobo': entryPriceKobo,
      if (paystackPlanCode != null) 'paystackPlanCode': paystackPlanCode,
      'inviteCode': inviteCode,
    };
  }

  static RoomInclude include() {
    return RoomInclude._();
  }

  static RoomIncludeList includeList({
    _i1.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomTable>? orderByList,
    RoomInclude? include,
  }) {
    return RoomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Room.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Room.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomImpl extends Room {
  _RoomImpl({
    _i1.UuidValue? id,
    required String name,
    String? description,
    String? coverImageUrl,
    required _i1.UuidValue hostId,
    required _i2.RoomStatus status,
    required _i3.RoomType type,
    int? maxListeners,
    DateTime? createdAt,
    DateTime? endedAt,
    DateTime? scheduledAt,
    required _i4.RoomPermissions defaultPermissions,
    _i1.UuidValue? lastPlayedTrackId,
    double? lastPlayedPositionMs,
    bool? isPaidRoom,
    _i5.PriceTier? priceTier,
    int? entryPriceKobo,
    String? paystackPlanCode,
    required String inviteCode,
  }) : super._(
         id: id,
         name: name,
         description: description,
         coverImageUrl: coverImageUrl,
         hostId: hostId,
         status: status,
         type: type,
         maxListeners: maxListeners,
         createdAt: createdAt,
         endedAt: endedAt,
         scheduledAt: scheduledAt,
         defaultPermissions: defaultPermissions,
         lastPlayedTrackId: lastPlayedTrackId,
         lastPlayedPositionMs: lastPlayedPositionMs,
         isPaidRoom: isPaidRoom,
         priceTier: priceTier,
         entryPriceKobo: entryPriceKobo,
         paystackPlanCode: paystackPlanCode,
         inviteCode: inviteCode,
       );

  /// Returns a shallow copy of this [Room]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Room copyWith({
    Object? id = _Undefined,
    String? name,
    Object? description = _Undefined,
    Object? coverImageUrl = _Undefined,
    _i1.UuidValue? hostId,
    _i2.RoomStatus? status,
    _i3.RoomType? type,
    int? maxListeners,
    DateTime? createdAt,
    Object? endedAt = _Undefined,
    Object? scheduledAt = _Undefined,
    _i4.RoomPermissions? defaultPermissions,
    Object? lastPlayedTrackId = _Undefined,
    Object? lastPlayedPositionMs = _Undefined,
    bool? isPaidRoom,
    Object? priceTier = _Undefined,
    Object? entryPriceKobo = _Undefined,
    Object? paystackPlanCode = _Undefined,
    String? inviteCode,
  }) {
    return Room(
      id: id is _i1.UuidValue? ? id : this.id,
      name: name ?? this.name,
      description: description is String? ? description : this.description,
      coverImageUrl: coverImageUrl is String?
          ? coverImageUrl
          : this.coverImageUrl,
      hostId: hostId ?? this.hostId,
      status: status ?? this.status,
      type: type ?? this.type,
      maxListeners: maxListeners ?? this.maxListeners,
      createdAt: createdAt ?? this.createdAt,
      endedAt: endedAt is DateTime? ? endedAt : this.endedAt,
      scheduledAt: scheduledAt is DateTime? ? scheduledAt : this.scheduledAt,
      defaultPermissions:
          defaultPermissions ?? this.defaultPermissions.copyWith(),
      lastPlayedTrackId: lastPlayedTrackId is _i1.UuidValue?
          ? lastPlayedTrackId
          : this.lastPlayedTrackId,
      lastPlayedPositionMs: lastPlayedPositionMs is double?
          ? lastPlayedPositionMs
          : this.lastPlayedPositionMs,
      isPaidRoom: isPaidRoom ?? this.isPaidRoom,
      priceTier: priceTier is _i5.PriceTier? ? priceTier : this.priceTier,
      entryPriceKobo: entryPriceKobo is int?
          ? entryPriceKobo
          : this.entryPriceKobo,
      paystackPlanCode: paystackPlanCode is String?
          ? paystackPlanCode
          : this.paystackPlanCode,
      inviteCode: inviteCode ?? this.inviteCode,
    );
  }
}

class RoomUpdateTable extends _i1.UpdateTable<RoomTable> {
  RoomUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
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

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> hostId(_i1.UuidValue value) =>
      _i1.ColumnValue(
        table.hostId,
        value,
      );

  _i1.ColumnValue<_i2.RoomStatus, _i2.RoomStatus> status(
    _i2.RoomStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<_i3.RoomType, _i3.RoomType> type(_i3.RoomType value) =>
      _i1.ColumnValue(
        table.type,
        value,
      );

  _i1.ColumnValue<int, int> maxListeners(int value) => _i1.ColumnValue(
    table.maxListeners,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.endedAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> scheduledAt(DateTime? value) =>
      _i1.ColumnValue(
        table.scheduledAt,
        value,
      );

  _i1.ColumnValue<_i4.RoomPermissions, _i4.RoomPermissions> defaultPermissions(
    _i4.RoomPermissions value,
  ) => _i1.ColumnValue(
    table.defaultPermissions,
    value,
  );

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> lastPlayedTrackId(
    _i1.UuidValue? value,
  ) => _i1.ColumnValue(
    table.lastPlayedTrackId,
    value,
  );

  _i1.ColumnValue<double, double> lastPlayedPositionMs(double? value) =>
      _i1.ColumnValue(
        table.lastPlayedPositionMs,
        value,
      );

  _i1.ColumnValue<bool, bool> isPaidRoom(bool value) => _i1.ColumnValue(
    table.isPaidRoom,
    value,
  );

  _i1.ColumnValue<_i5.PriceTier, _i5.PriceTier> priceTier(
    _i5.PriceTier? value,
  ) => _i1.ColumnValue(
    table.priceTier,
    value,
  );

  _i1.ColumnValue<int, int> entryPriceKobo(int? value) => _i1.ColumnValue(
    table.entryPriceKobo,
    value,
  );

  _i1.ColumnValue<String, String> paystackPlanCode(String? value) =>
      _i1.ColumnValue(
        table.paystackPlanCode,
        value,
      );

  _i1.ColumnValue<String, String> inviteCode(String value) => _i1.ColumnValue(
    table.inviteCode,
    value,
  );
}

class RoomTable extends _i1.Table<_i1.UuidValue?> {
  RoomTable({super.tableRelation}) : super(tableName: 'rooms') {
    updateTable = RoomUpdateTable(this);
    name = _i1.ColumnString(
      'name',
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
    hostId = _i1.ColumnUuid(
      'hostId',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    type = _i1.ColumnEnum(
      'type',
      this,
      _i1.EnumSerialization.byName,
    );
    maxListeners = _i1.ColumnInt(
      'maxListeners',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    endedAt = _i1.ColumnDateTime(
      'endedAt',
      this,
    );
    scheduledAt = _i1.ColumnDateTime(
      'scheduledAt',
      this,
    );
    defaultPermissions = _i1.ColumnSerializable<_i4.RoomPermissions>(
      'defaultPermissions',
      this,
    );
    lastPlayedTrackId = _i1.ColumnUuid(
      'lastPlayedTrackId',
      this,
    );
    lastPlayedPositionMs = _i1.ColumnDouble(
      'lastPlayedPositionMs',
      this,
    );
    isPaidRoom = _i1.ColumnBool(
      'isPaidRoom',
      this,
    );
    priceTier = _i1.ColumnEnum(
      'priceTier',
      this,
      _i1.EnumSerialization.byName,
    );
    entryPriceKobo = _i1.ColumnInt(
      'entryPriceKobo',
      this,
    );
    paystackPlanCode = _i1.ColumnString(
      'paystackPlanCode',
      this,
    );
    inviteCode = _i1.ColumnString(
      'inviteCode',
      this,
    );
  }

  late final RoomUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnString description;

  late final _i1.ColumnString coverImageUrl;

  late final _i1.ColumnUuid hostId;

  late final _i1.ColumnEnum<_i2.RoomStatus> status;

  late final _i1.ColumnEnum<_i3.RoomType> type;

  late final _i1.ColumnInt maxListeners;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime endedAt;

  late final _i1.ColumnDateTime scheduledAt;

  late final _i1.ColumnSerializable<_i4.RoomPermissions> defaultPermissions;

  late final _i1.ColumnUuid lastPlayedTrackId;

  late final _i1.ColumnDouble lastPlayedPositionMs;

  /// Paid room fields — provisioned, inactive until PAYMENTS_ENABLED=true.
  late final _i1.ColumnBool isPaidRoom;

  late final _i1.ColumnEnum<_i5.PriceTier> priceTier;

  late final _i1.ColumnInt entryPriceKobo;

  late final _i1.ColumnString paystackPlanCode;

  /// Short shareable code, e.g. "SYNC-A7X2".
  late final _i1.ColumnString inviteCode;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    description,
    coverImageUrl,
    hostId,
    status,
    type,
    maxListeners,
    createdAt,
    endedAt,
    scheduledAt,
    defaultPermissions,
    lastPlayedTrackId,
    lastPlayedPositionMs,
    isPaidRoom,
    priceTier,
    entryPriceKobo,
    paystackPlanCode,
    inviteCode,
  ];
}

class RoomInclude extends _i1.IncludeObject {
  RoomInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => Room.t;
}

class RoomIncludeList extends _i1.IncludeList {
  RoomIncludeList._({
    _i1.WhereExpressionBuilder<RoomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Room.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => Room.t;
}

class RoomRepository {
  const RoomRepository._();

  /// Returns a list of [Room]s matching the given query parameters.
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
  Future<List<Room>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Room>(
      where: where?.call(Room.t),
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Room] matching the given query parameters.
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
  Future<Room?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomTable>? where,
    int? offset,
    _i1.OrderByBuilder<RoomTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Room>(
      where: where?.call(Room.t),
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Room] by its [id] or null if no such row exists.
  Future<Room?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Room>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Room]s in the list and returns the inserted rows.
  ///
  /// The returned [Room]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Room>> insert(
    _i1.DatabaseSession session,
    List<Room> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Room>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Room] and returns the inserted row.
  ///
  /// The returned [Room] will have its `id` field set.
  Future<Room> insertRow(
    _i1.DatabaseSession session,
    Room row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Room>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Room]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Room>> update(
    _i1.DatabaseSession session,
    List<Room> rows, {
    _i1.ColumnSelections<RoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Room>(
      rows,
      columns: columns?.call(Room.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Room]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Room> updateRow(
    _i1.DatabaseSession session,
    Room row, {
    _i1.ColumnSelections<RoomTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Room>(
      row,
      columns: columns?.call(Room.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Room] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Room?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<RoomUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Room>(
      id,
      columnValues: columnValues(Room.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Room]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Room>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RoomUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RoomTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomTable>? orderBy,
    _i1.OrderByListBuilder<RoomTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Room>(
      columnValues: columnValues(Room.t.updateTable),
      where: where(Room.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Room.t),
      orderByList: orderByList?.call(Room.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Room]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Room>> delete(
    _i1.DatabaseSession session,
    List<Room> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Room>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Room].
  Future<Room> deleteRow(
    _i1.DatabaseSession session,
    Room row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Room>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Room>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RoomTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Room>(
      where: where(Room.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Room>(
      where: where?.call(Room.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Room] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RoomTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Room>(
      where: where(Room.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
