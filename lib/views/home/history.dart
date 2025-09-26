

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery_app/controllers/order.dart';
import 'package:provider/provider.dart';

class OrderHistory extends StatelessWidget {
  const OrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final oc = Provider.of<OrderController>(context, listen: false);

    return Scaffold(
      extendBodyBehindAppBar: true, // 🔥 Background extends behind AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent, // transparent app bar
        elevation: 0,
        title: const Center(
          child: Text(
            'Order History',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
      body: Stack(
        children: [
          // 🔥 Background with RED gradient
          Container(
            decoration: const BoxDecoration(
            gradient: LinearGradient(
            colors: [Colors.red, Colors.orangeAccent], // ✅ gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
            ),
          

          // Foreground content
          StreamBuilder<QuerySnapshot>(
            stream: oc.getOrdersForCurrentUser(),
            builder: (context, snap) {
              if (snap.hasError) {
                return Center(child: Text("Error: ${snap.error}"));
              }
              if (snap.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (!snap.hasData || snap.data!.docs.isEmpty) {
                return const Center(
                  child: Text(
                    'No orders yet',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                );
              }

              final docs = snap.data!.docs;
              return ListView.builder(
                padding: const EdgeInsets.only(top: 80), // space for AppBar
                itemCount: docs.length,
                itemBuilder: (context, i) {
                  final data = docs[i].data() as Map<String, dynamic>;
                  final items = (data['items'] as List<dynamic>?) ?? [];
                  final total = (data['total'] is int)
                      ? (data['total'] as int).toDouble()
                      : (data['total'] ?? 0.0);
                  final ts = (data['timestamp'] as Timestamp?)?.toDate();

                  return Card(
                    color: Colors.white.withOpacity(0.85), // semi-transparent
                    elevation: 2,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: ListTile(
                      title: Text(data['restaurant'] ?? 'Restaurant'),
                      subtitle: Text(
                        'Items: ${items.length} • ₹${total.toStringAsFixed(2)}\n${ts ?? ''}',
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
