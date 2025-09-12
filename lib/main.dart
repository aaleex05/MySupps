import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mysupps/providers/login_provider.dart';
import 'package:mysupps/providers/register_provider.dart';
import 'package:mysupps/providers/supp_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:mysupps/providers/user_provider.dart';
import 'package:mysupps/screens/addsupps_page.dart';
import 'package:mysupps/screens/home_supps.dart';
import 'package:mysupps/screens/login.dart';
import 'package:mysupps/screens/perfil_page.dart';
 import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  const AndroidInitializationSettings androidInitSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initSettings = InitializationSettings(
    android: androidInitSettings,
  );
  await flutterLocalNotificationsPlugin.initialize(initSettings);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => SuplementoService()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  final VoidCallback? crearRecordatorio;
  const MainApp({super.key, this.crearRecordatorio});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  List<Map<String, String>> tarjetas = [];
  ThemeProvider themeChangeProvider = ThemeProvider();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    getCurrentAppTheme();
  }

  void getCurrentAppTheme() async {
    themeChangeProvider.setTheme = await themeChangeProvider.themePreference
        .getTheme();
  }

  final List<Widget> _pages = [HomeSupps(), AddSuppsPage(), PerfilPage()];

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, asyncSnapshot) {
          if (!asyncSnapshot.hasData) {
            return Login();
          }
          return Scaffold(
            backgroundColor: Colors.white,
            body: _pages[_selectedIndex],
            bottomNavigationBar: NavigationBar(
              labelTextStyle: WidgetStateProperty.all(
                TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : Color(0xFF1A1A1A),
                ),
              ),
              backgroundColor: currentTheme.isDarkTheme()
                  ? Color(0xFF1A1A1A)
                  : Colors.white,
              indicatorColor: currentTheme.isDarkTheme()
                  ? const Color.fromARGB(64, 255, 255, 255)
                  : Color.fromARGB(71, 26, 26, 26),
              selectedIndex: _selectedIndex,
              onDestinationSelected: (int index) async {
                setState(() {
                  _selectedIndex = index;
                });
              },
              destinations: <NavigationDestination>[
                NavigationDestination(
                  icon: Icon(
                    Icons.home,
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
                  ),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(
                    Icons.add,
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
                  ),
                  label: 'Agregar',
                ),
                NavigationDestination(
                  icon: Icon(
                    Icons.person,
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
                  ),
                  label: 'Perfil',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
