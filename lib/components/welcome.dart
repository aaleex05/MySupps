import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:mysupps/core/theme_preferences.dart';
import 'package:mysupps/providers/register_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:mysupps/providers/user_provider.dart';
import 'package:mysupps/screens/login.dart';
import 'package:provider/provider.dart';

class WelcomeUser extends StatefulWidget {
  const WelcomeUser({super.key});

  @override
  State<WelcomeUser> createState() => _WelcomeUserState();
}

class _WelcomeUserState extends State<WelcomeUser> {
  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    final registerProvider = Provider.of<RegisterProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    return Padding(
      padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: currentTheme.isDarkTheme()
                  ? Color(0xFF1A1A1A)
                  : Color(0xA6D1D1D1),
              child: Icon(
                Icons.person,
                size: 24,
                color: currentTheme.isDarkTheme()
                    ? Colors.white
                    : Color(0xFF1A1A1A),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¡Hola ${userProvider.name} !',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : Color(0xFF1A1A1A),
                ),
              ),
              Text(
                'Mantén tu rutina saludable',
                style: TextStyle(
                  fontSize: 12,
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
          Spacer(),
          FlutterSwitch(
            value: currentTheme.isDarkTheme(),
            onToggle: (value) {
              String newTheme = value
                  ? ThemePreference.dark
                  : ThemePreference.light;
              currentTheme.setTheme = newTheme;
            },
            activeIcon: Icon(
              Icons.nightlight_round,
              color: Colors.white,
              size: 190,
            ),
            inactiveIcon: Icon(
              Icons.sunny,
              color: Color(0xFF1A1A1A),
              size: 190,
            ),
            activeToggleColor: Color(0xFF1A1A1A),
            activeColor: Colors.white,
            inactiveToggleColor: Colors.white,
            inactiveColor: Color(0xFF1A1A1A),
            width: 60,
            height: 30,
          ),
          IconButton(
            icon: Icon(
              Icons.logout_outlined,
              color: currentTheme.isDarkTheme()
                  ? Colors.white
                  : Color(0xFF1A1A1A),
            ),
            onPressed: () async {
              await registerProvider.logoutUser();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Login()),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
