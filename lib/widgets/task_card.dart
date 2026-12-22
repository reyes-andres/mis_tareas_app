import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/task.dart';
import '../providers/favorites_provider.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<FavoritesProvider>().isFavorite(task.id);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Icon(
          task.completed ? Icons.check_circle : Icons.pending_outlined,
          color: task.completed ? Colors.green : Colors.orange,
        ),
        title: Text(task.title),
        subtitle: Text(task.completed ? 'Completada' : 'Pendiente'),
        trailing: IconButton(
          tooltip: isFavorite ? 'Quitar de favoritas' : 'Agregar a favoritas',
          icon: Icon(
            isFavorite ? Icons.star : Icons.star_border,
            color: isFavorite ? Colors.amber : null,
          ),
          onPressed: () => context.read<FavoritesProvider>().toggle(task),
        ),
      ),
    );
  }
}