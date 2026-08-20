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
import '../values/listener_drop_off_point.dart' as _i2;
import 'package:syncroom_server/src/generated/protocol.dart' as _i3;

abstract class DJSetAnalytics
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  DJSetAnalytics._({
    int? peakListenerCount,
    int? totalUniqueListeners,
    this.reactionsCount,
    this.dropOffPoints,
  }) : peakListenerCount = peakListenerCount ?? 0,
       totalUniqueListeners = totalUniqueListeners ?? 0;

  factory DJSetAnalytics({
    int? peakListenerCount,
    int? totalUniqueListeners,
    Map<String, int>? reactionsCount,
    List<_i2.ListenerDropOffPoint>? dropOffPoints,
  }) = _DJSetAnalyticsImpl;

  factory DJSetAnalytics.fromJson(Map<String, dynamic> jsonSerialization) {
    return DJSetAnalytics(
      peakListenerCount: jsonSerialization['peakListenerCount'] as int?,
      totalUniqueListeners: jsonSerialization['totalUniqueListeners'] as int?,
      reactionsCount: jsonSerialization['reactionsCount'] == null
          ? null
          : _i3.Protocol().deserialize<Map<String, int>>(
              jsonSerialization['reactionsCount'],
            ),
      dropOffPoints: jsonSerialization['dropOffPoints'] == null
          ? null
          : _i3.Protocol().deserialize<List<_i2.ListenerDropOffPoint>>(
              jsonSerialization['dropOffPoints'],
            ),
    );
  }

  int peakListenerCount;

  int totalUniqueListeners;

  Map<String, int>? reactionsCount;

  List<_i2.ListenerDropOffPoint>? dropOffPoints;

  /// Returns a shallow copy of this [DJSetAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  DJSetAnalytics copyWith({
    int? peakListenerCount,
    int? totalUniqueListeners,
    Map<String, int>? reactionsCount,
    List<_i2.ListenerDropOffPoint>? dropOffPoints,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DJSetAnalytics',
      'peakListenerCount': peakListenerCount,
      'totalUniqueListeners': totalUniqueListeners,
      if (reactionsCount != null) 'reactionsCount': reactionsCount?.toJson(),
      if (dropOffPoints != null)
        'dropOffPoints': dropOffPoints?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DJSetAnalytics',
      'peakListenerCount': peakListenerCount,
      'totalUniqueListeners': totalUniqueListeners,
      if (reactionsCount != null) 'reactionsCount': reactionsCount?.toJson(),
      if (dropOffPoints != null)
        'dropOffPoints': dropOffPoints?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DJSetAnalyticsImpl extends DJSetAnalytics {
  _DJSetAnalyticsImpl({
    int? peakListenerCount,
    int? totalUniqueListeners,
    Map<String, int>? reactionsCount,
    List<_i2.ListenerDropOffPoint>? dropOffPoints,
  }) : super._(
         peakListenerCount: peakListenerCount,
         totalUniqueListeners: totalUniqueListeners,
         reactionsCount: reactionsCount,
         dropOffPoints: dropOffPoints,
       );

  /// Returns a shallow copy of this [DJSetAnalytics]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  DJSetAnalytics copyWith({
    int? peakListenerCount,
    int? totalUniqueListeners,
    Object? reactionsCount = _Undefined,
    Object? dropOffPoints = _Undefined,
  }) {
    return DJSetAnalytics(
      peakListenerCount: peakListenerCount ?? this.peakListenerCount,
      totalUniqueListeners: totalUniqueListeners ?? this.totalUniqueListeners,
      reactionsCount: reactionsCount is Map<String, int>?
          ? reactionsCount
          : this.reactionsCount?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            ),
      dropOffPoints: dropOffPoints is List<_i2.ListenerDropOffPoint>?
          ? dropOffPoints
          : this.dropOffPoints?.map((e0) => e0.copyWith()).toList(),
    );
  }
}
