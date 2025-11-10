import 'dart:convert';
import 'package:http/http.dart' as http;
import '../utils/constants.dart';
import '../models/auth_response.dart';
import '../models/user.dart';

class ApiService {
  // Login
  Future<AuthResponse> login(String username, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('${AppConstants.baseUrl}${AppConstants.loginEndpoint}'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(AppConstants.requestTimeout);

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return AuthResponse.fromJson(data);
      } else if (response.statusCode == 423) {
        throw Exception('Cuenta bloqueada por múltiples intentos fallidos');
      } else {
        throw Exception(data['message'] ?? 'Error al iniciar sesión');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception('Error de conexión. Verifica tu conexión a internet.');
      }
      rethrow;
    }
  }

  // Get all users
  Future<List<User>> getUsers(String token) async {
    try {
      final response = await http
          .get(
            Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
          )
          .timeout(AppConstants.requestTimeout);

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final List<dynamic> usersJson = data['users'];
        return usersJson.map((json) => User.fromJson(json)).toList();
      } else if (response.statusCode == 401) {
        throw Exception('TOKEN_EXPIRED');
      } else if (response.statusCode == 403) {
        throw Exception('No tienes permisos para ver esta información');
      } else {
        throw Exception(data['message'] ?? 'Error al obtener usuarios');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception('Error de conexión. Verifica tu conexión a internet.');
      }
      rethrow;
    }
  }

  // Create user
  Future<void> createUser(
    String token,
    String username,
    String password,
    String role,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('${AppConstants.baseUrl}${AppConstants.usersEndpoint}'),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({
              'username': username,
              'password': password,
              'role': role,
            }),
          )
          .timeout(AppConstants.requestTimeout);

      final data = jsonDecode(response.body);

      if (response.statusCode == 201) {
        // Usuario creado exitosamente
        print('User created successfully: ${data['message']}');
        return;
      } else if (response.statusCode == 401) {
        throw Exception('TOKEN_EXPIRED');
      } else if (response.statusCode == 403) {
        throw Exception('No tienes permisos para crear usuarios');
      } else if (response.statusCode == 409) {
        throw Exception('El nombre de usuario ya existe');
      } else if (response.statusCode == 400) {
        throw Exception(data['message'] ?? 'Datos inválidos');
      } else {
        throw Exception(data['message'] ?? 'Error al crear usuario');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception('Error de conexión. Verifica tu conexión a internet.');
      }
      rethrow;
    }
  }

  // Update user role
  Future<User> updateUserRole(String token, int userId, String role) async {
    try {
      final response = await http
          .put(
            Uri.parse(
              '${AppConstants.baseUrl}${AppConstants.usersEndpoint}/$userId/role',
            ),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
            body: jsonEncode({'role': role}),
          )
          .timeout(AppConstants.requestTimeout);

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final userJson = Map<String, dynamic>.from(
          data['user'] as Map<String, dynamic>,
        );

        // Asegurar que existan timestamps
        if (userJson['created_at'] == null) {
          userJson['created_at'] = DateTime.now().toIso8601String();
        }
        if (userJson['updated_at'] == null) {
          userJson['updated_at'] = DateTime.now().toIso8601String();
        }

        return User.fromJson(userJson);
      } else if (response.statusCode == 401) {
        throw Exception('TOKEN_EXPIRED');
      } else if (response.statusCode == 403) {
        throw Exception('No se puede modificar el rol de este usuario');
      } else if (response.statusCode == 404) {
        throw Exception('Usuario no encontrado');
      } else if (response.statusCode == 400) {
        throw Exception(data['message'] ?? 'Rol inválido');
      } else {
        throw Exception(data['message'] ?? 'Error al actualizar rol');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception('Error de conexión. Verifica tu conexión a internet.');
      }
      rethrow;
    }
  }

  // Delete user
  Future<Map<String, dynamic>> deleteUser(String token, int userId) async {
    try {
      final response = await http
          .delete(
            Uri.parse(
              '${AppConstants.baseUrl}${AppConstants.usersEndpoint}/$userId',
            ),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
          )
          .timeout(AppConstants.requestTimeout);

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else if (response.statusCode == 401) {
        throw Exception('TOKEN_EXPIRED');
      } else if (response.statusCode == 403) {
        throw Exception('No se puede eliminar este usuario');
      } else if (response.statusCode == 404) {
        throw Exception('Usuario no encontrado');
      } else if (response.statusCode == 400) {
        throw Exception(data['message'] ?? 'No puedes eliminarte a ti mismo');
      } else {
        throw Exception(data['message'] ?? 'Error al eliminar usuario');
      }
    } catch (e) {
      if (e.toString().contains('SocketException') ||
          e.toString().contains('TimeoutException')) {
        throw Exception('Error de conexión. Verifica tu conexión a internet.');
      }
      rethrow;
    }
  }
}
