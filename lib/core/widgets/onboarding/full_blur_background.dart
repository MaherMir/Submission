import 'package:flutter/material.dart';

class OnboardingBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/full_blured_bg.png', fit: BoxFit.cover),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x1F4B2A2B), Color(0x1FFFD5D7)],
                stops: [0.0008, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
