import 'package:flutter/material.dart';
import 'package:flutter_gor/dummy_data.dart';

class ProjectTaskDetailPage extends StatelessWidget {
  const ProjectTaskDetailPage({super.key, required this.taskId});
  final int taskId;

  @override
  Widget build(BuildContext context) {
    final task = DummyData.getTask(taskId);

    return Scaffold(
      appBar: AppBar(title: const Text('Project Task Detail')),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          SizedBox(height: 16),
          Text(task.name),
          SizedBox(height: 16),
          Text(task.description),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}
