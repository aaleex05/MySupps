import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mysupps/core/app_colors.dart';
import 'package:mysupps/providers/supp_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomCard extends StatefulWidget {
  final String id;
  final String nombre;
  final String nota;
  final IconData? icon;
  final List<String> opciones;
  final String dosis;
  final List<String> horas;
  final List<String> dias;
  final Function(String id, bool newValue)? onMarcar;
  final bool initialTomado;

  const CustomCard({
    required this.id,
    required this.nombre,
    required this.nota,
    required this.icon,
    required this.opciones,
    required this.dosis,
    required this.horas,
    required this.dias,
    this.onMarcar,
    this.initialTomado = false,
    super.key,
  });

  @override
  State<CustomCard> createState() => _CustomCardState();
}

const Map<String, int> diaOrden = {
  'L': DateTime.monday,
  'M': DateTime.tuesday,
  'X': DateTime.wednesday,
  'J': DateTime.thursday,
  'V': DateTime.friday,
  'S': DateTime.saturday,
  'D': DateTime.sunday,
};

const Map<String, String> diaCompleto = {
  'L': 'Lunes',
  'M': 'Martes',
  'X': 'Miércoles',
  'J': 'Jueves',
  'V': 'Viernes',
  'S': 'Sábado',
  'D': 'Domingo',
};

class _CustomCardState extends State<CustomCard> {
  late bool marcado;
  bool isUpdating = false;

  @override
  void initState() {
    super.initState();
    marcado = widget.initialTomado;
  }

  String obtenerProximaSup(List<String> dias, List<String> horas) {
    final hoy = DateTime.now();
    final hoySemana = hoy.weekday;

    List<String> diasOrdenados = List.from(dias);
    diasOrdenados.sort((a, b) {
      final diaA = diaOrden[a]!;
      final diaB = diaOrden[b]!;
      final distanciaA = (diaA - hoySemana + 7) % 7;
      final distanciaB = (diaB - hoySemana + 7) % 7;
      return distanciaA.compareTo(distanciaB);
    });

    final proximoDiaAbrev = diasOrdenados.isNotEmpty ? diasOrdenados.first : '';
    final proximoDia = diaCompleto[proximoDiaAbrev] ?? proximoDiaAbrev;
    final hora = horas.isNotEmpty ? horas.first : '';

    return '$proximoDia $hora';
  }

  @override
  Widget build(BuildContext context) {
    final suplementoService = Provider.of<SuplementoService>(context);
    final currentTheme = Provider.of<ThemeProvider>(context);

    return Dismissible(
      key: Key(widget.id),
      direction: DismissDirection.endToStart,
      background: Container(
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.all(Radius.circular(13)),
        ),
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.only(left: 70),
        margin: EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.only(right: 60),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Icon(Icons.delete, color: Colors.white, size: 30)],
          ),
        ),
      ),
      onDismissed: (direction) async {
        suplementoService.eliminarSuplemento(widget.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Suplemento ${widget.nombre} eliminado'),
            action: SnackBarAction(
              label: 'Deshacer',
              onPressed: () {
                suplementoService.restaurarSuplemento();
              },
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: marcado
              ? currentTheme.isDarkTheme()
                    ? const Color.fromARGB(162, 0, 255, 76)
                    : const Color.fromARGB(255, 82, 199, 85)
              : currentTheme.isDarkTheme()
              ? Colors.white
              : Color(0xFF1A1A1A),
          borderRadius: BorderRadius.all(Radius.circular(13)),
          border: Border.all(
            color: marcado
                ? AppColors.borderGreen
                : Color.fromARGB(0, 255, 255, 255),
            width: 0.5,
          ),
        ),
        margin: EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: EdgeInsets.only(left: 15, right: 20, top: 15, bottom: 15),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          widget.nombre,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: currentTheme.isDarkTheme()
                                ? Color(0xFF1A1A1A)
                                : Colors.white,
                          ),
                        ),
                        SizedBox(width: 10),
                        Icon(
                          marcado
                              ? Icons.check_circle_outline_outlined
                              : Icons.error_outline,
                          color: marcado
                              ? (currentTheme.isDarkTheme()
                                    ? const Color.fromARGB(255, 86, 248, 92)
                                    : Color.fromARGB(255, 134, 255, 170))
                              : Colors.deepOrange,
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Container(
                            decoration: BoxDecoration(
                              color: currentTheme.isDarkTheme()
                                  ? const Color(0xFF1A1A1A)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: 120,
                            height: 20,
                            alignment: Alignment.center,
                            child: Text(
                              '7 días seguidos',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textPrimary(context),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          widget.dosis,
                          style: TextStyle(
                            fontSize: 12,
                            color: currentTheme.isDarkTheme()
                                ? Color(0xFF1A1A1A)
                                : Colors.white
                          ),
                        ),
                        Text(
                          widget.nota == '' ? '' : ' • ',
                          style: TextStyle(
                            fontSize: 12,
                            color: currentTheme.isDarkTheme()
                                ? Color(0xFF1A1A1A)
                                : Colors.white
                          ),
                        ),
                        Text(
                          widget.nota,
                          style: TextStyle(
                            fontSize: 12,
                            color: currentTheme.isDarkTheme()
                                ? Color(0xFF1A1A1A)
                                : Colors.white
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Row(
                        children: [
                          Text(
                            marcado
                                ? 'Próxima dosis: ${obtenerProximaSup(widget.dias, widget.horas)}'
                                : 'Dosis pendiente',
                            style: TextStyle(
                              color: currentTheme.isDarkTheme()
                                  ? const Color(0xFF1A1A1A)
                                  : Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 70,
                height: 33,
                child: !marcado
                    ? FloatingActionButton.extended(
                        heroTag: null,
                        backgroundColor: currentTheme.isDarkTheme()
                            ? Color(0xFF1A1A1A)
                            : Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                        ),
                        onPressed: isUpdating
                            ? null
                            : () async {
                                final newMarcadoValue = !marcado;
                                setState(() {
                                  marcado = newMarcadoValue;
                                  isUpdating = true;
                                });
                                try {
                                  final uid =
                                      FirebaseAuth.instance.currentUser?.uid;
                                  if (uid != null) {
                                    await FirebaseFirestore.instance
                                        .collection('users')
                                        .doc(uid)
                                        .collection('suplementos')
                                        .doc(widget.id)
                                        .update({
                                          'tomado': newMarcadoValue,
                                          'fecha': Timestamp.now(),
                                        });
                                  }
                                  final prefs =
                                      await SharedPreferences.getInstance();
                                  await prefs.setBool(
                                    'marcado_${widget.nombre}',
                                    newMarcadoValue,
                                  );

                                  if (widget.onMarcar != null) {
                                    widget.onMarcar!(
                                      widget.id,
                                      newMarcadoValue,
                                    );
                                  }
                                } catch (e) {
                                  setState(() {
                                    marcado = !newMarcadoValue;
                                  });
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Error al actualizar, intenta de nuevo',
                                        ),
                                      ),
                                    );
                                  }
                                } finally {
                                  setState(() {
                                    isUpdating = false;
                                  });
                                }
                              },
                        label: isUpdating
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                'Marcar',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: currentTheme.isDarkTheme()
                                      ? Colors.white
                                      : Color(0xFF1A1A1A),
                                ),
                              ),
                      )
                    : SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
