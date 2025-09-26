import 'package:cloud_firestore/cloud_firestore.dart';

class RestaurantController {
  final FirebaseFirestore _fire = FirebaseFirestore.instance;

  Stream<QuerySnapshot> getRestaurants() {
    return _fire.collection('restaurants').snapshots();
  }

  Stream<QuerySnapshot> getMenu(String restaurantId) {
    return _fire.collection('restaurants').doc(restaurantId).collection('menu').snapshots();
  }
}
