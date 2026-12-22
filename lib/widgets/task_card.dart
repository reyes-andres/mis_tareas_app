import 'package:material_ui/material_ui.dart';

import '../models/task.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Icon(
          task.completed ? Icons.check_circle : Icons.pending_outlined,
          color: task.completed ? Colors.green : Colors.orange,
        ),
        title: Text(task.title),
        subtitle: Text(task.completed ? 'Completada' : 'Pendiente'),
      ),
    );
  }
}
