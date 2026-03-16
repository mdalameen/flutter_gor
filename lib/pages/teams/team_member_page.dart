import 'package:flutter/material.dart';

class TeamMemberPage extends StatelessWidget {
  const TeamMemberPage({super.key, required this.userId});
  final int userId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Team Member')),
      body: const Center(child: Text('Team Member')),
    );
  }
}
