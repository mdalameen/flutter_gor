import 'package:flutter/material.dart';
import 'package:flutter_gor/dummy_data.dart';
import 'package:flutter_gor/route/router.dart';

class TeamsPage extends StatelessWidget {
  const TeamsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final teams = DummyData.getTeams();

    return Scaffold(
      appBar: AppBar(title: const Text('Teams')),
      body: ListView.builder(
        itemCount: teams.length,
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              TeamMemberRoute(userId: teams[index].id).go(context);
            },
            title: Text(teams[index].name),
          );
        },
      ),
    );
  }
}
