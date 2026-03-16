import 'package:flutter/material.dart';
import 'package:flutter_gor/app_state.dart';
import 'package:flutter_gor/route/router.dart';

/// page with 2 buttons in bottom 1 for login and 1 for sign up

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: const Center(child: Text('Login')),
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 15,
          children: [
            ElevatedButton(
              onPressed: () {
                AppState.instance.setLoggedIn(true);
                DashboardRoute().go(context);
              },
              child: const Text('Login'),
            ),
            ElevatedButton(
              onPressed: () {
                AppState.instance.setLoggedIn(true);
                OnboardingRoute().go(context);
              },
              child: const Text('Sign Up'),
            ),
          ],
        ),
      ),
    );
  }
}
