import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/task_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ApiService _api = ApiService();
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  bool _onlyPending = false;
  Future<List<Task>>? _results;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Escribe una palabra para buscar';
    if (text.length < 3) return 'Escribe al menos 3 letras';
    return null;
  }

  void _search() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _results = _api.searchTasks(
        _controller.text.trim(),
        onlyPending: _onlyPending,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar tareas')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Título de la tarea',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validate,
                    onFieldSubmitted: (_) => _search(),
                  ),
                  SwitchListTile(
                    title: const Text('Solo pendientes'),
                    value: _onlyPending,
                    onChanged: (value) {
                      setState(() => _onlyPending = value);
                      if (_results != null) _search();
                    },
                  ),
                  FilledButton.icon(
                    onPressed: _search,
                    icon: const Icon(Icons.search),
                    label: const Text('Buscar'),
                  ),
                ],
              ),
            ),
          ),
          Expanded(child: _buildResults()),
        ],
      ),
    );
  }

  Widget _buildResults() {
    if (_results == null) {
      return const Center(child: Text('Busca entre todas las tareas.'));
    }
    return FutureBuilder<List<Task>>(
      future: _results,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return ErrorView(
            message: 'No pudimos buscar las tareas.',
            onRetry: _search,
          );
        }
        final tasks = snapshot.data ?? [];
        if (tasks.isEmpty) {
          return const Center(child: Text('No encontramos tareas.'));
        }
        return ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) => TaskCard(task: tasks[index]),
        );
      },
    );
  }
}
