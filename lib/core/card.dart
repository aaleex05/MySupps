import 'package:flutter/material.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class CardStyle {
  static BoxDecoration boxDecoration(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return BoxDecoration(
      color: currentTheme.isDarkTheme()
          ? Color(0xFF1A1A1A)
          : Color(0xA6D1D1D1),
      borderRadius: BorderRadius.all(Radius.circular(13)),
    );
  }
}
