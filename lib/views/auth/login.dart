

import 'package:flutter/material.dart';
import 'package:food_delivery_app/views/auth/signup.dart';
import 'package:food_delivery_app/views/home/home_screen.dart';
import 'package:food_delivery_app/views/widgets/bottom_nav.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final pass = TextEditingController();
  bool loading = false;

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder( 
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder( 
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder( 
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.black, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthController>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Center(child: Text('Login',style: TextStyle(color: Colors.white))),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: _inputDecoration('Email'),
            ),
             SizedBox(height: 12),
            TextField(
              controller: pass,
              decoration: _inputDecoration('Password'),
              obscureText: true,
            ),
            SizedBox(height: 20),
            loading
                ?  CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      setState(() => loading = true);
                      final err = await auth.login(
                          email.text.trim(), pass.text.trim());
                      setState(() =>loading = false);
                      if (err != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(err)),
                        );
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => BottomNavScreen()),
                        );
                      }
                    },
                    child:  Text('Login'),
                  ),
             SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SignupScreen()),
              ),
              child:  Text("Don't have an account? Sign up",style: TextStyle(color: Colors.black)),
            ),
          ],
        ),
      ),
    );
  }
}
