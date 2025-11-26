import 'package:ecommerce/features/onboarding/presentation/widget/buildImage.dart';
import 'package:ecommerce/features/onboarding/presentation/widget/pagedecorator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Onboarding",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 3,
      ),
      body: IntroductionScreen(
        pages: [
          //==> slide 1
          PageViewModel(
            title: "Find The Most Suitable Outfit For You",
            body: "Discover our products and enjoy shopping!",
            image: buildImage('assets/images/1.jpg'),
            decoration: pageDecoration(),
          ),

          //==> slide 2
          PageViewModel(
            title: "Easy and Secure Payment",
            body: "Your transactions are protected and fast.",
            image: buildImage('assets/images/2.jpg'),
            decoration: pageDecoration(),
          ),

          // ==> slide 3
          PageViewModel(
            title: "Fast & Reliable Delivery",
            body: "We ensure your orders reach you quickly and safely.",
            image: buildImage('assets/images/3.jpg'),
            decoration: pageDecoration(),
          ),
        ],

        // ==> buttons ==> navigation
        showSkipButton: true,
        skip: Text(
          "Skip",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        next: Icon(Icons.arrow_forward, color: Colors.teal, size: 22.sp),
        done: Text(
          "Done",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
        ),
        onDone: () {
          Navigator.pushReplacementNamed(context, '/welcome');
        },
        onSkip: () {
          Navigator.pushNamed(context, '/home');
        },

        // ==> dots Indicator
        dotsDecorator: DotsDecorator(
          activeColor: Colors.teal,
          size: Size(10.w, 10.h),
          activeSize: Size(20.w, 10.h),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.r),
          ),
        ),
      ),
    );
  }
}
