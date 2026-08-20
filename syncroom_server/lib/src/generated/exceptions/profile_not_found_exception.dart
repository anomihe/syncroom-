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

abstract class ProfileNotFoundException
    implements
        _i1.SerializableException,
        _i1.SerializableModel,
        _i1.ProtocolSerialization {
  ProfileNotFoundException._({required this.message});

  factory ProfileNotFoundException({required String message}) =
      _ProfileNotFoundExceptionImpl;

  factory ProfileNotFoundException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ProfileNotFoundException(
      message: jsonSerialization['message'] as String,
    );
  }

  String message;

  /// Returns a shallow copy of this [ProfileNotFoundException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ProfileNotFoundException copyWith({String? message});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileNotFoundException',
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileNotFoundException',
      'message': message,
    };
  }

  @override
  String toString() {
    return 'ProfileNotFoundException(message: $message)';
  }
}

class _ProfileNotFoundExceptionImpl extends ProfileNotFoundException {
  _ProfileNotFoundExceptionImpl({required String message})
    : super._(message: message);

  /// Returns a shallow copy of this [ProfileNotFoundException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ProfileNotFoundException copyWith({String? message}) {
    return ProfileNotFoundException(message: message ?? this.message);
  }
}
