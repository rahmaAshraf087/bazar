

import 'package:flutter/material.dart';

import '../../helpers/widgets.dart';

class OnboardingThree extends StatelessWidget {
  const OnboardingThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image(image: AssetImage('assets/images/on_boarding_three.png')),
          onboardingtitle('Start Your Adventure'),
          onboardingdesc('Ready to embark on a quest for\n inspiration and knowledge? Your\n adventure begins now. Let\'s go!')
        ],
      ),
    );
  }
}
