class AppUser {
  final String id;
  final String username;
  final String fullName;
  final String role;
  final bool active;

  const AppUser({
    required this.id,
    required this.username,
    required this.fullName,
    required this.role,
    required this.active,
  });
}