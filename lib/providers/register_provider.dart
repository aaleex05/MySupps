import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterProvider with ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController =
      TextEditingController();

  String? errorMessage;

  Future<bool> registerUser() async {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final repeatPassword = repeatPasswordController.text;
    final name = nameController.text.trim();

    if (password != repeatPassword) {
      errorMessage = 'Las contraseñas no coinciden.';
      notifyListeners();
      return false;
    }

    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      final uid = userCredential.user!.uid;

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name': name,
        'email': email,
        'mes_registro': DateTime.now().month,
        'year_registro': DateTime.now().year,
      });
      errorMessage = null;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        errorMessage = 'La contraseña es demasiado débil.';
      } else if (e.code == 'email-already-in-use') {
        errorMessage = 'El correo ya está en uso.';
      } else {
        errorMessage = e.message;
      }
      notifyListeners();
      return false;
    } catch (e) {
      errorMessage = 'Error desconocido: $e';
      notifyListeners();
      return false;
    }
  }

  Future<void> logoutUser() async {
    await FirebaseAuth.instance.signOut();
    emailController.clear();
    passwordController.clear();
    repeatPasswordController.clear();
    nameController.clear();
    notifyListeners();
  }
}
