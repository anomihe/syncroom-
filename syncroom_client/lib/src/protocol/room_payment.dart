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
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'enums/payment_provider.dart' as _i2;
import 'enums/payment_status.dart' as _i3;

/// Provisioned, inactive at launch — gated by
/// FeatureFlagsService.paymentsEnabled().
abstract class RoomPayment implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
