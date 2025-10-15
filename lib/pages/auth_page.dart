import 'package:flutter/material.dart';
import '../widgets/logo_widget.dart';
import '../widgets/chill_room_image.dart';
import '../widgets/custom_button.dart';
import 'signin_page.dart';
import 'signup_page.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const LogoWidget(),
              const SizedBox(height: 20),
              const ChillRoomImage(),
              const SizedBox(height: 16),
              const Text(
                'Game production hello!\nEnjoy your favorite movies.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 40),
              CustomButton(
                text: 'Sign in',
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignInPage()),
                ),
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: 'Sign up',
                outlined: true,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SignUpPage()),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'To sign in or sign up, you agree to our Terms of Service and Privacy Policy.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
