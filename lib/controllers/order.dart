
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class OrderController extends ChangeNotifier {
  final FirebaseFirestore _fire = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<String?> placeOrder(
      String restaurant, List<Map<String, dynamic>> items, double total, {required String address}) async {
    try {
      final uid = _auth.currentUser!.uid;
      await _fire.collection('orders').add({
        'uid': uid,
        'restaurant': restaurant,
        'items': items,
        'total': total,
        'timestamp': FieldValue.serverTimestamp(),
      });
      notifyListeners();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  // 🔥 FIXED: Removed orderBy (no index required now)
  Stream<QuerySnapshot> getOrdersForCurrentUser() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return const Stream.empty();
    return _fire
        .collection('orders')
        .where('uid', isEqualTo: uid)
        .snapshots();
  }
}
