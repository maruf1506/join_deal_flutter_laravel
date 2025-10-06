class Login {
  final int status;
  final String message;
  final int id;
  final String email;
  final String name;


  Login({
    required this.id,
    required this.message,
    required this.email,
    required this.name,
    required this.status,
  });

  factory Login.fromJson(Map<String, dynamic> json) {
    final user = json['user'] ?? {};
    return Login(
      status: json['status'] ?? 404,
      message: json['message'] ?? '',
      id: user['id'],
      name: user['name'].toString() ?? '',
      email: user['email'].toString() ?? '',
    );
  }
}
