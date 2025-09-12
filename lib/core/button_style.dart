import 'package:flutter/material.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class StyleButton {
  static ButtonStyle buttonStyle(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return ButtonStyle(
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      backgroundColor: WidgetStateProperty.all(
        currentTheme.isDarkTheme()
            ? Color(0xFF1A1A1A)
            : const Color(0xA6C4C4C4),
      ),
    );
  }
}

class ButtonSchedule {
  static final ButtonStyle buttonStyle = ButtonStyle(
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(
          color: const Color(0xFFE4E4E7),
          width: 1
        )
      ),
    ),
    backgroundColor: WidgetStateProperty.all(const Color.fromARGB(255, 255, 255, 255)),
  );
}


class ButtonDays {
  static BoxDecoration boxDecoration({
    required List<dynamic> seleccionadas,
    required List<dynamic> dias,
  }) {
    return BoxDecoration(
      color: seleccionadas.length == dias.length
          ? const Color(0xFF1A1A1A)
          : Colors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: seleccionadas.length == dias.length
            ? const Color(0xFF1A1A1A)
            : const Color(0xFFE4E4E7),
      ),
    );
  }
}