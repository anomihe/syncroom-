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
import 'enums/payment_provider.dart' as _i2;
import 'enums/payment_status.dart' as _i3;

/// Provisioned, inactive at launch — gated by
/// FeatureFlagsService.paymentsEnabled().
abstract class RoomPayment
    implements _i1.TableRow<_i1.UuidValue?>, _i1.ProtocolSerialization {
  RoomPayment._({
    this.id,
    required this.roomId,
    required this.userId,
    required this.amountKobo,
    required this.currency,
    required this.provider,
    required this.providerReference,
    required this.status,
    DateTime? createdAt,
    this.completedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory RoomPayment({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required int amountKobo,
    required String currency,
    required _i2.PaymentProvider provider,
    required String providerReference,
    required _i3.PaymentStatus status,
    DateTime? createdAt,
    DateTime? completedAt,
  }) = _RoomPaymentImpl;

  factory RoomPayment.fromJson(Map<String, dynamic> jsonSerialization) {
    return RoomPayment(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      roomId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['roomId']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      amountKobo: jsonSerialization['amountKobo'] as int,
      currency: jsonSerialization['currency'] as String,
      provider: _i2.PaymentProvider.fromJson(
        (jsonSerialization['provider'] as String),
      ),
      providerReference: jsonSerialization['providerReference'] as String,
      status: _i3.PaymentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = RoomPaymentTable();

  static const db = RoomPaymentRepository._();

  @override
  _i1.UuidValue? id;

  _i1.UuidValue roomId;

  _i1.UuidValue userId;

  int amountKobo;

  String currency;

  _i2.PaymentProvider provider;

  String providerReference;

  _i3.PaymentStatus status;

  DateTime createdAt;

  DateTime? completedAt;

  @override
  _i1.Table<_i1.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RoomPayment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RoomPayment copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    int? amountKobo,
    String? currency,
    _i2.PaymentProvider? provider,
    String? providerReference,
    _i3.PaymentStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RoomPayment',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'amountKobo': amountKobo,
      'currency': currency,
      'provider': provider.toJson(),
      'providerReference': providerReference,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RoomPayment',
      if (id != null) 'id': id?.toJson(),
      'roomId': roomId.toJson(),
      'userId': userId.toJson(),
      'amountKobo': amountKobo,
      'currency': currency,
      'provider': provider.toJson(),
      'providerReference': providerReference,
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  static RoomPaymentInclude include() {
    return RoomPaymentInclude._();
  }

  static RoomPaymentIncludeList includeList({
    _i1.WhereExpressionBuilder<RoomPaymentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomPaymentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomPaymentTable>? orderByList,
    RoomPaymentInclude? include,
  }) {
    return RoomPaymentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomPayment.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RoomPayment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RoomPaymentImpl extends RoomPayment {
  _RoomPaymentImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue roomId,
    required _i1.UuidValue userId,
    required int amountKobo,
    required String currency,
    required _i2.PaymentProvider provider,
    required String providerReference,
    required _i3.PaymentStatus status,
    DateTime? createdAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         roomId: roomId,
         userId: userId,
         amountKobo: amountKobo,
         currency: currency,
         provider: provider,
         providerReference: providerReference,
         status: status,
         createdAt: createdAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [RoomPayment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RoomPayment copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? roomId,
    _i1.UuidValue? userId,
    int? amountKobo,
    String? currency,
    _i2.PaymentProvider? provider,
    String? providerReference,
    _i3.PaymentStatus? status,
    DateTime? createdAt,
    Object? completedAt = _Undefined,
  }) {
    return RoomPayment(
      id: id is _i1.UuidValue? ? id : this.id,
      roomId: roomId ?? this.roomId,
      userId: userId ?? this.userId,
      amountKobo: amountKobo ?? this.amountKobo,
      currency: currency ?? this.currency,
      provider: provider ?? this.provider,
      providerReference: providerReference ?? this.providerReference,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt is DateTime? ? completedAt : this.completedAt,
    );
  }
}

class RoomPaymentUpdateTable extends _i1.UpdateTable<RoomPaymentTable> {
  RoomPaymentUpdateTable(super.table);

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

  _i1.ColumnValue<int, int> amountKobo(int value) => _i1.ColumnValue(
    table.amountKobo,
    value,
  );

  _i1.ColumnValue<String, String> currency(String value) => _i1.ColumnValue(
    table.currency,
    value,
  );

  _i1.ColumnValue<_i2.PaymentProvider, _i2.PaymentProvider> provider(
    _i2.PaymentProvider value,
  ) => _i1.ColumnValue(
    table.provider,
    value,
  );

  _i1.ColumnValue<String, String> providerReference(String value) =>
      _i1.ColumnValue(
        table.providerReference,
        value,
      );

  _i1.ColumnValue<_i3.PaymentStatus, _i3.PaymentStatus> status(
    _i3.PaymentStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> completedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.completedAt,
        value,
      );
}

class RoomPaymentTable extends _i1.Table<_i1.UuidValue?> {
  RoomPaymentTable({super.tableRelation}) : super(tableName: 'room_payments') {
    updateTable = RoomPaymentUpdateTable(this);
    roomId = _i1.ColumnUuid(
      'roomId',
      this,
    );
    userId = _i1.ColumnUuid(
      'userId',
      this,
    );
    amountKobo = _i1.ColumnInt(
      'amountKobo',
      this,
    );
    currency = _i1.ColumnString(
      'currency',
      this,
    );
    provider = _i1.ColumnEnum(
      'provider',
      this,
      _i1.EnumSerialization.byName,
    );
    providerReference = _i1.ColumnString(
      'providerReference',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    completedAt = _i1.ColumnDateTime(
      'completedAt',
      this,
    );
  }

  late final RoomPaymentUpdateTable updateTable;

  late final _i1.ColumnUuid roomId;

  late final _i1.ColumnUuid userId;

  late final _i1.ColumnInt amountKobo;

  late final _i1.ColumnString currency;

  late final _i1.ColumnEnum<_i2.PaymentProvider> provider;

  late final _i1.ColumnString providerReference;

  late final _i1.ColumnEnum<_i3.PaymentStatus> status;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime completedAt;

  @override
  List<_i1.Column> get columns => [
    id,
    roomId,
    userId,
    amountKobo,
    currency,
    provider,
    providerReference,
    status,
    createdAt,
    completedAt,
  ];
}

class RoomPaymentInclude extends _i1.IncludeObject {
  RoomPaymentInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<_i1.UuidValue?> get table => RoomPayment.t;
}

class RoomPaymentIncludeList extends _i1.IncludeList {
  RoomPaymentIncludeList._({
    _i1.WhereExpressionBuilder<RoomPaymentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RoomPayment.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<_i1.UuidValue?> get table => RoomPayment.t;
}

class RoomPaymentRepository {
  const RoomPaymentRepository._();

  /// Returns a list of [RoomPayment]s matching the given query parameters.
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
  Future<List<RoomPayment>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomPaymentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomPaymentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomPaymentTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RoomPayment>(
      where: where?.call(RoomPayment.t),
      orderBy: orderBy?.call(RoomPayment.t),
      orderByList: orderByList?.call(RoomPayment.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RoomPayment] matching the given query parameters.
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
  Future<RoomPayment?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomPaymentTable>? where,
    int? offset,
    _i1.OrderByBuilder<RoomPaymentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RoomPaymentTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RoomPayment>(
      where: where?.call(RoomPayment.t),
      orderBy: orderBy?.call(RoomPayment.t),
      orderByList: orderByList?.call(RoomPayment.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RoomPayment] by its [id] or null if no such row exists.
  Future<RoomPayment?> findById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RoomPayment>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RoomPayment]s in the list and returns the inserted rows.
  ///
  /// The returned [RoomPayment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RoomPayment>> insert(
    _i1.DatabaseSession session,
    List<RoomPayment> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RoomPayment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RoomPayment] and returns the inserted row.
  ///
  /// The returned [RoomPayment] will have its `id` field set.
  Future<RoomPayment> insertRow(
    _i1.DatabaseSession session,
    RoomPayment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RoomPayment>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RoomPayment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RoomPayment>> update(
    _i1.DatabaseSession session,
    List<RoomPayment> rows, {
    _i1.ColumnSelections<RoomPaymentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RoomPayment>(
      rows,
      columns: columns?.call(RoomPayment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomPayment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RoomPayment> updateRow(
    _i1.DatabaseSession session,
    RoomPayment row, {
    _i1.ColumnSelections<RoomPaymentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RoomPayment>(
      row,
      columns: columns?.call(RoomPayment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RoomPayment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RoomPayment?> updateById(
    _i1.DatabaseSession session,
    _i1.UuidValue id, {
    required _i1.ColumnValueListBuilder<RoomPaymentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RoomPayment>(
      id,
      columnValues: columnValues(RoomPayment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RoomPayment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RoomPayment>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RoomPaymentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<RoomPaymentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RoomPaymentTable>? orderBy,
    _i1.OrderByListBuilder<RoomPaymentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RoomPayment>(
      columnValues: columnValues(RoomPayment.t.updateTable),
      where: where(RoomPayment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RoomPayment.t),
      orderByList: orderByList?.call(RoomPayment.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RoomPayment]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RoomPayment>> delete(
    _i1.DatabaseSession session,
    List<RoomPayment> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RoomPayment>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RoomPayment].
  Future<RoomPayment> deleteRow(
    _i1.DatabaseSession session,
    RoomPayment row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RoomPayment>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RoomPayment>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RoomPaymentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RoomPayment>(
      where: where(RoomPayment.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RoomPaymentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RoomPayment>(
      where: where?.call(RoomPayment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RoomPayment] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RoomPaymentTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RoomPayment>(
      where: where(RoomPayment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
