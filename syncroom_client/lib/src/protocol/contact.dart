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
import 'enums/contact_status.dart' as _i2;

abstract class Contact implements _i1.SerializableModel {
  Contact._({
    this.id,
    required this.userId,
    required this.contactUserId,
    required this.status,
    DateTime? createdAt,
    this.acceptedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Contact({
    _i1.UuidValue? id,
    required _i1.UuidValue userId,
    required _i1.UuidValue contactUserId,
    required _i2.ContactStatus status,
    DateTime? createdAt,
    DateTime? acceptedAt,
  }) = _ContactImpl;

  factory Contact.fromJson(Map<String, dynamic> jsonSerialization) {
    return Contact(
      id: jsonSerialization['id'] == null
          ? null
          : _i1.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      userId: _i1.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      contactUserId: _i1.UuidValueJsonExtension.fromJson(
        jsonSerialization['contactUserId'],
      ),
      status: _i2.ContactStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      acceptedAt: jsonSerialization['acceptedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['acceptedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _i1.UuidValue? id;

  _i1.UuidValue userId;

  _i1.UuidValue contactUserId;

  _i2.ContactStatus status;

  DateTime createdAt;

  DateTime? acceptedAt;

  /// Returns a shallow copy of this [Contact]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Contact copyWith({
    _i1.UuidValue? id,
    _i1.UuidValue? userId,
    _i1.UuidValue? contactUserId,
    _i2.ContactStatus? status,
    DateTime? createdAt,
    DateTime? acceptedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Contact',
      if (id != null) 'id': id?.toJson(),
      'userId': userId.toJson(),
      'contactUserId': contactUserId.toJson(),
      'status': status.toJson(),
      'createdAt': createdAt.toJson(),
      if (acceptedAt != null) 'acceptedAt': acceptedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContactImpl extends Contact {
  _ContactImpl({
    _i1.UuidValue? id,
    required _i1.UuidValue userId,
    required _i1.UuidValue contactUserId,
    required _i2.ContactStatus status,
    DateTime? createdAt,
    DateTime? acceptedAt,
  }) : super._(
         id: id,
         userId: userId,
         contactUserId: contactUserId,
         status: status,
         createdAt: createdAt,
         acceptedAt: acceptedAt,
       );

  /// Returns a shallow copy of this [Contact]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Contact copyWith({
    Object? id = _Undefined,
    _i1.UuidValue? userId,
    _i1.UuidValue? contactUserId,
    _i2.ContactStatus? status,
    DateTime? createdAt,
    Object? acceptedAt = _Undefined,
  }) {
    return Contact(
      id: id is _i1.UuidValue? ? id : this.id,
      userId: userId ?? this.userId,
      contactUserId: contactUserId ?? this.contactUserId,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      acceptedAt: acceptedAt is DateTime? ? acceptedAt : this.acceptedAt,
    );
  }
}
