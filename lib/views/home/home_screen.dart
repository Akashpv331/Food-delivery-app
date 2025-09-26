

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/controllers/auth_controller.dart';
import 'package:food_delivery_app/controllers/cart.dart';
import 'package:food_delivery_app/controllers/restaurant.dart';
import 'package:food_delivery_app/views/home/restaurant_details.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rc = RestaurantController();
    final auth = Provider.of<AuthController>(context);
    final cart = Provider.of<CartController>(context);

    return Scaffold(
      backgroundColor: Colors.red, // base background red
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Center(
          child: Text(
            'Food Delivery',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red, Colors.orangeAccent], // red → orange
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<QuerySnapshot>(
          stream: rc.getRestaurants(),
          builder: (context, snap) {
            if (snap.hasError) {
              return const Center(child: Text('Error loading restaurants'));
            }
            if (!snap.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final docs = snap.data!.docs;
            if (docs.isEmpty) {
              return const Center(child: Text('No restaurants yet'));
            }

            return ListView.builder(
              itemCount: docs.length,
              itemBuilder: (context, i) {
                final r = docs[i];
                final data = r.data() as Map<String, dynamic>;

                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RestaurantDetails(
                            restaurantId: r.id,
                            restaurantName: data['name'] ?? 'Restaurant',
                          ),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        (data['image'] != null &&
                                data['image'].toString().isNotEmpty)
                            ? ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12)),
                                child: Image.network(
                                  data['image'],
                                  width: double.infinity,
                                  height: 180,
                                  fit: BoxFit.cover,
                                ),
                              )
                            : Container(
                                width: double.infinity,
                                height: 180,
                                color: Colors.grey[300],
                              ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data['name'] ?? 'Unnamed',
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.star,
                                      size: 16, color: Colors.amber),
                                  const SizedBox(width: 4),
                                  Text('${data['rating'] ?? '0'}'),
                                  const SizedBox(width: 16),
                                  const Icon(Icons.timer,
                                      size: 16, color: Colors.grey),
                                  const SizedBox(width: 4),
                                  Text(
                                      '${data['deliveryTime'] ?? ''} mins'),
                                ],
                              ),
                              if (data['description'] != null) ...[
                                const SizedBox(height: 8),
                                Text(
                                  data['description'],
                                  style:
                                      const TextStyle(color: Colors.grey),
                                ),
                              ]
                            ],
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
    );
  }
}
