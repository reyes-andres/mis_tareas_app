
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/task.dart';

class FavoritesStorage {
  static const String _key = 'favorite_tasks';
  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  Future<List<Task>> load() async {
    final saved = await _prefs.getStringList(_key) ?? [];
    return saved
        .map((text) => Task.fromJson(jsonDecode(text) as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Task> tasks) {
    final data = tasks.map((task) => jsonEncode(task.toJson())).toList();
    return _prefs.setStringList(_key, data);
  }
}