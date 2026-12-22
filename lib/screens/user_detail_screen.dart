import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/task_card.dart';

class UserDetailScreen extends StatefulWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  State<UserDetailScreen> createState() => _UserDetailScreenState();
}

class _UserDetailScreenState extends State<UserDetailScreen> {
  final ApiService _api = ApiService();
  late Future<List<Task>> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = _api.getTasksByUser(widget.user.id);
  }

  void _retry() {
    setState(() {
      _tasks = _api.getTasksByUser(widget.user.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.user;
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.business),
            title: Text(user.companyName),
            subtitle: Text(user.email),
          ),
          ListTile(leading: const Icon(Icons.phone), title: Text(user.phone)),
          const Divider(),
          Expanded(
            child: FutureBuilder<List<Task>>(
              future: _tasks,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return ErrorView(
                    message: 'No pudimos cargar las tareas.',
                    onRetry: _retry,
                  );
                }
                final tasks = snapshot.data ?? [];
                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) => TaskCard(task: tasks[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
