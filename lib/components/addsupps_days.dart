import 'package:flutter/material.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/core/text_styles.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class AddSuppsDays extends StatefulWidget {
  final Function(Set<String>) onChanged;
  const AddSuppsDays({super.key, required this.onChanged});

  @override
  State<AddSuppsDays> createState() => AddsuppsDaysState();
}

class AddsuppsDaysState extends State<AddSuppsDays> {
  final List<String> dias = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  Set<String> seleccionadas = {};

  void seleccionarTodos() {
    setState(() {
      seleccionadas = dias.toSet();
      widget.onChanged(seleccionadas);
    });
  }

  void seleccionarLaborales() {
    setState(() {
      seleccionadas = {'L', 'M', 'X', 'J', 'V'};
      widget.onChanged(seleccionadas);
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return Container(
      decoration: CardStyle.boxDecoration(context),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : Color(0xFF1A1A1A),
                ),
                SizedBox(width: 10),
                Text(
                  'Días de la Semana',
                  style: TextStyleTitle.textStyle(context),
                ),
              ],
            ),
            SizedBox(height: 5),
            Text(
              '¿Qué días quieres tomar este suplemento?',
              style: TextStyleAPP.textStyle(context),
            ),
            SizedBox(height: 20),
            Wrap(
              spacing: 9,
              alignment: WrapAlignment.center,
              children: [
                for (var dia in dias)
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        seleccionadas.contains(dia)
                            ? seleccionadas.remove(dia)
                            : seleccionadas.add(dia);
                        widget.onChanged(seleccionadas);
                      });
                    },
                    child: Container(
                      height: 40,
                      width: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: seleccionadas.contains(dia)
                            ? currentTheme.isDarkTheme()
                                  ? Colors.white
                                  : Color(0xFF1A1A1A)
                            : currentTheme.isDarkTheme()
                            ? Color(0xFF1A1A1A)
                            : Color(0xA6C4C4C4),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: seleccionadas.contains(dia)
                              ? currentTheme.isDarkTheme()
                                    ? Color(0xFFE4E4E7)
                                    : Color(0xFF1A1A1A)
                              : currentTheme.isDarkTheme()
                              ? Colors.white
                              : Color(0xFF1A1A1A),
                        ),
                      ),
                      child: Text(
                        dia,
                        style: TextStyle(
                          color: seleccionadas.contains(dia)
                              ? currentTheme.isDarkTheme()
                                    ? Color(0xFF1A1A1A)
                                    : Colors.white
                              : currentTheme.isDarkTheme()
                              ? Colors.white
                              : Color(0xFF1A1A1A),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: [
                GestureDetector(
                  onTap: seleccionarTodos,
                  child: Container(
                    height: 40,
                    width: 130,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: seleccionadas.length == 7
                          ? currentTheme.isDarkTheme()
                                ? Colors.white
                                : Color(0xFF1A1A1A)
                          : currentTheme.isDarkTheme()
                          ? Color(0xFF1A1A1A)
                          : Color(0xA6C4C4C4),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: seleccionadas.length == 7
                            ? currentTheme.isDarkTheme()
                                  ? Color(0xFFE4E4E7)
                                  : Color(0xFF1A1A1A)
                            : currentTheme.isDarkTheme()
                            ? Color(0xFFE4E4E7)
                            : Color(0xFF1A1A1A),
                      ),
                    ),
                    child: Text(
                      'Todos los días',
                      style: TextStyle(
                        color: seleccionadas.length == 7
                            ? currentTheme.isDarkTheme()
                                  ? Color(0xFF1A1A1A)
                                  : Colors.white
                            : currentTheme.isDarkTheme()
                            ? Colors.white
                            : Color(0xFF1A1A1A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: seleccionarLaborales,
                  child: Container(
                    height: 40,
                    width: 150,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                          seleccionadas.length == 5 &&
                              seleccionadas.containsAll({
                                'L',
                                'M',
                                'X',
                                'J',
                                'V',
                              })
                          ? currentTheme.isDarkTheme()
                                ? Colors.white
                                : Color(0xFF1A1A1A)
                          : currentTheme.isDarkTheme()
                          ? Color(0xFF1A1A1A)
                          : Color(0xA6C4C4C4),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color:
                            seleccionadas.length == 5 &&
                                seleccionadas.containsAll({
                                  'L',
                                  'M',
                                  'X',
                                  'J',
                                  'V',
                                })
                            ? currentTheme.isDarkTheme()
                                  ? Color(0xFF1A1A1A)
                                  : Color(0xFFE4E4E7)
                            : currentTheme.isDarkTheme()
                            ? Colors.white
                            : Color(0xFF1A1A1A),
                      ),
                    ),
                    child: Text(
                      'Solo dias laborales',
                      style: TextStyle(
                        color:
                            seleccionadas.length == 5 &&
                                seleccionadas.containsAll({
                                  'L',
                                  'M',
                                  'X',
                                  'J',
                                  'V',
                                })
                            ? currentTheme.isDarkTheme()
                                  ? Color(0xFF1A1A1A)
                                  : Colors.white
                            : currentTheme.isDarkTheme()
                            ? Colors.white
                            : Color(0xFF1A1A1A),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
