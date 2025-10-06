class Register {
  final int status;
  final String message;

  Register({
    required this.status,
    required this.message,
  });

  factory Register.fromJson(Map<String, dynamic> json) {
    return Register(
      status: json['status'] ?? 404,
      message: json['message'] ?? '',
    );
  }
}
