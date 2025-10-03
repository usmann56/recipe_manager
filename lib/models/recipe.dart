class Recipe {
  final String name;
  final String description;
  final String imagePath;
  final List<String> ingredients;
  final List<String> instructions;
  final int prepTime;
  final int cookTime;
  final String difficulty;
  final int starRating; // Rating from 0 to 5
  final bool isFavorite; // Whether the recipe is marked as favorite

  Recipe({
    required this.name,
    required this.description,
    required this.imagePath,
    required this.ingredients,
    required this.instructions,
    required this.prepTime,
    required this.cookTime,
    required this.difficulty,
    required this.starRating,
    required this.isFavorite,
  });
}
