import 'package:flutter/material.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/providers/supp_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class Rachas extends StatelessWidget {
  final String tipo;
  final String subtitle;
  final Icon? icon;

  const Rachas({
    super.key,
    required this.tipo,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    final suplementoService = Provider.of<SuplementoService>(context, listen: false);

    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: suplementoService.suplementosStream,
      builder: (context, snapshot) {
        int numero = 0;

        if (snapshot.hasData) {
          final suplementos = snapshot.data!;
          final total = suplementos.length;
          final tomados = suplementos.where((s) => s['tomado'] == true).length;

          if (tipo == 'pendientes') {
            numero = total - tomados;
          } else if (tipo == 'racha') {
            
          } else if (tipo == 'activo') {
            
          }
        }

        return Container(
          decoration: CardStyle.boxDecoration(context),
          width: 170,
          height: 100,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon?.icon, size: 20, color: icon?.color),
              Text(
                numero.toString(),
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: icon?.color,
                ),
              ),
              const SizedBox(height: 0),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 12,
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : const Color(0xFF1A1A1A),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
