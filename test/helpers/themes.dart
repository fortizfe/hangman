import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Every theme the app ships, named, for tests that must hold in all of them
/// (no scroll, controls inside the safe area, contrast guidelines).
final allThemes = <(String, ThemeData)>[
  ('Bloques light', AppTheme.light()),
  ('Bloques dark', AppTheme.dark()),
  ('Papel light', AppTheme.paperLight()),
  ('Papel dark', AppTheme.paperDark()),
  ('Cristal light', AppTheme.glassLight()),
  ('Cristal dark', AppTheme.glassDark()),
  ('Constelación light', AppTheme.constellationLight()),
  ('Constelación dark', AppTheme.constellationDark()),
];

/// One theme per style, for the layout matrices (every screen on every
/// supported viewport): light and dark share the same layout, so the dark
/// ones only run where colours matter (contrast guidelines).
final layoutThemes = <(String, ThemeData)>[
  ('Bloques', AppTheme.light()),
  ('Papel', AppTheme.paperLight()),
  ('Cristal', AppTheme.glassLight()),
  ('Constelación', AppTheme.constellationLight()),
];
