

import 'package:flutter/material.dart';
import 'package:food_delivery_app/controllers/cart.dart';
import 'package:food_delivery_app/controllers/order.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  final String restaurant;
  const CartScreen({super.key, required this.restaurant});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _addressController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartController>(context);
    final orderCtrl = Provider.of<OrderController>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.red, // ✅ red background
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Center(
          child: Text('Your Cart', style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red, Colors.orangeAccent], // ✅ gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // 🛒 Cart items
            Expanded(
              child: cart.cart.isEmpty
                  ? const Center(
                      child: Text(
                        'Cart is empty',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                    )
                  : ListView(
                      children: cart.cart.values.map((item) {
                        final id = item['id'] as String;
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item['name'],
                                        style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Text(
                                      '₹${(item['price'] as double).toStringAsFixed(2)}',
                                      style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                (item['image'] != null &&
                                        (item['image'] as String).isNotEmpty)
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.network(
                                          item['image'],
                                          height: 200,
                                          width: double.infinity,
                                          fit: BoxFit.fill,
                                        ),
                                      )
                                    : Container(
                                        height: 120,
                                        width: double.infinity,
                                        color: Colors.grey[300],
                                        child: const Icon(Icons.fastfood,
                                            size: 40, color: Colors.white70),
                                      ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove_circle,
                                          color: Colors.black),
                                      onPressed: () => cart.decrease(id),
                                    ),
                                    Text('${item['qty']}',
                                        style: const TextStyle(fontSize: 16)),
                                    IconButton(
                                      icon: const Icon(Icons.add_circle,
                                          color: Colors.black),
                                      onPressed: () => cart.increase(id),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
            ),

            // 🏠 Delivery address input
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Delivery Address',
                    hintText: 'Enter your full address',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_on),
                  ),
                  maxLines: 2,
                ),
              ),
            ),

            // 💰 Total + Place order
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('₹${cart.total.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: cart.cart.isEmpty
                      ? null
                      : () async {
                          if (_addressController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Please enter delivery address')),
                            );
                            return;
                          }

                          final err = await orderCtrl.placeOrder(
                            widget.restaurant.isEmpty
                                ? 'Unknown'
                                : widget.restaurant,
                            cart.items,
                            cart.total,
                            address: _addressController.text.trim(), // ✅ Use input
                          );
                          if (err != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Order failed: $err')),
                            );
                          } else {
                            cart.clear();
                            _addressController.clear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Order placed successfully!')),
                            );
                            Navigator.pop(context);
                          }
                        },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 50)),
                  child: const Text('Place Order',
                      style: TextStyle(color: Colors.white)),
                )
              ]),
            )
          ],
        ),
      ),
    );
  }
}
