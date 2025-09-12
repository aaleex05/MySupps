import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserProvider with ChangeNotifier {
  String? uid;
  String? name;
  int? month;
  int? year;
  int totalSuplementos = 0;
  int suplementosTomados = 0;

  Future<void> loadUserData(String uid) async {
    this.uid = uid;

    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    name = userDoc.data()?['name'] ?? '';
    month = userDoc.data()?['mes_registro'] ?? '';
    year = userDoc.data()?['year_registro'] ?? DateTime.now().year;
  }
}
