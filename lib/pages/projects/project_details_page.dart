import 'package:flutter/material.dart';
import 'package:flutter_gor/dummy_data.dart';
import 'package:flutter_gor/route/router.dart';

class ProjectDetailsPage extends StatelessWidget {
  const ProjectDetailsPage({super.key, required this.projectId});
  final int projectId;

  @override
  Widget build(BuildContext context) {
    final project = DummyData.getProject(projectId);
    return Scaffold(
      appBar: AppBar(title: Text(project.name)),
      body: const Center(child: Text('Projects Details')),
      bottomNavigationBar: Column(
        mainAxisSize: .min,
        children: [
          ElevatedButton(
            onPressed: () {
              print(
                'path is : ${ProjectTasksRoute(projectId: projectId).location}',
              );
              ProjectTasksRoute(projectId: projectId).go(context);
            },
            child: Text('Tasks'),
          ),
        ],
      ),
    );
  }
}
