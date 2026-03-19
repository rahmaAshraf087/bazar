import 'package:bazar/helpers/widgets.dart';
import 'package:flutter/material.dart';

class OnBoardingOne extends StatelessWidget {
  const OnBoardingOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(image: AssetImage('assets/images/on_boarding_one.png')),
            onboardingtitle('Now reading books\n will be easier'),
            onboardingdesc(' Discover new worlds, join a vibrant\n reading community. Start your reading\n adventure effortlessly with us.',),

          ],
        ),
      ),
    );
  }
}
