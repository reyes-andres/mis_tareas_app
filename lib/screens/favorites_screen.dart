import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../widgets/task_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>().favorites;
    return Scaffold(
      appBar: AppBar(title: Text('Favoritas (${favorites.length})')),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          'Todavía no tienes tareas favoritas.\n'
              'Toca la estrella de una tarea para agregarla aquí.',
          textAlign: TextAlign.center,
        ),
      )
          : ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (context, index) => TaskCard(task: favorites[index]),
      ),
    );
  }
}