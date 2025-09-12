import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mysupps/core/button_style.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/core/text_styles.dart';
import 'package:mysupps/main.dart';
import 'package:mysupps/providers/register_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:mysupps/providers/user_provider.dart';
import 'package:mysupps/screens/login.dart';
import 'package:provider/provider.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    final registerProvider = Provider.of<RegisterProvider>(context);

    return Scaffold(
      backgroundColor: currentTheme.isDarkTheme()
          ? const Color(0xFF303030)
          : Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 65,
                    height: 65,
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 0, 119, 255),
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(13),
                      child: SvgPicture.string(
                        '''<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M4.5 12.5l8 -8a4.94 4.94 0 0 1 7 7l-8 8a4.94 4.94 0 0 1 -7 -7" /><path d="M8.5 8.5l7 7" /></svg>''',
                        colorFilter: const ColorFilter.mode(
                          Colors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'MySupps',
                    style: TextStyle(
                      color: currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                      fontWeight: FontWeight.bold,
                      fontSize: 33,
                    ),
                  ),
                  Text(
                    'Tu compañero de suplementación',
                    style: TextStyle(
                      color: currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                decoration: CardStyle.boxDecoration(context),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Registrate',
                        style: TextStyleTitle.textStyle(context),
                      ),
                      Text(
                        'Ingresa tus datos para crear una cuenta',
                        style: TextStyle(
                          color: currentTheme.isDarkTheme()
                              ? Colors.white
                              : const Color(0xFF1A1A1A),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // --- Campo Nombre ---
                      Text(
                        'Nombre',
                        style: TextStyleSubTitle.textStyle(context),
                      ),
                      const SizedBox(height: 10),
                      _buildInputField(
                        context,
                        icon: Icons.person,
                        hint: 'Jose Luis',
                        controller: registerProvider.nameController,
                      ),

                      const SizedBox(height: 15),

                      // --- Campo Correo ---
                      Text(
                        'Correo Electrónico',
                        style: TextStyleSubTitle.textStyle(context),
                      ),
                      const SizedBox(height: 10),
                      _buildInputField(
                        context,
                        icon: Icons.email,
                        hint: 'tu@email.com',
                        controller: registerProvider.emailController,
                      ),

                      const SizedBox(height: 15),

                      // --- Campo Contraseña ---
                      Text(
                        'Contraseña',
                        style: TextStyleSubTitle.textStyle(context),
                      ),
                      const SizedBox(height: 10),
                      _buildInputField(
                        context,
                        icon: Icons.lock,
                        hint: '*******',
                        controller: registerProvider.passwordController,
                        obscure: true,
                      ),

                      const SizedBox(height: 15),

                      // --- Campo Repetir contraseña ---
                      Text(
                        'Repite la contraseña',
                        style: TextStyleSubTitle.textStyle(context),
                      ),
                      const SizedBox(height: 10),
                      _buildInputField(
                        context,
                        icon: Icons.lock,
                        hint: '*******',
                        controller: registerProvider.repeatPasswordController,
                        obscure: true,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Botón de registro
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 50,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    final success = await registerProvider.registerUser();
                    if (success && context.mounted) {
                      final uid = FirebaseAuth.instance.currentUser?.uid;
                      if (uid != null) {
                        await Provider.of<UserProvider>(
                          context,
                          listen: false,
                        ).loadUserData(uid);
                      }

                      if (context.mounted) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const MainApp()),
                        );
                      }
                    } else {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              registerProvider.errorMessage ??
                                  'Ha ocurrido un error',
                            ),
                          ),
                        );
                      }
                    }
                  },
                  style: StyleButton.buttonStyle(context),
                  child: Text(
                    'Registrarse',
                    style: TextStyle(
                      color: currentTheme.isDarkTheme()
                          ? Colors.white
                          : const Color(0xFF1A1A1A),
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Ir a login
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '¿Ya tienes una cuenta?',
                  style: TextStyle(
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : const Color(0xFF1A1A1A),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const Login()),
                    );
                  },
                  child: const Text(
                    'Inicia sesión aquí',
                    style: TextStyle(
                      color: Color.fromARGB(255, 33, 100, 243),
                      fontSize: 13,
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

  Widget _buildInputField(
    BuildContext context, {
    required IconData icon,
    required String hint,
    required TextEditingController controller,
    bool obscure = false,
  }) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: currentTheme.isDarkTheme()
                ? const Color(0xFF303030)
                : Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              bottomLeft: Radius.circular(8),
            ),
          ),
          child: Center(
            child: Icon(
              icon,
              color: currentTheme.isDarkTheme()
                  ? Colors.white
                  : const Color(0xFF1A1A1A),
              size: 20,
            ),
          ),
        ),
        Expanded(
          child: TextField(
            controller: controller,
            obscureText: obscure,
            style: TextStyle(
              color: currentTheme.isDarkTheme()
                  ? Colors.white
                  : const Color(0xFF1A1A1A)
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                color: currentTheme.isDarkTheme()
                    ? const Color.fromARGB(118, 255, 255, 255)
                    : const Color(0xFF1A1A1A),
                fontSize: 15,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                borderSide: BorderSide(
                  color: currentTheme.isDarkTheme()
                      ? const Color(0xFF303030)
                      : Colors.white,
                ),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                borderSide: BorderSide(
                  color: Color.fromARGB(255, 157, 157, 158),
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 10,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
