import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../services/favorites_storage.dart';

class FavoritesProvider extends ChangeNotifier {
  final FavoritesStorage _storage = FavoritesStorage();
  List<Task> _favorites = [];

  List<Task> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(int taskId) => _favorites.any((task) => task.id == taskId);

  Future<void> load() async {
    _favorites = await _storage.load();
    notifyListeners();
  }

  Future<void> toggle(Task task) async {
    if (isFavorite(task.id)) {
      _favorites.removeWhere((item) => item.id == task.id);
    } else {
      _favorites.add(task);
    }
    notifyListeners();
    await _storage.save(_favorites);
  }
}
