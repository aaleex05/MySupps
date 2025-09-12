import 'package:flutter/material.dart';
import 'package:mysupps/core/custom_card.dart';

class CardList extends StatelessWidget {
  final List<Map<String, dynamic>> tarjetas;
  final Function(String id, bool tomado)? onMarcar;

  const CardList({required this.tarjetas, this.onMarcar, super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: tarjetas.length,
      itemBuilder: (context, index) {
        final tarjeta = tarjetas[index];
        return CustomCard(
          id: tarjeta['id'] ?? '', 
          nombre: tarjeta['nombre'] ?? '',
          nota: tarjeta['nota'] ?? '',
          icon: Icons.create,
          opciones: [tarjeta['forma'] ?? ''],
          dosis: tarjeta['dosis'] ?? '',
          horas: tarjeta['horas'] is String
              ? (tarjeta['horas'] as String).split(', ')
              : List<String>.from(tarjeta['horas'] ?? []),
          dias: tarjeta['dias'] is String
              ? (tarjeta['dias'] as String).split(', ')
              : List<String>.from(tarjeta['dias'] ?? []),
          onMarcar: onMarcar != null
              ? (String id, bool newValue) {
                  onMarcar!(id, newValue); 
                }
              : null,
          initialTomado: tarjeta['tomado'] ?? false, 
        );
      },
    );
  }
}