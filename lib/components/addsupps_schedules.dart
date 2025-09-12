import 'package:flutter/material.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/core/text_styles.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class CardSchedules extends StatefulWidget {
  final Function(Set<String>) onChanged;

  const CardSchedules({super.key, required this.onChanged});

  @override
  State<CardSchedules> createState() => CardSchedulesState();
}

class CardSchedulesState extends State<CardSchedules> {
  final List<String> horas = [
    '06:00',
    '08:00',
    '10:00',
    '12:00',
    '14:00',
    '16:00',
    '18:00',
    '20:00',
    '22:00',
  ];
  Set<String> seleccionadas = {};

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return Container(
      decoration: CardStyle.boxDecoration(context),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
                  ),
                  SizedBox(width: 10),
                  Text('Horarios', style: TextStyleTitle.textStyle(context)),
                ],
              ),
              Text(
                'Selecciona los horarios para tomar este suplemento',
                style: TextStyleAPP.textStyle(context),
              ),
              SizedBox(height: 20),
              Center(
                child: Wrap(
                  spacing: 10, // Espacio horizontal entre botones
                  runSpacing: 10, // Espacio vertical entre filas
                  children: [
                    for (var hora in horas)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (seleccionadas.contains(hora)) {
                              seleccionadas.remove(hora);
                            } else {
                              seleccionadas.add(hora);
                            }
                            widget.onChanged(seleccionadas);
                          });
                        },

                        child: Container(
                          width: 106,
                          height: 35,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: seleccionadas.contains(hora)
                                ? currentTheme.isDarkTheme()
                                      ? Colors.white
                                      : Color(0xFF1A1A1A)
                                : currentTheme.isDarkTheme()
                                ? Color(0xFF1A1A1A)
                                : Color(0xA6C4C4C4),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: seleccionadas.length == 10
                                  ? currentTheme.isDarkTheme()
                                        ? Color(0xFF1A1A1A)
                                        : Color(0xFFE4E4E7)
                                  : currentTheme.isDarkTheme()
                                  ? Colors.white
                                  : Color(0xFF1A1A1A),
                            ),
                          ),

                          child: Text(
                            hora,
                            style: TextStyle(
                              color: seleccionadas.contains(hora)
                                  ? currentTheme.isDarkTheme()
                                        ? Color(0xFF1A1A1A)
                                        : Colors.white
                                  : currentTheme.isDarkTheme()
                                  ? Colors.white
                                  : Color(0xFF1A1A1A),
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    Center(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: currentTheme.isDarkTheme()
                              ? Colors.white
                              : Color(0xFF1A1A1A),
                          foregroundColor: currentTheme.isDarkTheme()
                              ? Color(0xFF1A1A1A)
                              : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            if (seleccionadas.length == horas.length) {
                              seleccionadas.clear();
                            } else {
                              seleccionadas = horas.toSet();
                            }
                            widget.onChanged(seleccionadas);
                          });
                        },
                        child: Text(
                          'Durante el día',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
