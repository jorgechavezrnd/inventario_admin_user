import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/users_provider.dart';
import '../widgets/user_card.dart';
import '../widgets/loading_indicator.dart';
import 'create_user_screen.dart';
import 'edit_user_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Cargar usuarios después de que el widget esté construido
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUsers();
    });
  }

  Future<void> _loadUsers() async {
    final authProvider = context.read<AuthProvider>();
    final usersProvider = context.read<UsersProvider>();

    if (authProvider.accessToken != null) {
      try {
        await usersProvider.fetchUsers(authProvider.accessToken!);
      } catch (e) {
        if (e.toString().contains('TOKEN_EXPIRED')) {
          if (!mounted) return;
          authProvider.handleTokenExpiration();
          Navigator.of(context).pushReplacementNamed('/login');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Sesión expirada. Por favor inicia sesión nuevamente.',
              ),
              backgroundColor: Colors.orange,
            ),
          );
        } else {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString().replaceAll('Exception: ', '')),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Future<void> _handleLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro que deseas cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sí, cerrar sesión'),
          ),
        ],
      ),
    );

    if (shouldLogout == true) {
      if (!mounted) return;
      final authProvider = context.read<AuthProvider>();
      final usersProvider = context.read<UsersProvider>();

      await authProvider.logout();
      usersProvider.clearUsers();

      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/login');
    }
  }

  Future<void> _handleDeleteUser(int userId, String username) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar Usuario'),
        content: Text(
          '¿Estás seguro que deseas eliminar al usuario "$username"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sí, eliminar'),
          ),
        ],
      ),
    );

    if (shouldDelete == true) {
      final authProvider = context.read<AuthProvider>();
      final usersProvider = context.read<UsersProvider>();

      try {
        await usersProvider.deleteUser(authProvider.accessToken!, userId);
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Usuario "$username" eliminado exitosamente'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        if (e.toString().contains('TOKEN_EXPIRED')) {
          if (!mounted) return;
          authProvider.handleTokenExpiration();
          Navigator.of(context).pushReplacementNamed('/login');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Sesión expirada. Por favor inicia sesión nuevamente.',
              ),
              backgroundColor: Colors.orange,
            ),
          );
        } else {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString().replaceAll('Exception: ', '')),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _navigateToCreateUser() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CreateUserScreen()));
  }

  void _navigateToEditUser(int userId, String username, String currentRole) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => EditUserScreen(
          userId: userId,
          username: username,
          currentRole: currentRole,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Usuarios'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Cerrar sesión',
          ),
        ],
      ),
      body: Consumer<UsersProvider>(
        builder: (context, usersProvider, child) {
          if (usersProvider.isLoading && usersProvider.users.isEmpty) {
            return const LoadingIndicator(message: 'Cargando usuarios...');
          }

          if (usersProvider.users.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay usuarios',
                    style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Toca el botón + para agregar un usuario',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _loadUsers,
            child: ListView.builder(
              itemCount: usersProvider.users.length,
              itemBuilder: (context, index) {
                final user = usersProvider.users[index];
                return UserCard(
                  user: user,
                  onEdit: user.isProtected
                      ? null
                      : () => _navigateToEditUser(
                          user.id,
                          user.username,
                          user.role,
                        ),
                  onDelete: user.isProtected
                      ? null
                      : () => _handleDeleteUser(user.id, user.username),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreateUser,
        tooltip: 'Crear usuario',
        child: const Icon(Icons.add),
      ),
    );
  }
}
