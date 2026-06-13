// models/service_model.dart
class ServiceModel {
  final String id;
  final dynamic icon;
  final String title;
  final String description;
  final List<String> features;
  final String price;
  final dynamic color;

  ServiceModel({
    required this.id,
    required this.icon,
    required this.title,
    required this.description,
    required this.features,
    required this.price,
    required this.color,
  });
}