

import 'package:flutter/material.dart';
import 'package:food_delivery_app/views/home/home_screen.dart';
import 'package:food_delivery_app/views/widgets/bottom_nav.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final pass = TextEditingController();
  bool loading = false;

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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
        title: Center(child: Text('Sign Up',style: TextStyle(color: Colors.white),),),automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: name, decoration: inputDecoration('Name')),
            const SizedBox(height: 12),
            TextField(controller: email, decoration: inputDecoration('Email')),
            const SizedBox(height: 12),
            TextField(
              controller: pass,
              decoration: inputDecoration('Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),backgroundColor: Colors.red
                      ),
                      onPressed: () async {
                        setState(() => loading = true);
                        final err = await auth.signup(
                          name.text.trim(),
                          email.text.trim(),
                          pass.text.trim(),
                        );
                        setState(() => loading = false);
                        if (err != null) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(err)));
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BottomNavScreen(),
                            ),
                          );
                        }
                      },
                      child: Text(
                        'Create Account',
                        style: TextStyle(fontSize: 16,color: Colors.white),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
