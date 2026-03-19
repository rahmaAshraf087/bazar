



import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../auth/login.dart';
import '../helpers/widgets.dart';
import 'onboarding_screens/onboarding_one.dart';
import 'onboarding_screens/onboarding_three.dart';
import 'onboarding_screens/onboarding_two.dart';

class OnBoarding extends StatelessWidget {
   OnBoarding({super.key});
  final _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: skipbutton(() async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('seen', true);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) {
                      return Login();
                    },
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: SizedBox(
                width: 320,
                height: 482,
                child: PageView(
                  controller: _controller,
                  children: [
                    OnBoardingOne(),
                    OnboardingTwo(),
                    OnboardingThree(),
                  ],
                )
              ),
            ),
            SmoothPageIndicator(
                controller: _controller,
                count: 3,
            effect: SwapEffect(
              activeDotColor: Color(0xFF54408C),
              dotColor: Color(0xFFE8E8E8),
              dotHeight: 6,
              dotWidth: 6,
              spacing: 10,
            ),
            ),
            SizedBox(
              width: 327,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('seen', true);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) {
                        return Login();
                      },
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF54408C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
