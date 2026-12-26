class Meal {
  final String id;
  final String name;
  final String image;

  const Meal(this.id, this.name, this.image);

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    json['idMeal'] as String,
    json['strMeal'] as String,
    json['strMealThumb'] ?? '',
  );
}
