class Success {
  final int status;
  final String message;

  Success({
    required this.message,
    required this.status,
  });

  factory Success.fromJson(Map<String, dynamic> json) {
    return Success(
      status: json['status'] ?? 404,
      message: json['message'] ?? ''
    );
  }
}
