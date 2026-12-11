class Meal {
  final String id;
  final String title;
  final String category;
  final String image;
  final String area;
  final String instructions;

  /// Date when it was marked (null if it is not in the library)
  final String? cookedAt;

  const new({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.area,
    required this.instructions,
    this.cookedAt,
  });
}
