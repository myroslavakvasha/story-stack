import 'package:flutter/material.dart';
import 'package:story_stack/presentation/core/router.dart';
import 'package:story_stack/presentation/core/style/colors.dart';

class LaunchScreen extends StatefulWidget {
  const LaunchScreen({super.key});

  @override
  State<LaunchScreen> createState() => _LaunchScreenState();
}

class _LaunchScreenState extends State<LaunchScreen> {
  @override
  void initState() { // runs only once when the screen is first created (not on each build())
    super.initState();
    _redirectToHomeScreen();
  }

  Future<void> _redirectToHomeScreen() async {
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(AppRouter.homeScreen); // going back shouldn't show the logo again
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Center(
          child: Image.asset('assets/images/app_logo.png', width: 200),
        ),
      ),
    );
  }
}