import 'package:flutter/material.dart';

class ErrorPage extends StatelessWidget {
  const ErrorPage({super.key, this.errorMessage});
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Text(
          errorMessage ??
              'There was an error in displaying this page, please try again later.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ),
    );
  }
}
