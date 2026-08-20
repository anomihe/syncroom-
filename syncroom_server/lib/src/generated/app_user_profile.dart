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
import 'enums/auth_provider_type.dart' as _i2;
import 'values/user_settings.dart' as _i3;
import 'enums/subscription_tier.dart' as _i4;
import 'package:syncroom_server/src/generated/protocol.dart' as _i5;

/// App-specific profile data for a SyncRoom user. Linked 1:1 to the
/// Serverpod auth core `AuthUser` by [authUserId] — credentials, email
/// verification and social sign-in live there, not here.
abstract class AppUserProfile
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  AppUserProfile._({
    this.id,
    required this.authUserId,
    required this.username,
    required this.displayName,
    this.avatarUrl,
    required this.authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    required this.settings,
    required this.tier,
    bool? isDJVerified,
    this.fcmToken,
    bool? isOnline,
  }) : createdAt = createdAt ?? DateTime.now(),
       lastSeenAt = lastSeenAt ?? DateTime.now(),
       isDJVerified = isDJVerified ?? false,
       isOnline = isOnline ?? false;

  factory AppUserProfile({
    _i1.UuidValue? id,
    required _i1.UuidValue authUserId,
    required String username,
    required String displayName,
    String? avatarUrl,
    required _i2.AuthProviderType authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    required _i3.UserSettings settings,
    required _i4.SubscriptionTier tier,
    bool? isDJVerified,
    String? fcmToken,
    bool? isOnline,
  }) = _AppUserProfileImpl;

  factory AppUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUserProfile(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      authUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      username: jsonSerialization['username'] as String,
      displayName: jsonSerialization['displayName'] as String,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      authProvider: _i2.AuthProviderType.fromJson(
        (jsonSerialization['authProvider'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      lastSeenAt: jsonSerialization['lastSeenAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['lastSeenAt']),
      settings: _i5.Protocol().deserialize<_i3.UserSettings>(
        jsonSerialization['settings'],
      ),
      tier: _i4.SubscriptionTier.fromJson(
        (jsonSerialization['tier'] as String),
      ),
      isDJVerified: jsonSerialization['isDJVerified'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isDJVerified']),
      fcmToken: jsonSerialization['fcmToken'] as String?,
      isOnline: jsonSerialization['isOnline'] == null
          ? null
          : _i1.BoolJsonExtension.fromJson(jsonSerialization['isOnline']),
    );
  }

  static final t = AppUserProfileTable();

  static const db = AppUserProfileRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue authUserId;

  String username;

  String displayName;

  String? avatarUrl;

  _i2.AuthProviderType authProvider;

  DateTime createdAt;

  DateTime lastSeenAt;

  _i3.UserSettings settings;

  _i4.SubscriptionTier tier;

  bool isDJVerified;

  String? fcmToken;

  bool isOnline;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppUserProfile copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? authUserId,
    String? username,
    String? displayName,
    String? avatarUrl,
    _i2.AuthProviderType? authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    _i3.UserSettings? settings,
    _i4.SubscriptionTier? tier,
    bool? isDJVerified,
    String? fcmToken,
    bool? isOnline,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id?.toJson(),
      'authUserId': authUserId.toJson(),
      'username': username,
      'displayName': displayName,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'authProvider': authProvider.toJson(),
      'createdAt': createdAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
      'settings': settings.toJson(),
      'tier': tier.toJson(),
      'isDJVerified': isDJVerified,
      if (fcmToken != null) 'fcmToken': fcmToken,
      'isOnline': isOnline,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id?.toJson(),
      'authUserId': authUserId.toJson(),
      'username': username,
      'displayName': displayName,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'authProvider': authProvider.toJson(),
      'createdAt': createdAt.toJson(),
      'lastSeenAt': lastSeenAt.toJson(),
      'settings': settings.toJsonForProtocol(),
      'tier': tier.toJson(),
      'isDJVerified': isDJVerified,
      if (fcmToken != null) 'fcmToken': fcmToken,
      'isOnline': isOnline,
    };
  }

  static AppUserProfileInclude include() {
    return AppUserProfileInclude._();
  }

  static AppUserProfileIncludeList includeList({
    _i1.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AppUserProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AppUserProfileTable>? orderByList,
    AppUserProfileInclude? include,
  }) {
    return AppUserProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppUserProfile.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AppUserProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserProfileImpl extends AppUserProfile {
  _AppUserProfileImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue authUserId,
    required String username,
    required String displayName,
    String? avatarUrl,
    required _i2.AuthProviderType authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    required _i3.UserSettings settings,
    required _i4.SubscriptionTier tier,
    bool? isDJVerified,
    String? fcmToken,
    bool? isOnline,
  }) : super._(
         id: id,
         authUserId: authUserId,
         username: username,
         displayName: displayName,
         avatarUrl: avatarUrl,
         authProvider: authProvider,
         createdAt: createdAt,
         lastSeenAt: lastSeenAt,
         settings: settings,
         tier: tier,
         isDJVerified: isDJVerified,
         fcmToken: fcmToken,
         isOnline: isOnline,
       );

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AppUserProfile copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? authUserId,
    String? username,
    String? displayName,
    Object? avatarUrl = _Undefined,
    _i2.AuthProviderType? authProvider,
    DateTime? createdAt,
    DateTime? lastSeenAt,
    _i3.UserSettings? settings,
    _i4.SubscriptionTier? tier,
    bool? isDJVerified,
    Object? fcmToken = _Undefined,
    bool? isOnline,
  }) {
    return AppUserProfile(
      id: id is _i1.UuidValue? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      authProvider: authProvider ?? this.authProvider,
      createdAt: createdAt ?? this.createdAt,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      settings: settings ?? this.settings.copyWith(),
      tier: tier ?? this.tier,
      isDJVerified: isDJVerified ?? this.isDJVerified,
      fcmToken: fcmToken is String? ? fcmToken : this.fcmToken,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}

class AppUserProfileUpdateTable extends _i1.UpdateTable<AppUserProfileTable> {
  AppUserProfileUpdateTable(super.table);

  _i1.ColumnValue<_i1.UuidValue, _i1.UuidValue> authUserId(
    _i1.UuidValue value,
  ) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<String, String> username(String value) => _i1.ColumnValue(
    table.username,
    value,
  );

  _i1.ColumnValue<String, String> displayName(String value) => _i1.ColumnValue(
    table.displayName,
    value,
  );

  _i1.ColumnValue<String, String> avatarUrl(String? value) => _i1.ColumnValue(
    table.avatarUrl,
    value,
  );

  _i1.ColumnValue<_i2.AuthProviderType, _i2.AuthProviderType> authProvider(
    _i2.AuthProviderType value,
  ) => _i1.ColumnValue(
    table.authProvider,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> lastSeenAt(DateTime value) =>
      _i1.ColumnValue(
        table.lastSeenAt,
        value,
      );

  _i1.ColumnValue<_i3.UserSettings, _i3.UserSettings> settings(
    _i3.UserSettings value,
  ) => _i1.ColumnValue(
    table.settings,
    value,
  );

  _i1.ColumnValue<_i4.SubscriptionTier, _i4.SubscriptionTier> tier(
    _i4.SubscriptionTier value,
  ) => _i1.ColumnValue(
    table.tier,
    value,
  );

  _i1.ColumnValue<bool, bool> isDJVerified(bool value) => _i1.ColumnValue(
    table.isDJVerified,
    value,
  );

  _i1.ColumnValue<String, String> fcmToken(String? value) => _i1.ColumnValue(
    table.fcmToken,
    value,
  );

  _i1.ColumnValue<bool, bool> isOnline(bool value) => _i1.ColumnValue(
    table.isOnline,
    value,
  );
}

class AppUserProfileTable extends _i1.Table<_i1.UuidValue?> {
  AppUserProfileTable({super.tableRelation})
    : super(tableName: 'app_user_profiles') {
    updateTable = AppUserProfileUpdateTable(this);
    authUserId = _i1.ColumnUuid(
      'authUserId',
      this,
    );
    username = _i1.ColumnString(
      'username',
      this,
    );
    displayName = _i1.ColumnString(
      'displayName',
      this,
    );
    avatarUrl = _i1.ColumnString(
      'avatarUrl',
      this,
    );
    authProvider = _i1.ColumnEnum(
      'authProvider',
      this,
      _i1.EnumSerialization.byName,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    lastSeenAt = _i1.ColumnDateTime(
      'lastSeenAt',
      this,
      hasDefault: true,
    );
    settings = _i1.ColumnSerializable<_i3.UserSettings>(
      'settings',
      this,
    );
    tier = _i1.ColumnEnum(
      'tier',
      this,
      _i1.EnumSerialization.byName,
    );
    isDJVerified = _i1.ColumnBool(
      'isDJVerified',
      this,
    );
    fcmToken = _i1.ColumnString(
      'fcmToken',
      this,
    );
    isOnline = _i1.ColumnBool(
      'isOnline',
      this,
    );
  }

  late final AppUserProfileUpdateTable updateTable;

  late final _i1.ColumnUuid authUserId;

  late final _i1.ColumnString username;

  late final _i1.ColumnString displayName;

  late final _i1.ColumnString avatarUrl;

  late final _i1.ColumnEnum<_i2.AuthProviderType> authProvider;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime lastSeenAt;

  late final _i1.ColumnSerializable<_i3.UserSettings> settings;

  late final _i1.ColumnEnum<_i4.SubscriptionTier> tier;

  late final _i1.ColumnBool isDJVerified;

  late final _i1.ColumnString fcmToken;

  late final _i1.ColumnBool isOnline;

  @override
  List<_i1.Column> get columns => [
    id,
    authUserId,
    username,
    displayName,
    avatarUrl,
    authProvider,
    createdAt,
    lastSeenAt,
    settings,
    tier,
    isDJVerified,
    fcmToken,
    isOnline,
  ];
}

class AppUserProfileInclude extends _i1.IncludeObject {
  AppUserProfileInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => AppUserProfile.t;
}

class AppUserProfileIncludeList extends _i1.IncludeList {
  AppUserProfileIncludeList._({
    _i1.WhereExpressionBuilder<AppUserProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AppUserProfile.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => AppUserProfile.t;
}

class AppUserProfileRepository {
  const AppUserProfileRepository._();

  /// Returns a list of [AppUserProfile]s matching the given query parameters.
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
  Future<List<AppUserProfile>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AppUserProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AppUserProfile] matching the given query parameters.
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
  Future<AppUserProfile?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? offset,
    _i1.OrderByBuilder<AppUserProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AppUserProfileTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AppUserProfile] by its [id] or null if no such row exists.
  Future<AppUserProfile?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AppUserProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AppUserProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [AppUserProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<AppUserProfile>> insert(
    _i1.DatabaseSession session,
    List<AppUserProfile> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<AppUserProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [AppUserProfile] and returns the inserted row.
  ///
  /// The returned [AppUserProfile] will have its `id` field set.
  Future<AppUserProfile> insertRow(
    _i1.DatabaseSession session,
    AppUserProfile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AppUserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AppUserProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AppUserProfile>> update(
    _i1.DatabaseSession session,
    List<AppUserProfile> rows, {
    _i1.ColumnSelections<AppUserProfileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AppUserProfile>(
      rows,
      columns: columns?.call(AppUserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppUserProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AppUserProfile> updateRow(
    _i1.DatabaseSession session,
    AppUserProfile row, {
    _i1.ColumnSelections<AppUserProfileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AppUserProfile>(
      row,
      columns: columns?.call(AppUserProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppUserProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AppUserProfile?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<AppUserProfileUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AppUserProfile>(
      id,
      columnValues: columnValues(AppUserProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AppUserProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AppUserProfile>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<AppUserProfileUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AppUserProfileTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AppUserProfileTable>? orderBy,
    _i1.OrderByListBuilder<AppUserProfileTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AppUserProfile>(
      columnValues: columnValues(AppUserProfile.t.updateTable),
      where: where(AppUserProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppUserProfile.t),
      orderByList: orderByList?.call(AppUserProfile.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AppUserProfile]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AppUserProfile>> delete(
    _i1.DatabaseSession session,
    List<AppUserProfile> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AppUserProfile>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AppUserProfile].
  Future<AppUserProfile> deleteRow(
    _i1.DatabaseSession session,
    AppUserProfile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AppUserProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AppUserProfile>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AppUserProfileTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AppUserProfile>(
      where: where(AppUserProfile.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AppUserProfileTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AppUserProfile>(
      where: where?.call(AppUserProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AppUserProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AppUserProfileTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AppUserProfile>(
      where: where(AppUserProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
