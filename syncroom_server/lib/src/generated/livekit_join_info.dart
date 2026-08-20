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

/// Everything the Flutter client needs to connect to Livekit for a room —
/// see syncroom_master_prompt.md Section 11.
abstract class LivekitJoinInfo
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  LivekitJoinInfo._({
    required this.url,
    required this.token,
  });

  factory LivekitJoinInfo({
    required String url,
    required String token,
  }) = _LivekitJoinInfoImpl;

  factory LivekitJoinInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return LivekitJoinInfo(
      url: jsonSerialization['url'] as String,
      token: jsonSerialization['token'] as String,
    );
  }

  String url;

  String token;

  /// Returns a shallow copy of this [LivekitJoinInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LivekitJoinInfo copyWith({
    String? url,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LivekitJoinInfo',
      'url': url,
      'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LivekitJoinInfo',
      'url': url,
      'token': token,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _LivekitJoinInfoImpl extends LivekitJoinInfo {
  _LivekitJoinInfoImpl({
    required String url,
    required String token,
  }) : super._(
         url: url,
         token: token,
       );

  /// Returns a shallow copy of this [LivekitJoinInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LivekitJoinInfo copyWith({
    String? url,
    String? token,
  }) {
    return LivekitJoinInfo(
      url: url ?? this.url,
      token: token ?? this.token,
    );
  }
}
