import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          _buildButton(context, 'Menu', 'assets/menu.jpg'),
          _buildButton(context, 'Activités', 'assets/activities.jpg'),
          _buildButton(context, 'Jeu de société', 'assets/boardgame.jpg'),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context, String label, String imagePath) {
    return GestureDetector(
      onTap: () {
        // Navigate or trigger action
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        height: 120,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
