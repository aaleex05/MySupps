import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/core/text_styles.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:provider/provider.dart';

class CardForm extends StatefulWidget {
  final Function(Map<String, String>) onAdd;

  const CardForm({required this.onAdd, super.key});

  @override
  State<CardForm> createState() => CardFormState();
}

class CardFormState extends State<CardForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController _notasController = TextEditingController();
  final TextEditingController _dosisController = TextEditingController();
  String _formaSeleccionada = 'Tableta';

  final List<String> _formas = [
    'Tableta',
    'Polvo',
    'Líquido',
    'Gomitas',
    'Cápsula',
  ];

  void submit({Set<String>? horas, Set<String>? dias}) {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final tarjeta = {
        'nombre': nombreController.text,
        'nota': _notasController.text,
        'dosis': _dosisController.text,
        'horas': horas?.join(', ') ?? '',
        'dias': dias?.join(', ') ?? '',
      };

      widget.onAdd(tarjeta);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return Container(
      decoration: CardStyle.boxDecoration(context),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SvgPicture.string(
                    '''<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M4.5 12.5l8 -8a4.94 4.94 0 0 1 7 7l-8 8a4.94 4.94 0 0 1 -7 -7" /><path d="M8.5 8.5l7 7" /></svg>''',
                    colorFilter: ColorFilter.mode(
                      currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                      BlendMode.srcIn,
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    'Información Básica',
                    style: TextStyleTitle.textStyle(context),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(
                'Nombre del Suplemento',
                style: TextStyleSubTitle.textStyle(context),
              ),
              SizedBox(height: 10),
              TextFormField(
                controller: nombreController,
                style: TextStyle(
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : const Color(0xFF1A1A1A),
                ),
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  hintText: 'ej. Vitamina D3',
                  hintStyle: TextStyle(
                    color: currentTheme.isDarkTheme()
                        ? const Color.fromARGB(118, 255, 255, 255)
                        : Color(0xFF1A1A1A),
                    fontSize: 15,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 157, 157, 158),
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 10,
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Ingresa un nombre' : null,
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dosis',
                          style: TextStyleSubTitle.textStyle(context),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          style: TextStyle(
                            color: currentTheme.isDarkTheme()
                                ? Colors.white
                                : const Color(0xFF1A1A1A),
                          ),
                          controller: _dosisController,
                          decoration: InputDecoration(
                            hintText: 'ej. 2000 UI',
                            hintStyle: TextStyle(
                              color: currentTheme.isDarkTheme()
                                  ? const Color.fromARGB(118, 255, 255, 255)
                                  : Color(0xFF1A1A1A),
                              fontSize: 15,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: currentTheme.isDarkTheme()
                                    ? Colors.white
                                    : const Color(0xFF1A1A1A),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Color.fromARGB(255, 157, 157, 158),
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 10,
                            ),
                          ),
                          validator: (value) =>
                              value!.isEmpty ? 'Ingresa una dosis' : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Forma',
                          style: TextStyleSubTitle.textStyle(context),
                        ),
                        SizedBox(height: 10),
                        DropdownButtonFormField<String>(
                          style: TextStyle(
                            color: currentTheme.isDarkTheme()
                                ? Colors.white
                                : const Color(0xFF1A1A1A),
                          ),
                          value: _formaSeleccionada,
                          decoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: currentTheme.isDarkTheme()
                                    ? Colors.white
                                    : const Color(0xFF1A1A1A),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Color.fromARGB(255, 157, 157, 158),
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 10,
                            ),
                          ),
                          dropdownColor: currentTheme.isDarkTheme()
                                    ? const Color(0xFF1A1A1A)
                                    : Colors.white,
                          

                          items: _formas.map((forma) {
                            return DropdownMenuItem(
                              value: forma,
                              child: Text(forma),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _formaSeleccionada = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Notas (opcional)',
                style: TextStyleSubTitle.textStyle(context),
              ),
              SizedBox(height: 10),
              TextField(
                style: TextStyle(
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : const Color(0xFF1A1A1A),
                ),
                controller: _notasController,
                decoration: InputDecoration(
                  hintText: 'ej. Tomar antes de comida',
                  hintStyle: TextStyle(
                    color: currentTheme.isDarkTheme()
                        ? const Color.fromARGB(118, 255, 255, 255)
                        : Color(0xFF1A1A1A),
                    fontSize: 15,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: Color.fromARGB(255, 157, 157, 158),
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 10,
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
