import 'package:flutter/material.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';


class PillStyle {
  static BoxDecoration boxDecoration(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context, listen: false);
    return BoxDecoration(
      color: currentTheme.isDarkTheme()
          ? Colors.white
          : const Color(0xFF1A1A1A),
      borderRadius: BorderRadius.circular(10),
    );
  }
}