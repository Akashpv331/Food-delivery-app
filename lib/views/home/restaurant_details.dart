
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/controllers/cart.dart';
import 'package:food_delivery_app/controllers/restaurant.dart';
import 'package:food_delivery_app/views/home/cart.dart';
import 'package:provider/provider.dart';

class RestaurantDetails extends StatelessWidget {
  final String restaurantId;
  final String restaurantName;
  const RestaurantDetails({
    super.key,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  Widget build(BuildContext context) {
    final rc = RestaurantController();
    final cart = Provider.of<CartController>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.red, // base background red
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Center(
          child: Text(
            restaurantName,
            style: const TextStyle(color: Colors.white),
          ),
        ),
        automaticallyImplyLeading: true, // allow back navigation
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red, Colors.orangeAccent], // red → orange gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: rc.getMenu(restaurantId),
          builder: (context, snap) {
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final docs = snap.data!.docs;
            if (docs.isEmpty) {
              return const Center(child: Text('No menu items'));
            }

            return ListView.builder(
              itemCount: docs.length,
              itemBuilder: (context, i) {
                final d = docs[i];
                final data = d.data() as Map<String, dynamic>;
                final itemMap = {
                  'id': d.id,
                  'name': data['name'] ?? '',
                  'image': data['image'] ?? '',
                  'price': (data['price'] is int)
                      ? (data['price'] as int).toDouble()
                      : (data['price'] ?? 0.0),
                };

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            (data['image'] != null &&
                                    data['image'].toString().isNotEmpty)
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      data['image'],
                                      width: 150,
                                      height: 100,
                                      fit: BoxFit.fill,
                                    ),
                                  )
                                : Container(
                                    width: 80,
                                    height: 80,
                                    color: Colors.grey[300],
                                  ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data['name'] ?? '',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '₹${itemMap['price'].toStringAsFixed(2)}',
                                    style: const TextStyle(
                                        fontSize: 14, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                              ),
                              onPressed: () {
                                cart.addItem(itemMap);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Added to cart')),
                                );
                              },
                              child: const Text(
                                'Add',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            data['description'] ??
                                'Delicious food ready to serve!',
                            style: const TextStyle(
                                fontSize: 13, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.black,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CartScreen(restaurant: restaurantName),
            ),
          );
        },
        label: const Text('Go to Cart', style: TextStyle(color: Colors.white)),
        icon: const Icon(Icons.shopping_cart, color: Colors.white),
      ),
    );
  }
}
