import 'package:flutter/material.dart';
import 'package:mysupps/components/addsupps_days.dart';
import 'package:mysupps/components/addsupps_form.dart';
import 'package:mysupps/components/addsupps_schedules.dart';
import 'package:mysupps/core/button_style.dart';
import 'package:mysupps/providers/supp_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class AddSuppsPage extends StatefulWidget {
  final VoidCallback? crearRecordatorio;
  const AddSuppsPage({super.key, this.crearRecordatorio});

  @override
  State<AddSuppsPage> createState() => _AddSuppsPageState();
}

int convertirDiaASemana(String dia) {
  switch (dia.toLowerCase()) {
    case 'lunes':
      return DateTime.monday;
    case 'martes':
      return DateTime.tuesday;
    case 'miércoles':
    case 'miercoles':
      return DateTime.wednesday;
    case 'jueves':
      return DateTime.thursday;
    case 'viernes':
      return DateTime.friday;
    case 'sábado':
    case 'sabado':
      return DateTime.saturday;
    case 'domingo':
      return DateTime.sunday;
    default:
      return DateTime.monday;
  }
}

class _AddSuppsPageState extends State<AddSuppsPage> {
  final GlobalKey<CardFormState> formKey = GlobalKey<CardFormState>();

  Set<String> horasSelecionadas = {};
  Set<String> diasSelecionados = {};

  bool errorHorarios = false;
  bool errorDias = false;

  @override
  Widget build(BuildContext context) {
    final suplementoService = Provider.of<SuplementoService>(
      context,
      listen: false,
    );

    void agregarTarjeta(Map<String, dynamic> tarjeta) async {
      await suplementoService.agregarSuplemento(tarjeta);
      if (context.mounted) {
        Navigator.pop(context);
      }
    }

    void validarYenviar() async {
      setState(() {
        errorHorarios = horasSelecionadas.isEmpty;
        errorDias = diasSelecionados.isEmpty;
      });

      if (!errorHorarios && !errorDias) {
        for (int i = 0; i < horasSelecionadas.length; i++) {
          final hora = horasSelecionadas.elementAt(i);

          for (final dia in diasSelecionados) {
            final int weekday = convertirDiaASemana(dia);

            final partesHora = hora.split(':');
            final horaNoti = int.parse(partesHora[0]);
            final minutoNoti = int.parse(partesHora[1]);

            final now = DateTime.now();
            DateTime fechaNoti = DateTime(
              now.year,
              now.month,
              now.day,
              horaNoti,
              minutoNoti,
            );

            while (fechaNoti.weekday != weekday || fechaNoti.isBefore(now)) {
              fechaNoti = fechaNoti.add(Duration(days: 1));
            }
          }
        }

        if (widget.crearRecordatorio != null) {
          widget.crearRecordatorio!();
        }

        formKey.currentState?.submit(
          horas: horasSelecionadas,
          dias: diasSelecionados,
        );

        suplementoService.totalSuplementos += 1;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Por favor selecciona todos los campos',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      }
    }

    final currentTheme = Provider.of<ThemeProvider>(context);
    return Scaffold(
      backgroundColor: currentTheme.isDarkTheme()
          ? Color(0xFF303030)
          : Colors.white,
      appBar: AppBar(
        title: const Text(
          'Agregar Suplemento',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: currentTheme.isDarkTheme()
            ? Color(0xFF303030)
            : Colors.white,
        foregroundColor: currentTheme.isDarkTheme()
            ? Colors.white
            : Color(0xFF303030),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CardForm(key: formKey, onAdd: agregarTarjeta),
              SizedBox(height: 10),
              CardSchedules(
                onChanged: (horas) {
                  setState(() {
                    horasSelecionadas = horas;
                    if (horasSelecionadas.isNotEmpty) errorHorarios = false;
                  });
                },
              ),
              SizedBox(height: 10),
              AddSuppsDays(
                onChanged: (dias) {
                  setState(() {
                    diasSelecionados = dias;
                    if (diasSelecionados.isNotEmpty) errorDias = false;
                  });
                },
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    validarYenviar();
                  },
                  style: StyleButton.buttonStyle(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add,
                        color: currentTheme.isDarkTheme()
                            ? Colors.white
                            : Color(0xFF1A1A1A),
                      ),
                      SizedBox(width: 15),
                      Text(
                        'Crear Recordatorio',
                        style: TextStyle(
                          color: currentTheme.isDarkTheme()
                              ? Colors.white
                              : Color(0xFF1A1A1A),
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
