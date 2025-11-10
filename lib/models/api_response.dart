class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final int? count;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.count,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic)? fromJsonT,
  ) {
    return ApiResponse<T>(
      success: json['success'],
      message: json['message'],
      data: fromJsonT != null && json['data'] != null
          ? fromJsonT(json['data'])
          : json['data'],
      count: json['count'],
    );
  }
}
