import 'package:material_ui/material_ui.dart';

/// Kawaii colour roles. Text on any pastel fill uses [onPastel].
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.background,
    required this.surface,
    required this.ink,
    required this.onPastel,
    required this.pink,
    required this.mint,
    required this.lavender,
    required this.butter,
    required this.face,
    required this.muted,
    required this.focusRing,
    required this.error,
    required this.onError,
  });

  static const light = AppPalette(
    background: Color(0xFFFFF6EC),
    surface: Color(0xFFFFFFFF),
    ink: Color(0xFF3D2C4A),
    onPastel: Color(0xFF3D2C4A),
    pink: Color(0xFFFFB3C8),
    mint: Color(0xFFA8E6CF),
    lavender: Color(0xFFCDB4FF),
    butter: Color(0xFFFFE08A),
    face: Color(0xFFFFFFFF),
    muted: Color(0xFFE9E1EF),
    focusRing: Color(0xFF7B4FD6),
    error: Color(0xFFB3261E),
    onError: Color(0xFFFFFFFF),
  );

  static const dark = AppPalette(
    background: Color(0xFF2A2233),
    surface: Color(0xFF3A3046),
    ink: Color(0xFFFFF6EC),
    onPastel: Color(0xFF3D2C4A),
    pink: Color(0xFFFFB3C8),
    mint: Color(0xFFA8E6CF),
    lavender: Color(0xFFCDB4FF),
    butter: Color(0xFFFFE08A),
    face: Color(0xFFFFF6EC),
    muted: Color(0xFF4A3F57),
    focusRing: Color(0xFFCDB4FF),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
  );

  final Color background;
  final Color surface;
  final Color ink;
  final Color onPastel;
  final Color pink;
  final Color mint;
  final Color lavender;
  final Color butter;

  /// Fill of the hangman's head; light in both themes so the face shows.
  final Color face;

  /// Quiet fill for things already used, like a missed keyboard letter.
  final Color muted;
  final Color focusRing;
  final Color error;
  final Color onError;

  /// Quiet border for controls: the ink at 16 %.
  Color get hairline => ink.withValues(alpha: 0.16);

  @override
  AppPalette copyWith({
    Color? background,
    Color? surface,
    Color? ink,
    Color? onPastel,
    Color? pink,
    Color? mint,
    Color? lavender,
    Color? butter,
    Color? face,
    Color? muted,
    Color? focusRing,
    Color? error,
    Color? onError,
  }) {
    return AppPalette(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      ink: ink ?? this.ink,
      onPastel: onPastel ?? this.onPastel,
      pink: pink ?? this.pink,
      mint: mint ?? this.mint,
      lavender: lavender ?? this.lavender,
      butter: butter ?? this.butter,
      face: face ?? this.face,
      muted: muted ?? this.muted,
      focusRing: focusRing ?? this.focusRing,
      error: error ?? this.error,
      onError: onError ?? this.onError,
    );
  }

  @override
  AppPalette lerp(AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      onPastel: Color.lerp(onPastel, other.onPastel, t)!,
      pink: Color.lerp(pink, other.pink, t)!,
      mint: Color.lerp(mint, other.mint, t)!,
      lavender: Color.lerp(lavender, other.lavender, t)!,
      butter: Color.lerp(butter, other.butter, t)!,
      face: Color.lerp(face, other.face, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      focusRing: Color.lerp(focusRing, other.focusRing, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
    );
  }
}
