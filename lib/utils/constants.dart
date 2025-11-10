class AppConstants {
  // API Base URL - Configurado para Android Emulator
  // Para Android Emulator: usar 10.0.2.2 (apunta a localhost de la PC)
  // Para dispositivo físico: usar IP de la PC (ej: http://192.168.1.100:3000)
  // Para iOS Simulator: usar localhost:3000
  static const String baseUrl = 'http://10.0.2.2:3000';

  // Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String usersEndpoint = '/auth/manage/users';

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userInfoKey = 'user_info';

  // Timeouts
  static const Duration requestTimeout = Duration(seconds: 30);

  // Roles
  static const String roleAdmin = 'admin';
  static const String roleViewer = 'viewer';
  static const String roleAdminManageUsers = 'admin_manage_users';

  // Available roles for create/edit (excluding protected role)
  static const List<String> availableRoles = [roleAdmin, roleViewer];

  // Role Colors
  static const int colorAdmin = 0xFF2196F3; // Blue
  static const int colorViewer = 0xFF4CAF50; // Green
  static const int colorAdminManageUsers = 0xFF9C27B0; // Purple

  // Validation
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 50;
  static const int minPasswordLength = 6;
}
