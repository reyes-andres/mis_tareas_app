import 'package:material_ui/material_ui.dart';

import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/error_view.dart';
import '../widgets/user_card.dart';
import 'favorites_screen.dart';
import 'search_screen.dart';
import 'user_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _api = ApiService();
  late Future<List<User>> _users;

  @override
  void initState() {
    super.initState();
    _users = _api.getUsers();
  }

  void _retry() {
    setState(() {
      _users = _api.getUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipo'),
        actions: [
          IconButton(
            tooltip: 'Buscar',
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const SearchScreen()),
            ),
          ),
          IconButton(
            tooltip: 'Favoritas',
            icon: const Icon(Icons.star),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const FavoritesScreen()),
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<User>>(
        future: _users,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: 'No pudimos cargar el equipo. Revisa tu conexión.',
              onRetry: _retry,
            );
          }
          final users = snapshot.data ?? [];
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) => UserCard(
              user: users[index],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => UserDetailScreen(user: users[index]),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}