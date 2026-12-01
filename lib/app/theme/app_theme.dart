import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const cornerRadius = 16.0;

  static const _accent = Color(0xFFC2500C);
  static const _cream = Color(0xFFFAF6F1);
  static const _sand = Color(0xFFF1ECE6);
  static const _outline = Color(0xFFEADFD3);
  static const _peach = Color(0xFFFDE8D8);
  static const _onPeach = Color(0xFF7A3000);
  static const _ink = Color(0xFF2B2118);
  static const _mutedInk = Color(0xFF6F6258);

  static final warmLight = _build(
    ColorScheme.fromSeed(seedColor: _accent).copyWith(
      primary: _accent,
      onPrimary: Colors.white,
      primaryContainer: _peach,
      onPrimaryContainer: _onPeach,
      secondaryContainer: _peach,
      onSecondaryContainer: _onPeach,
      surface: _cream,
      onSurface: _ink,
      onSurfaceVariant: _mutedInk,
      surfaceContainerLow: Colors.white,
      surfaceContainer: Colors.white,
      surfaceContainerHighest: _sand,
      outlineVariant: _outline,
    ),
  );

  static ThemeData _build(ColorScheme colors) {
    final corners = BorderRadius.circular(cornerRadius);
    final roundedShape = RoundedRectangleBorder(borderRadius: corners);
    OutlineInputBorder inputBorder(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: corners,
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return ThemeData(
      colorScheme: colors,
      scaffoldBackgroundColor: colors.surface,
      appBarTheme: AppBarThemeData(
        centerTitle: false,
        scrolledUnderElevation: 0,
        backgroundColor: colors.surface,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: colors.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: corners,
          side: BorderSide(color: colors.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, 48),
          shape: roundedShape,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surfaceContainerLow,
        border: inputBorder(colors.outlineVariant),
        enabledBorder: inputBorder(colors.outlineVariant),
        focusedBorder: inputBorder(colors.primary, 2),
        errorBorder: inputBorder(colors.error),
        focusedErrorBorder: inputBorder(colors.error, 2),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceContainerLow,
        selectedColor: colors.primaryContainer,
        side: BorderSide(color: colors.outlineVariant),
        shape: const StadiumBorder(),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        backgroundColor: colors.surface,
      ),
      dialogTheme: DialogThemeData(backgroundColor: colors.surfaceContainer),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
