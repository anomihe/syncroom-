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

/// Preset paid-room entry price tiers. Provisioned but inactive until
/// PAYMENTS_ENABLED is flipped on.
enum PriceTier implements _i1.SerializableModel {
  tier1,
  tier2,
  tier3,
  tier4,
  tier5;

  static PriceTier fromJson(String name) {
    switch (name) {
      case 'tier1':
        return PriceTier.tier1;
      case 'tier2':
        return PriceTier.tier2;
      case 'tier3':
        return PriceTier.tier3;
      case 'tier4':
        return PriceTier.tier4;
      case 'tier5':
        return PriceTier.tier5;
      default:
        throw ArgumentError('Value "$name" cannot be converted to "PriceTier"');
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
