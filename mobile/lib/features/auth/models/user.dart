enum UserRole { admin, driver }

UserRole userRoleFromString(String value) =>
    value == 'driver' ? UserRole.driver : UserRole.admin;

class AppUser {
  AppUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    required this.mobile,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
    id: json['id'] as int,
    fullName: json['fullName'] as String?,
    email: json['email'] as String,
    role: userRoleFromString(json['role'] as String? ?? 'admin'),
    mobile: json['mobile'] as String?,
  );

  final int id;
  final String? fullName;
  final String email;
  final UserRole role;
  final String? mobile;

  String get displayName => fullName ?? email;
}
