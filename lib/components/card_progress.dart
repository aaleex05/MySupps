import 'package:flutter/material.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/core/pill.dart';
import 'package:mysupps/providers/supp_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class CardProgress extends StatelessWidget {
  const CardProgress({super.key});

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    final suplementoProvider = Provider.of<SuplementoService>(
      context,
      listen: false,
    );

    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: suplementoProvider.suplementosStream,
      builder: (context, snapshot) {
        final suplementos = snapshot.data ?? [];
        final total = suplementos.length;
        final tomados = suplementos.where((s) => s['tomado'] == true).length;
        final progreso = total > 0 ? tomados / total : 0.0;

        return Padding(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: 7,
          ),
          child: Container(
            decoration: CardStyle.boxDecoration(context),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                      top: 20,
                      bottom: 10,
                      right: 20,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Progreso de Hoy',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: currentTheme.isDarkTheme()
                                    ? Colors.white
                                    : const Color(0xFF1A1A1A),
                              ),
                            ),
                            Container(
                              decoration: PillStyle.boxDecoration(context),
                              width: 50,
                              height: 22,
                              alignment: Alignment.center,
                              child: Text(
                                '${(progreso * 100).round()}%',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: currentTheme.isDarkTheme()
                                      ? const Color(0xFF1A1A1A)
                                      : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '$tomados de $total suplementos tomados',
                          style: TextStyle(
                            fontSize: 10,
                            color: currentTheme.isDarkTheme()
                                ? Colors.white
                                : const Color(0xFF1A1A1A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: LinearProgressIndicator(
                      value: progreso,
                      minHeight: 9,
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      backgroundColor: Color.fromARGB(255, 143, 143, 143),
                      color: currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
