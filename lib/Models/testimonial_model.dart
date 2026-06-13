// models/testimonial_model.dart
class TestimonialModel {
  final String id;
  final String name;
  final String position;
  final String content;
  final int rating;
  final String imageUrl;

  TestimonialModel({
    required this.id,
    required this.name,
    required this.position,
    required this.content,
    required this.rating,
    required this.imageUrl,
  });
}