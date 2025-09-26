import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:food_delivery_app/controllers/cart.dart';
import 'package:food_delivery_app/controllers/order.dart';
import 'package:food_delivery_app/firebase_options.dart';
import 'package:food_delivery_app/views/auth/login.dart';
import 'package:food_delivery_app/views/home/home_screen.dart';
import 'package:food_delivery_app/views/widgets/bottom_nav.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => CartController()),
        ChangeNotifierProvider(create: (_) => OrderController()),
        
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      theme: ThemeData(primarySwatch: Colors.deepOrange),
      home: auth.user != null ? const BottomNavScreen() : const LoginScreen(),
    );
  }
}
