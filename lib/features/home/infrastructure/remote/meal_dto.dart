class MealDto {
  final String id;
  final String title;
  final String category;
  final String image;
  final String area;
  final String instructions;

  const new({
    required this.id,
    required this.title,
    required this.category,
    required this.image,
    required this.area,
    required this.instructions,
  });

  factory MealDto.fromJson(Map<String, dynamic> json) {
    return MealDto(
      id: json['idMeal'],
      title: json['strMeal'],
      category: json['strCategory'] ?? '',
      image: json['strMealThumb'],
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
    );
  }
}
