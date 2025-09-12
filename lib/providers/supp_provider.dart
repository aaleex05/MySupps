import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SuplementoService with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  Map<String, dynamic>? _ultimoSuplementoEliminado;
  String? _ultimoSuplementoEliminadoId;

  int totalSuplementos = 0;
  int suplementosTomados = 0;

  String? errorMessage;

  Future<void> agregarSuplemento(Map<String, dynamic> suplemento) async {
    try {
      final uid = _auth.currentUser?.uid;
      if (uid == null) {
        errorMessage = 'Usuario no autenticado';
        notifyListeners();
        return;
      }

      await _firestore
          .collection('users')
          .doc(uid)
          .collection('suplementos')
          .add(suplemento);

      await _updateCountsAndNotify();
    } catch (e) {
      errorMessage = 'Error al agregar suplemento: $e';
      notifyListeners();
    }
  }

  Future<void> _updateCountsAndNotify() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    final snapshot = await _firestore
        .collection('users')
        .doc(uid)
        .collection('suplementos')
        .get();

    totalSuplementos = snapshot.docs.length;
    suplementosTomados = snapshot.docs
        .where((doc) => doc['tomado'] == true)
        .length;
    notifyListeners();
  }

  Future<List<Map<String, dynamic>>> obtenerSuplementos() async {
    try {
      final uid = _auth.currentUser?.uid;
      if (uid == null) {
        errorMessage = 'Usuario no autenticado';
        return [];
      }

      final snapshot = await _firestore
          .collection('users')
          .doc(uid)
          .collection('suplementos')
          .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      errorMessage = 'Error al obtener suplementos: $e';
      notifyListeners();
      return [];
    }
  }

  Future<void> eliminarSuplemento(String id) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      errorMessage = 'Usuario no autenticado';
      notifyListeners();
      return;
    }

    try {
      final docRef = _firestore
          .collection('users')
          .doc(uid)
          .collection('suplementos')
          .doc(id);

      final docSnapshot = await docRef.get();

      if (docSnapshot.exists) {
        _ultimoSuplementoEliminado = docSnapshot.data();
        _ultimoSuplementoEliminadoId = docSnapshot.id;

        await docRef.delete();
        await _updateCountsAndNotify();
      }
    } catch (e) {
      errorMessage = 'Error al eliminar suplemento: $e';
      notifyListeners();
    }
  }

   Future<void> restaurarSuplemento() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null || _ultimoSuplementoEliminado == null || _ultimoSuplementoEliminadoId == null) {
      errorMessage = 'No hay suplemento para restaurar o usuario no autenticado';
      notifyListeners();
      return;
    }

    try {
      final docRef = _firestore
          .collection('users')
          .doc(uid)
          .collection('suplementos')
          .doc(_ultimoSuplementoEliminadoId);

      await docRef.set(_ultimoSuplementoEliminado!);
      await _updateCountsAndNotify();

      _ultimoSuplementoEliminado = null;
      _ultimoSuplementoEliminadoId = null;
    } catch (e) {
      errorMessage = 'Error al restaurar suplemento: $e';
      notifyListeners();
    }
  }


  Future<void> marcarSuplementoComoTomado(String id, bool tomado) async {
    try {
      final uid = _auth.currentUser?.uid;
      if (uid == null) {
        errorMessage = 'Usuario no autenticado';
        notifyListeners();
        return;
      }

      await _firestore
          .collection('users')
          .doc(uid)
          .collection('suplementos')
          .doc(id)
          .update({'tomado': tomado});

      await _updateCountsAndNotify();
    } catch (e) {
      errorMessage = 'Error al marcar suplemento: $e';
      notifyListeners();
    }
  }

  Stream<List<Map<String, dynamic>>> get suplementosStream {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return const Stream.empty();

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('suplementos')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return data;
          }).toList(),
        );
  }

  Stream<List<Map<String, dynamic>>> contarSuplementos() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('suplementos')
        .snapshots()
        .map((snapshot) {
          totalSuplementos = snapshot.docs.length;
          suplementosTomados = snapshot.docs
              .where((doc) => doc['tomado'] == true)
              .length;
          return snapshot.docs.map((doc) {
            final data = doc.data();
            data['id'] = doc.id;
            return data;
          }).toList();
        });
  }

  Stream<Map<String, int>> get progresoStream {
  final uid = _auth.currentUser?.uid;
  if (uid == null) return const Stream.empty();

  return _firestore
      .collection('users')
      .doc(uid)
      .collection('suplementos')
      .snapshots()
      .map((snapshot) {
        return {
          'total': snapshot.docs.length,
          'tomados': snapshot.docs.where((doc) => doc['tomado'] == true).length,
        };
      });
}

}
