class Category {
  const Category({
    required this.id,
    required this.name,
    required this.colorArgb,
    required this.imageUrl,
  });

  factory Category.fromJson(Map<String, Object?> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      colorArgb: json['color'] as int,
      imageUrl: json['image'] as String,
    );
  }

  final String id;
  final String name;
  final int colorArgb;
  final String imageUrl;
}
