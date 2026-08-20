import 'package:flutter/widgets.dart';

/// A bundled emoji + color avatar a user can pick during onboarding without
/// needing an image upload pipeline. Persisted as `AppUserProfile.avatarUrl`
/// using the `preset:<id>` scheme — see [UserAvatar]'s handling of that
/// prefix.
class AvatarPreset {
  const AvatarPreset(this.id, this.emoji, this.color);

  final String id;
  final String emoji;
  final Color color;

  String get storageValue => 'preset:$id';
}

const List<AvatarPreset> avatarPresets = [
  AvatarPreset('violet', '🎧', Color(0xFF6C63FF)),
  AvatarPreset('green', '🎵', Color(0xFF1DB954)),
  AvatarPreset('orange', '🔥', Color(0xFFFFA500)),
  AvatarPreset('pink', '🎤', Color(0xFFFF4D8D)),
  AvatarPreset('teal', '🌈', Color(0xFF14B8A6)),
  AvatarPreset('blue', '🎸', Color(0xFF3B82F6)),
  AvatarPreset('yellow', '⚡', Color(0xFFEAB308)),
  AvatarPreset('red', '👾', Color(0xFFFF4444)),
];

AvatarPreset? avatarPresetFromStorageValue(String? value) {
  if (value == null || !value.startsWith('preset:')) return null;
  final id = value.substring('preset:'.length);
  for (final preset in avatarPresets) {
    if (preset.id == id) return preset;
  }
  return null;
}
