import 'dart:ui';

import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class AppColors {
  static Color textPrimary(context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return currentTheme.isDarkTheme()
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF1A1A1A); // Black
  }

  static const textSecondary = Color(0xFF555555); // Grey
  static const backgroundColor = Color(0xFFEEEDEB); // Light Blue
  static const backgroundGreen = Color(0xFFF0FDF4);
  static const borderGreen = Color(0xFF6CFF9F);

  static const backgroundComponent = Color(0xFFFFFFFF); // Light Green
}
