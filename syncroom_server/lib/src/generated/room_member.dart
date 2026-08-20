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
import 'enums/member_role.dart' as _i2;
import 'enums/member_presence_status.dart' as _i3;
import 'package:syncroom_server/src/generated/protocol.dart' as _i4;

/// One row per (room, user). Kept across disconnects with [presenceStatus]
/// tracking network state — see the network resilience spec (Section 13).
abstract class RoomMember
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  RoomMember._({
    this.id,
    required this.roomId,
    required this.userId,
    required this.role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    this.leftAt,
    bool? hasPaidEntry,
    this.overridePermissions,
    required this.presenceStatus,
    this.disconnectedAt,
    this.lastKnownPositionMs,
  }) : isMuted = isMuted ?? true,
       isDeafened = isDeafened ?? false,
       hasRaisedHand = hasRaisedHand ?? false,
       joinedAt = joinedAt ?? DateTime.now(),
       hasPaidEntry = hasPaidEntry ?? false;

  factory RoomMember({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.MemberRole role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    DateTime? leftAt,
    bool? hasPaidEntry,
    Map<String, bool>? overridePermissions,
    required _i3.MemberPresenceStatus presenceStatus,
    DateTime? disconnectedAt,
    double? lastKnownPositionMs,
  }) = _RoomMemberImpl;

  factory RoomMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomMember(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      role: _i2.MemberRole.fromJson((jsonSerialization['role'] as String)),
      isMuted: jsonSerialization['isMuted'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isMuted']),
      isDeafened: jsonSerialization['isDeafened'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isDeafened']),
      hasRaisedHand: jsonSerialization['hasRaisedHand'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasRaisedHand']),
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
      hasPaidEntry: jsonSerialization['hasPaidEntry'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['hasPaidEntry']),
      overridePermissions: jsonSerialization['overridePermissions'] == null
          ? null
          : _i4.Protocol().deserialize<Map<String, bool>>(
              jsonSerialization['overridePermissions'],
            ),
      presenceStatus: _i3.MemberPresenceStatus.fromJson(
        (jsonSerialization['presenceStatus'] as String),
      ),
      disconnectedAt: jsonSerialization['disconnectedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['disconnectedAt'],
            ),
      lastKnownPositionMs: (jsonSerialization['lastKnownPositionMs'] as num?)
          ?.toDouble(),
    );
  }

  static final t = RoomMemberTable();

  static const db = RoomMemberRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue userId;

  _i2.MemberRole role;

  bool isMuted;

  bool isDeafened;

  bool hasRaisedHand;

  DateTime joinedAt;

  DateTime? leftAt;

  bool hasPaidEntry;

  Map<String, bool>? overridePermissions;

  _i3.MemberPresenceStatus presenceStatus;

  DateTime? disconnectedAt;

  double? lastKnownPositionMs;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomMember copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.MemberRole? role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    DateTime? leftAt,
    bool? hasPaidEntry,
    Map<String, bool>? overridePermissions,
    _i3.MemberPresenceStatus? presenceStatus,
    DateTime? disconnectedAt,
    double? lastKnownPositionMs,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'role': role.toJson(),
      'isMuted': isMuted,
      'isDeafened': isDeafened,
      'hasRaisedHand': hasRaisedHand,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
      'hasPaidEntry': hasPaidEntry,
      if (overridePermissions != null)
        'overridePermissions': overridePermissions?.toJson(),
      'presenceStatus': presenceStatus.toJson(),
      if (disconnectedAt != null) 'disconnectedAt': disconnectedAt?.toJson(),
      if (lastKnownPositionMs != null)
        'lastKnownPositionMs': lastKnownPositionMs,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomMember',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'role': role.toJson(),
      'isMuted': isMuted,
      'isDeafened': isDeafened,
      'hasRaisedHand': hasRaisedHand,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
      'hasPaidEntry': hasPaidEntry,
      if (overridePermissions != null)
        'overridePermissions': overridePermissions?.toJson(),
      'presenceStatus': presenceStatus.toJson(),
      if (disconnectedAt != null) 'disconnectedAt': disconnectedAt?.toJson(),
      if (lastKnownPositionMs != null)
        'lastKnownPositionMs': lastKnownPositionMs,
    };
  }

  static RoomMemberInclude include() {
    return RoomMemberInclude._();
  }

  static RoomMemberIncludeList includeList({
    _i1.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomMemberTable>? orderByList,
    RoomMemberInclude? include,
  }) {
    return RoomMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomMember.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RoomMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomMemberImpl extends RoomMember {
  _RoomMemberImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required _i2.MemberRole role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    DateTime? leftAt,
    bool? hasPaidEntry,
    Map<String, bool>? overridePermissions,
    required _i3.MemberPresenceStatus presenceStatus,
    DateTime? disconnectedAt,
    double? lastKnownPositionMs,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         role: role,
         isMuted: isMuted,
         isDeafened: isDeafened,
         hasRaisedHand: hasRaisedHand,
         joinedAt: joinedAt,
         leftAt: leftAt,
         hasPaidEntry: hasPaidEntry,
         overridePermissions: overridePermissions,
         presenceStatus: presenceStatus,
         disconnectedAt: disconnectedAt,
         lastKnownPositionMs: lastKnownPositionMs,
       );

  /// Returns a shallow copy of this [RoomMember]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomMember copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    _i2.MemberRole? role,
    bool? isMuted,
    bool? isDeafened,
    bool? hasRaisedHand,
    DateTime? joinedAt,
    Object? leftAt = _Undefined,
    bool? hasPaidEntry,
    Object? overridePermissions = _Undefined,
    _i3.MemberPresenceStatus? presenceStatus,
    Object? disconnectedAt = _Undefined,
    Object? lastKnownPositionMs = _Undefined,
  }) {
    return RoomMember(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      isMuted: isMuted ?? this.isMuted,
      isDeafened: isDeafened ?? this.isDeafened,
      hasRaisedHand: hasRaisedHand ?? this.hasRaisedHand,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is DateTime? ? leftAt : this.leftAt,
      hasPaidEntry: hasPaidEntry ?? this.hasPaidEntry,
      overridePermissions: overridePermissions is Map<String, bool>?
          ? overridePermissions
          : this.overridePermissions?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      presenceStatus: presenceStatus ?? this.presenceStatus,
      disconnectedAt: disconnectedAt is DateTime?
          ? disconnectedAt
          : this.disconnectedAt,
      lastKnownPositionMs: lastKnownPositionMs is double?
          ? lastKnownPositionMs
          : this.lastKnownPositionMs,
    );
  }
}

class RoomMemberUpdateTable extends _i1.UpdateTable<RoomMemberTable> {
  RoomMemberUpdateTable(super.table);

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

  _i1.ColumnValue<_i2.MemberRole, _i2.MemberRole> role(_i2.MemberRole value) =>
      _i1.ColumnValue(
        table.role,
        value,
      );

  _i1.ColumnValue<bool, bool> isMuted(bool value) => _i1.ColumnValue(
    table.isMuted,
    value,
  );

  _i1.ColumnValue<bool, bool> isDeafened(bool value) => _i1.ColumnValue(
    table.isDeafened,
    value,
  );

  _i1.ColumnValue<bool, bool> hasRaisedHand(bool value) => _i1.ColumnValue(
    table.hasRaisedHand,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _i1.ColumnValue(
        table.joinedAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> leftAt(DateTime? value) =>
      _i1.ColumnValue(
        table.leftAt,
        value,
      );

  _i1.ColumnValue<bool, bool> hasPaidEntry(bool value) => _i1.ColumnValue(
    table.hasPaidEntry,
    value,
  );

  _i1.ColumnValue<Map<String, bool>, Map<String, bool>> overridePermissions(
    Map<String, bool>? value,
  ) => _i1.ColumnValue(
    table.overridePermissions,
    value,
  );

  _i1.ColumnValue<_i3.MemberPresenceStatus, _i3.MemberPresenceStatus>
  presenceStatus(_i3.MemberPresenceStatus value) => _i1.ColumnValue(
    table.presenceStatus,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> disconnectedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.disconnectedAt,
        value,
      );

  _i1.ColumnValue<double, double> lastKnownPositionMs(double? value) =>
      _i1.ColumnValue(
        table.lastKnownPositionMs,
        value,
      );
}

class RoomMemberTable extends _i1.Table<_i1.UuidValue?> {
  RoomMemberTable({super.tableRelation}) : super(tableName: 'room_members') {
    updateTable = RoomMemberUpdateTable(this);
    roomId = _i1.ColumnUuid(
      'roomId',
      this,
    );
    userId = _i1.ColumnUuid(
      'userId',
      this,
    );
    role = _i1.ColumnEnum(
      'role',
      this,
      _i1.EnumSerialization.byName,
    );
    isMuted = _i1.ColumnBool(
      'isMuted',
      this,
    );
    isDeafened = _i1.ColumnBool(
      'isDeafened',
      this,
    );
    hasRaisedHand = _i1.ColumnBool(
      'hasRaisedHand',
      this,
    );
    joinedAt = _i1.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
    leftAt = _i1.ColumnDateTime(
      'leftAt',
      this,
    );
    hasPaidEntry = _i1.ColumnBool(
      'hasPaidEntry',
      this,
    );
    overridePermissions = _i1.ColumnSerializable<Map<String, bool>>(
      'overridePermissions',
      this,
    );
    presenceStatus = _i1.ColumnEnum(
      'presenceStatus',
      this,
      _i1.EnumSerialization.byName,
    );
    disconnectedAt = _i1.ColumnDateTime(
      'disconnectedAt',
      this,
    );
    lastKnownPositionMs = _i1.ColumnDouble(
      'lastKnownPositionMs',
      this,
    );
  }

  late final RoomMemberUpdateTable updateTable;

  late final _i1.ColumnUuid roomId;

  late final _i1.ColumnUuid userId;

  late final _i1.ColumnEnum<_i2.MemberRole> role;

  late final _i1.ColumnBool isMuted;

  late final _i1.ColumnBool isDeafened;

  late final _i1.ColumnBool hasRaisedHand;

  late final _i1.ColumnDateTime joinedAt;

  late final _i1.ColumnDateTime leftAt;

  late final _i1.ColumnBool hasPaidEntry;

  late final _i1.ColumnSerializable<Map<String, bool>> overridePermissions;

  late final _i1.ColumnEnum<_i3.MemberPresenceStatus> presenceStatus;

  late final _i1.ColumnDateTime disconnectedAt;

  late final _i1.ColumnDouble lastKnownPositionMs;

  @override
  List<_i1.Column> get columns => [
    id,
    roomId,
    userId,
    role,
    isMuted,
    isDeafened,
    hasRaisedHand,
    joinedAt,
    leftAt,
    hasPaidEntry,
    overridePermissions,
    presenceStatus,
    disconnectedAt,
    lastKnownPositionMs,
  ];
}

class RoomMemberInclude extends _i1.IncludeObject {
  RoomMemberInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => RoomMember.t;
}

class RoomMemberIncludeList extends _i1.IncludeList {
  RoomMemberIncludeList._({
    _i1.WhereExpressionBuilder<RoomMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomMember.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => RoomMember.t;
}

class RoomMemberRepository {
  const RoomMemberRepository._();

  /// Returns a list of [RoomMember]s matching the given query parameters.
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
  Future<List<RoomMember>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomMemberTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoomMember>(
      where: where?.call(RoomMember.t),
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RoomMember] matching the given query parameters.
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
  Future<RoomMember?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomMemberTable>? where,
    int? offset,
    _i1.OrderByBuilder<RoomMemberTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomMemberTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoomMember>(
      where: where?.call(RoomMember.t),
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoomMember] by its [id] or null if no such row exists.
  Future<RoomMember?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoomMember>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoomMember]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RoomMember>> insert(
    _i1.DatabaseSession session,
    List<RoomMember> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RoomMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RoomMember] and returns the inserted row.
  ///
  /// The returned [RoomMember] will have its `id` field set.
  Future<RoomMember> insertRow(
    _i1.DatabaseSession session,
    RoomMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RoomMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RoomMember>> update(
    _i1.DatabaseSession session,
    List<RoomMember> rows, {
    _i1.ColumnSelections<RoomMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RoomMember>(
      rows,
      columns: columns?.call(RoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomMember> updateRow(
    _i1.DatabaseSession session,
    RoomMember row, {
    _i1.ColumnSelections<RoomMemberTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomMember>(
      row,
      columns: columns?.call(RoomMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoomMember?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<RoomMemberUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RoomMember>(
      id,
      columnValues: columnValues(RoomMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoomMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RoomMember>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RoomMemberUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RoomMemberTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomMemberTable>? orderBy,
    _i1.OrderByListBuilder<RoomMemberTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RoomMember>(
      columnValues: columnValues(RoomMember.t.updateTable),
      where: where(RoomMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomMember.t),
      orderByList: orderByList?.call(RoomMember.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RoomMember]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RoomMember>> delete(
    _i1.DatabaseSession session,
    List<RoomMember> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RoomMember>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RoomMember].
  Future<RoomMember> deleteRow(
    _i1.DatabaseSession session,
    RoomMember row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomMember>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RoomMember>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RoomMemberTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RoomMember>(
      where: where(RoomMember.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomMemberTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RoomMember>(
      where: where?.call(RoomMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoomMember] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RoomMemberTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoomMember>(
      where: where(RoomMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
