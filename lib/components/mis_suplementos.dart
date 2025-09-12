import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mysupps/components/card_list.dart';
import 'package:mysupps/providers/supp_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:mysupps/screens/addsupps_page.dart';
import 'package:provider/provider.dart';

class MisSuplementos extends StatefulWidget {
  final Function(int)? onNuevoSuplemento;
  final VoidCallback? crearRecordatorio;

  const MisSuplementos({
    super.key,
    this.onNuevoSuplemento,
    this.crearRecordatorio,
  });

  @override
  State<MisSuplementos> createState() => _MisSuplementosState();
}

class _MisSuplementosState extends State<MisSuplementos> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    final suplementoService = Provider.of<SuplementoService>(context);

    final user = _auth.currentUser;

    if (user == null) {
      return Center(
        child: Text(
          'Debes iniciar sesión',
          style: TextStyle(
            color: currentTheme.isDarkTheme()
                ? Colors.white
                : Color(0xFF1A1A1A),
          ),
        ),
      );
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Mis Suplementos',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : const Color(0xFF1A1A1A),
                ),
              ),
              SizedBox(
                width: 80,
                height: 30,
                child: FloatingActionButton.extended(
                  heroTag: null,
                  backgroundColor: currentTheme.isDarkTheme()
                      ? Colors.white
                      : const Color(0xFF1A1A1A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  elevation: 0,
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddSuppsPage(
                          crearRecordatorio: widget.crearRecordatorio,
                        ),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.add,
                    size: 15,
                    color: currentTheme.isDarkTheme()
                        ? const Color(0xFF1A1A1A)
                        : Colors.white,
                  ),
                  label: Text(
                    "Agregar",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: currentTheme.isDarkTheme()
                          ? const Color(0xFF1A1A1A)
                          : Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder<List<Map<String, dynamic>>>(
            stream: suplementoService.suplementosStream,
            builder: (context, snapshot) {
              final tarjetas = snapshot.data;

              if (tarjetas == null || tarjetas.isEmpty) {
                return const Center(
                  child: Text(
                    'No hay suplementos aún.',
                    style: TextStyle(color: Color.fromARGB(255, 131, 131, 131)),
                  ),
                );
              }

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CardList(
                  tarjetas: tarjetas,
                  onMarcar: (String id, bool tomado) async {
                    await suplementoService.marcarSuplementoComoTomado(
                      id,
                      tomado,
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
