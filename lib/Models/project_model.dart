// models/project_model.dart
class ProjectModel {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final String description;
  final List<String> technologies;
  final String? liveUrl;
  final String? githubUrl;

  ProjectModel({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.description,
    required this.technologies,
    this.liveUrl,
    this.githubUrl,
  });
}