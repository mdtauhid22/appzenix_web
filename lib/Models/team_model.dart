// models/team_model.dart
class TeamMember {
  final String name;
  final String role;
  final String bio;
  final String imageUrl;
  final Map<String, String> socialLinks;

  TeamMember({
    required this.name,
    required this.role,
    required this.bio,
    required this.imageUrl,
    required this.socialLinks,
  });
}