import 'package:flutter/material.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class TextStyleAPP {
  static TextStyle textStyle(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context, listen: false);
    return TextStyle(
      fontSize: 12,
      color: currentTheme.isDarkTheme() ? Colors.white : Color(0xFF1A1A1A),
    );
  }
}

class TextStyleSubTitle {
  static TextStyle textStyle(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context, listen: false);
    return TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: currentTheme.isDarkTheme()
          ? Colors.white
          : const Color(0xFF1A1A1A),
    );
  }
}

class TextStyleTitle {
  static TextStyle textStyle(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context, listen: false);
    return TextStyle(
      fontSize: 25,
      fontWeight: FontWeight.bold,
      color: currentTheme.isDarkTheme()
          ? Colors.white
          : const Color(0xFF1A1A1A),
    );
  }
}
