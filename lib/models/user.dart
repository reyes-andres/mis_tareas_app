class User {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String companyName;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.companyName,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as int,
      name: json['name'] as String? ?? 'Sin nombre',
      email: json['email'] as String? ?? 'Sin correo',
      phone: json['phone'] as String? ?? 'Sin teléfono',
      companyName: json['company']?['name'] as String? ?? 'Sin empresa',
    );
  }
}
