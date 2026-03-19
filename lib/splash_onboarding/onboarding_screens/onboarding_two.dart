



import 'package:flutter/material.dart';

import '../../helpers/widgets.dart';

class OnboardingTwo extends StatelessWidget {
  const OnboardingTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image(image: AssetImage('assets/images/on_boarding_two.png')),
          onboardingtitle('Your Bookish Soulmate\n Awaits'),
          onboardingdesc('Let us be your guide to the perfect read.\n Discover books tailored to your tastes\n for a truly rewarding experience.'),
        ],
      ),
    );
  }
}
