import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mysupps/components/rachas.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:mysupps/providers/user_provider.dart';
import 'package:provider/provider.dart';

String mes = '';


class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final currentTheme = Provider.of<ThemeProvider>(context);

    switch (userProvider.month) {
      case 1:
        mes = 'Enero';
        break;
      case 2:
        mes = 'Febrero';
        break;
      case 3:
        mes = 'Marzo';
        break;
      case 4:
        mes = 'Abril';
        break;
      case 5:
        mes = 'Mayo';
        break;
      case 6:
        mes = 'Junio';
        break;
      case 7:
        mes = 'Julio';
        break;
      case 8:
        mes = 'Agosto';
        break;
      case 9:
        mes = 'Septiembre';
        break;
      case 10:
        mes = 'Octubre';
        break;
      case 11:
        mes = 'Noviembre';
        break;
      case 12:
        mes = 'Diciembre';
        break;
      default:
        mes = '';
    }
    return Scaffold(
      backgroundColor: currentTheme.isDarkTheme()
          ? Color(0xFF303030)
          : Colors.white,
      appBar: AppBar(
        title: Text(
          'Mi Perfil',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: currentTheme.isDarkTheme()
                ? Colors.white
                : Color(0xFF1A1A1A),
          ),
        ),
        backgroundColor: currentTheme.isDarkTheme()
            ? Color(0xFF303030)
            : Colors.white,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Container(
                  decoration: CardStyle.boxDecoration(context),
                  width: double.infinity,
                  height: 120,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 25),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: currentTheme.isDarkTheme()
                              ? Colors.white
                              : Color(0xFF1A1A1A),
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: currentTheme.isDarkTheme()
                                ? Color(0xFF1A1A1A)
                                : Colors.white,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${userProvider.name}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: currentTheme.isDarkTheme()
                                      ? const Color(0xFFB4B4B4)
                                      : Color(0xFF1A1A1A),
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                FirebaseAuth.instance.currentUser?.email ?? '',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: currentTheme.isDarkTheme()
                                      ? const Color(0xFFB4B4B4)
                                      : Color(0xFF1A1A1A),
                                ),
                              ),
                              SizedBox(height: 5),
                              Container(
                                alignment: Alignment.center,
                                width: 190,
                                height: 20,
                                decoration: BoxDecoration(
                                  color: currentTheme.isDarkTheme()
                                      ? const Color(0xFFB4B4B4)
                                      : const Color(0xFF1A1A1A),
                                  borderRadius: BorderRadius.circular(20),
                                ),

                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.stars,
                                      size: 16,
                                      color: currentTheme.isDarkTheme()
                                          ? Color(0xFF1A1A1A)
                                          : Colors.white,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      'Miembro desde $mes ${userProvider.year}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: currentTheme.isDarkTheme()
                                            ? Color(0xFF1A1A1A)
                                            : Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Rachas(
                      tipo: "activo",
                      subtitle: "Días activo",
                      icon: Icon(Icons.schedule, size: 20, color: const Color.fromARGB(255, 20, 117, 196)),
                    ),
                Rachas(
                  tipo: "racha",
                  subtitle: 'Racha actual',
                  icon: Icon(
                    Icons.calendar_today,
                    size: 20,
                    color: const Color.fromARGB(255, 132, 6, 182),
                  ),
                ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
