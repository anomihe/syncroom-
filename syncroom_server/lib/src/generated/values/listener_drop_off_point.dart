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

abstract class ListenerDropOffPoint
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  ListenerDropOffPoint._({
    required this.positionMs,
    required this.listenerCount,
  });

  factory ListenerDropOffPoint({
    required double positionMs,
    required int listenerCount,
  }) = _ListenerDropOffPointImpl;

  factory ListenerDropOffPoint.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ListenerDropOffPoint(
      positionMs: (jsonSerialization['positionMs'] as num).toDouble(),
      listenerCount: jsonSerialization['listenerCount'] as int,
    );
  }

  double positionMs;

  int listenerCount;

  /// Returns a shallow copy of this [ListenerDropOffPoint]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ListenerDropOffPoint copyWith({
    double? positionMs,
    int? listenerCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ListenerDropOffPoint',
      'positionMs': positionMs,
      'listenerCount': listenerCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ListenerDropOffPoint',
      'positionMs': positionMs,
      'listenerCount': listenerCount,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ListenerDropOffPointImpl extends ListenerDropOffPoint {
  _ListenerDropOffPointImpl({
    required double positionMs,
    required int listenerCount,
  }) : super._(
         positionMs: positionMs,
         listenerCount: listenerCount,
       );

  /// Returns a shallow copy of this [ListenerDropOffPoint]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ListenerDropOffPoint copyWith({
    double? positionMs,
    int? listenerCount,
  }) {
    return ListenerDropOffPoint(
      positionMs: positionMs ?? this.positionMs,
      listenerCount: listenerCount ?? this.listenerCount,
    );
  }
}
