class User {
  final int id;
  final String username;
  final String role;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.username,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    // Debug: ver qué datos recibimos
    print('Parsing user JSON: $json');
    
    // Parsear ID de forma segura
    int userId;
    if (json['id'] == null) {
      throw Exception('User ID is null');
    } else if (json['id'] is int) {
      userId = json['id'];
    } else if (json['id'] is String) {
      userId = int.parse(json['id']);
    } else {
      throw Exception('Invalid user ID type: ${json['id'].runtimeType}');
    }
    
    return User(
      id: userId,
      username: json['username']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'].toString())
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'].toString())
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'role': role,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  bool get isProtected => role == 'admin_manage_users';
}
