
import 'package:flutter/material.dart';
import 'package:food_delivery_app/views/home/cart.dart';
import 'package:food_delivery_app/views/home/history.dart';
import 'package:food_delivery_app/views/home/home_screen.dart';
import 'package:food_delivery_app/views/home/profile.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _selectedIndex = 0;

  
  final List<Widget> _screens = [
    const HomeScreen(),
    const CartScreen(restaurant: "",),
     OrderHistory(),
    const ProfileScreen(),
    
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex], 
      bottomNavigationBar: BottomNavigationBar(elevation: 4,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.black,
        unselectedItemColor: const Color.fromARGB(255, 218, 134, 134),
        items: const [
          BottomNavigationBarItem(backgroundColor: Colors.redAccent,
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(backgroundColor: Colors.redAccent,
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(backgroundColor: Colors.redAccent,
            icon: Icon(Icons.history),
            label: "History",
          ),
           BottomNavigationBarItem(backgroundColor: Colors.redAccent,
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}