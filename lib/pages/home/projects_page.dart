import 'package:flutter/material.dart';
import 'package:flutter_gor/dummy_data.dart';
import 'package:flutter_gor/route/router.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = DummyData.getProjects();
    return Scaffold(
      appBar: AppBar(title: const Text('Projects')),
      body: ListView.builder(
        itemCount: projects.length,
        itemBuilder: (context, index) {
          final project = projects[index];
          return ListTile(
            title: Text(project.name),
            onTap: () {
              ProjectDetailsRoute(projectId: project.id).go(context);
            },
          );
        },
      ),
    );
  }
}
