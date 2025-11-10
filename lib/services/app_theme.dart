
import 'package:flutter/material.dart';

class AppTheme {
  // Palette (approx from your screenshots)
  // Backgrounds
  static const Color bg = Color(0xFF0F1216);        // main background (charcoal)
  static const Color panel = Color(0xFF161B22);     // card/panel
  static const Color panelAlt = Color(0xFF1C2330);  // alt panel / hover
  static const Color stroke = Color(0xFF2A3442);    // outlines/dividers

  // Accents
  static const Color gold = Color(0xFFF3C761);      // primary accent (buttons/outline)
  static const Color goldSoft = Color(0x99F3C761);  // soft variant
  static const Color cyan = Color(0xFF11C5BB);      // secondary accent (toggles/tags)
  static const Color success = Color(0xFF2BD17E);
  static const Color danger = Color(0xFFFF6363);

  // Text
  static const Color text = Color(0xFFE6E8EC);
  static const Color textDim = Color(0xFFB8C0CC);
  static const Color textMuted = Color(0xFF8893A3);

 
  static ThemeData light() {
    return ThemeData(
      primarySwatch: Colors.blue,
      brightness: Brightness.light,
    );
  }
  static ThemeData dark() {
    final base = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      scaffoldBackgroundColor: bg,
      fontFamily: 'Roboto',
      colorScheme: const ColorScheme.dark(
        primary: gold,
        surface: panel,
        secondary: cyan,
        error: danger,
        onPrimary: Colors.black,
        onSurface: text,
      ),
    );

    return base.copyWith(
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: text,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        color: panel,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: stroke),
        ),
        margin: const EdgeInsets.all(8),
      ),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: panelAlt,
        labelStyle: TextStyle(color: textDim),
        hintStyle: TextStyle(color: textMuted),
        contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: goldSoft, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: gold, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: danger, width: 1.6),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: danger, width: 1.8),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: gold,
          foregroundColor: Colors.black,
          minimumSize: const Size(48, 48),
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: panelAlt,
          foregroundColor: text,
          side: const BorderSide(color: stroke),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: text),
        bodySmall: TextStyle(color: textDim),
        titleMedium: TextStyle(color: text),
      ),
      dividerColor: stroke,
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: bg,
        selectedItemColor: gold,
        unselectedItemColor: textMuted,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        elevation: 8,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? cyan : textMuted),
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? cyan.withOpacity(.3) : stroke),
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: textDim,
        textColor: text,
      ),
    );
  }
}
