import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/task.dart';
import '../models/user.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<dynamic>> _getList(String path) async {
    final response = await http
        .get(
      Uri.parse('$_baseUrl$path'),
      headers: {'Accept': 'application/json'},
    )
        .timeout(const Duration(seconds: 5));

    if (response.statusCode != 200) {
      throw Exception('No se pudieron cargar los datos ${response.statusCode}');
    }
    return jsonDecode(response.body) as List<dynamic>;
  }

  Future<List<User>> getUsers() async {
    final data = await _getList('/users');
    return data
        .map((item) => User.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Task>> getTasksByUser(int userId) async {
    final data = await _getList('/todos?userId=$userId');
    return data
        .map((item) => Task.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Task>> searchTasks(
      String text, {
        required bool onlyPending,
      }) async {
    final data = await _getList('/todos');
    return data
        .map((item) => Task.fromJson(item as Map<String, dynamic>))
        .where((task) => task.title.toLowerCase().contains(text.toLowerCase()))
        .where((task) => !onlyPending || !task.completed)
        .toList();
  }
}