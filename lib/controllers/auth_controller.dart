import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _fire = FirebaseFirestore.instance;

  User? get user => _auth.currentUser;

  AuthController() {
    _auth.authStateChanges().listen((_) => notifyListeners());
  }

  Future<String?> signup(String name, String email, String password) async {
    try {
      final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
      await _fire.collection('users').doc(cred.user!.uid).set({
        'name': name,
        'email': email,
      });
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      notifyListeners();
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return e.toString();
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
    notifyListeners();
  }

  Future<Map<String, dynamic>?> fetchProfile() async {
    if (user == null) return null;
    final doc = await _fire.collection('users').doc(user!.uid).get();
    return doc.exists ? doc.data() : null;
  }

  Future<String?> updateProfile(String name) async {
    if (user == null) return 'Not logged in';
    try {
      await _fire.collection('users').doc(user!.uid).update({'name': name});
      notifyListeners();
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}
