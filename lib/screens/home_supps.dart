import 'package:flutter/material.dart';
import 'package:mysupps/components/card_progress.dart';
import 'package:mysupps/components/mis_suplementos.dart';
import 'package:mysupps/components/rachas.dart';
import 'package:mysupps/components/welcome.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class HomeSupps extends StatefulWidget {
  const HomeSupps({super.key});

  @override
  State<HomeSupps> createState() => _HomeSuppsState();
}

class _HomeSuppsState extends State<HomeSupps> {
  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: currentTheme.isDarkTheme()
          ? Color(0xFF303030)
          : Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            WelcomeUser(),
            CardProgress(),
            Padding(
              padding: const EdgeInsets.only(top: 10, left: 20, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Rachas(
                    tipo: "racha",
                    subtitle: 'Días seguidos',
                    icon: Icon(Icons.calendar_today, size: 20, color: Colors.green),
                  ),
                  Rachas(
                    tipo: "pendientes",
                    subtitle: "Pendientes hoy",
                    icon: Icon(Icons.schedule, size: 20, color: Colors.blue),
                  ),
                ],
              ),
            ),
            Expanded(
              child: MisSuplementos(), 
            ),
          ],
        ),
      ),
    );
  }
}
