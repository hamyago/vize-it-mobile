class User {
  final String id;
  final String phoneE164;
  final String fullName;
  final String role;
  final String locale;

  User({
    required this.id,
    required this.phoneE164,
    required this.fullName,
    required this.role,
    required this.locale,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      phoneE164: json['phone_e164'],
      fullName: json['full_name'],
      role: json['role'],
      locale: json['locale'] ?? 'fr',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'phone_e164': phoneE164,
    'full_name': fullName,
    'role': role,
    'locale': locale,
  };

  bool get isEmployee => role == 'employee';
  bool get isAgent => role == 'agent';
  bool get isAdmin => role == 'company_admin' || role == 'super_admin';
}
