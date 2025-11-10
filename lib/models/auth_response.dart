class AuthResponse {
  final bool success;
  final String message;
  final UserInfo? user;
  final Tokens? tokens;
  final String? authType;
  final String? loginTime;
  final String? sessionExpiry;

  AuthResponse({
    required this.success,
    required this.message,
    this.user,
    this.tokens,
    this.authType,
    this.loginTime,
    this.sessionExpiry,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      user: json['user'] != null 
          ? UserInfo.fromJson(json['user'] as Map<String, dynamic>) 
          : null,
      tokens: json['tokens'] != null 
          ? Tokens.fromJson(json['tokens'] as Map<String, dynamic>) 
          : null,
      authType: json['authType'] as String?,
      loginTime: json['loginTime'] as String?,
      sessionExpiry: json['sessionExpiry'] as String?,
    );
  }
}

class UserInfo {
  final int id;
  final String username;
  final String role;

  UserInfo({required this.id, required this.username, required this.role});

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      id: json['id'] as int,
      username: json['username'] as String,
      role: json['role'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'username': username, 'role': role};
  }
}

class Tokens {
  final String accessToken;
  final String refreshToken;

  Tokens({required this.accessToken, required this.refreshToken});

  factory Tokens.fromJson(Map<String, dynamic> json) {
    return Tokens(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'accessToken': accessToken, 'refreshToken': refreshToken};
  }
}
