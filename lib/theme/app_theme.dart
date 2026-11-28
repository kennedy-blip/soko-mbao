import 'package:flutter/material.dart';

class AppTheme {
  static const modes = ['Cedar Obsidian','Daylight Mill','High-Contrast Sawmill'];
  static ThemeData build(String mode) {
    final light = mode == 'Daylight Mill';
    final high = mode == 'High-Contrast Sawmill';
    final seed = high ? const Color(0xFFFFC247) : const Color(0xFFD69A43);
    final scheme = ColorScheme.fromSeed(seedColor:seed,brightness:light?Brightness.light:Brightness.dark);
    final bg = light ? const Color(0xFFF2F0E9) : high ? const Color(0xFF080A0D) : const Color(0xFF151311);
    return ThemeData(
      useMaterial3:true, colorScheme:scheme, scaffoldBackgroundColor:bg,
      brightness:light?Brightness.light:Brightness.dark,
      appBarTheme:AppBarTheme(backgroundColor:bg,foregroundColor:light?const Color(0xFF24221D):Colors.white,elevation:0),
      cardTheme:CardThemeData(color:light?Colors.white.withValues(alpha:.76):const Color(0xFF24221F).withValues(alpha:.82),elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(22),side:BorderSide(color:scheme.outline.withValues(alpha:.25)))),
      inputDecorationTheme:InputDecorationTheme(filled:true,fillColor:scheme.surface.withValues(alpha:.65),border:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide(color:scheme.outline.withValues(alpha:.25))),enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(14),borderSide:BorderSide(color:scheme.outline.withValues(alpha:.25)))),
    );
  }
}
