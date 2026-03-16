import 'package:flutter/material.dart';
import 'package:flutter_gor/dummy_data.dart';
import 'package:flutter_gor/route/router.dart';

class ProjectTasksPage extends StatelessWidget {
  const ProjectTasksPage({super.key, required this.projectId});
  final int projectId;

  @override
  Widget build(BuildContext context) {
    final tasks = DummyData.getTasks();
    return Scaffold(
      appBar: AppBar(title: const Text('Project Tasks')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return ListTile(
            onTap: () {
              ProjectTaskDetailsRoute(projectId: projectId, taskId: task.id).go(context);
            },
            title: Text(task.name),
            subtitle: Text(task.description),
          );
        },
      ),
    );
  }
}
