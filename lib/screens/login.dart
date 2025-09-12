import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mysupps/core/button_style.dart';
import 'package:mysupps/core/card.dart';
import 'package:mysupps/core/text_styles.dart';
import 'package:mysupps/main.dart';
import 'package:mysupps/providers/login_provider.dart';
import 'package:mysupps/providers/theme.dart';
import 'package:mysupps/providers/user_provider.dart';
import 'package:mysupps/screens/register.dart';
import 'package:provider/provider.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    final currentTheme = Provider.of<ThemeProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);
    return Scaffold(
      backgroundColor: currentTheme.isDarkTheme()
          ? Color(0xFF303030)
          : Colors.white,
      body: Column(
        children: [
          Center(
            child: Column(
              children: [
                SizedBox(height: 30),
                Container(
                  width: 65,
                  height: 65,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 0, 119, 255),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(13),
                    child: SvgPicture.string(
                      '''<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path stroke="none" d="M0 0h24v24H0z" fill="none"/><path d="M4.5 12.5l8 -8a4.94 4.94 0 0 1 7 7l-8 8a4.94 4.94 0 0 1 -7 -7" /><path d="M8.5 8.5l7 7" /></svg>''',
                      colorFilter: ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'MySupps',
                  style: TextStyle(
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
                    fontWeight: FontWeight.bold,
                    fontSize: 33,
                  ),
                ),
                Text(
                  'Tu compañero de suplementación',
                  style: TextStyle(
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Iniciar Sesión',
                      style: TextStyleTitle.textStyle(context),
                    ),
                    Text(
                      'Ingresa tus credenciales para acceder a tu cuenta',
                      style: TextStyle(
                        color: currentTheme.isDarkTheme()
                            ? Colors.white
                            : Color(0xFF1A1A1A)
                      ),
                    ),
                    SizedBox(height: 30),

                    Text(
                      'Correo Electrónico',
                      style: TextStyleSubTitle.textStyle(context),
                    ),
                    SizedBox(height: 10),
                    _buildInputField(
                      context,
                      icon: Icons.email,
                      hint: "tu@email.com",
                      controller: loginProvider.emailController,
                    ),
                    SizedBox(height: 15),

                    Text(
                      'Contraseña',
                      style: TextStyleSubTitle.textStyle(context),
                    ),
                    SizedBox(height: 10),
                    _buildInputField(
                      context,
                      icon: Icons.lock,
                      hint: "********",
                      controller: loginProvider.passwordController,
                      obscure: true,
                      textColor: currentTheme.isDarkTheme()
                            ? Color(0xFF1A1A1A)
                            : const Color.fromARGB(255, 255, 0, 0)
                    ),
                    SizedBox(height: 15),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 20, right: 20),
            child: SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  final userProvider = Provider.of<UserProvider>(
                    context,
                    listen: false,
                  );
                  bool success = await loginProvider.loginUser(userProvider);
                  if (success && context.mounted) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const MainApp()),
                    );
                  } else {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            loginProvider.errorMessage ??
                                'Ha ocurrido un error',
                          ),
                        ),
                      );
                    }
                  }
                },
                style: StyleButton.buttonStyle(context),
                child: Text(
                  'Iniciar Sesión',
                  style: TextStyle(
                    color: currentTheme.isDarkTheme()
                        ? Colors.white
                        : Color(0xFF1A1A1A),
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '¿No tienes cuenta?',
                style: TextStyle(
                  color: currentTheme.isDarkTheme()
                      ? Colors.white
                      : Color(0xFF1A1A1A),
                ),
              ),
              SizedBox(
                width: 140,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Register()),
                    );
                  },
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(
                      currentTheme.isDarkTheme()
                          ? Color(0xFF303030)
                          : Colors.white,
                    ),
                    elevation: WidgetStatePropertyAll(0),
                  ),
                  child: Text(
                    'Registrate aquí',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 33, 100, 243),
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(
    BuildContext context, {
    required IconData icon,
    required String hint,
    required TextEditingController controller,
    bool obscure = false,
    Color? textColor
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
                    : const Color.fromARGB(144, 26, 26, 26),
                fontSize: 15,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                borderSide: BorderSide(
                  color: currentTheme.isDarkTheme()
                      ? Color(0xFF303030)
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
