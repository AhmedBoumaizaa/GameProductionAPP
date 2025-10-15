import 'package:flutter/material.dart';

class ChillRoomImage extends StatelessWidget {
  const ChillRoomImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/images/chill_room_image.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
