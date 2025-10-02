import 'package:flutter/material.dart';
import '../models/recipe.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // Sample recipe data
  final List<Recipe> recipes = [
    Recipe(
      name: "Chicken Biryani",
      description:
          "A South Asian rice dish made with spiced chicken, rice, and herbs.",
      imagePath: "assets/chicken_biryani.jpg",
      ingredients: [
        "2 cups basmati rice",
        "500g chicken (bone-in pieces preferred)",
        "2 large onions, thinly sliced",
        "2 tomatoes, chopped",
        "1/2 cup plain yogurt",
        "2 tbsp ginger-garlic paste",
        "2-3 green chilies, slit",
        "Whole spices (4 cloves, 3 cardamom pods, 1 bay leaf, 1 cinnamon stick)",
        "2 tsp biryani masala or garam masala",
        "1 tsp turmeric powder",
        "1 tsp red chili powder",
        "Fresh coriander leaves",
        "Fresh mint leaves",
        "4 tbsp cooking oil or ghee",
        "Salt, to taste",
      ],
      instructions: [
        "Wash and soak basmati rice for 30 minutes, then cook until 70% done. Drain and set aside.",
        "Heat oil/ghee in a large pot, fry whole spices until aromatic.",
        "Add sliced onions and sauté until golden brown. Remove half for garnishing.",
        "Add ginger-garlic paste, tomatoes, green chilies, and cook until soft.",
        "Add chicken pieces, yogurt, turmeric, chili powder, biryani masala, and salt. Cook until chicken is tender and oil separates.",
        "Layer half of the cooked rice over the chicken, then sprinkle with fried onions, mint, and coriander.",
        "Add remaining rice as the top layer. Drizzle with a little ghee and saffron milk (optional).",
        "Cover tightly and cook on low heat (dum) for 20–25 minutes.",
        "Fluff gently and serve hot with raita or salad.",
      ],
      prepTime: 30,
      cookTime: 45,
      difficulty: "Hard",
      starRating: 5,
    ),
    Recipe(
      name: "Pasta",
      description:
          "A simple pasta dish cooked with tomato sauce, garlic, and herbs.",
      imagePath: "assets/pasta.png",
      ingredients: [
        "250g pasta (penne or spaghetti)",
        "2 tbsp olive oil",
        "3 garlic cloves, minced",
        "1 onion, finely chopped",
        "2 cups tomato puree or crushed tomatoes",
        "1 tsp dried oregano",
        "1 tsp dried basil",
        "1/2 tsp chili flakes (optional)",
        "Salt, to taste",
        "Black pepper, to taste",
        "Grated parmesan cheese (for serving)",
        "Fresh basil leaves (for garnish)",
      ],
      instructions: [
        "Boil pasta in salted water until al dente. Drain and reserve some pasta water.",
        "Heat olive oil in a pan, sauté garlic and onion until soft.",
        "Add tomato puree, oregano, basil, chili flakes, salt, and pepper. Simmer for 10–15 minutes.",
        "Toss the cooked pasta into the sauce, adding a splash of pasta water if needed.",
        "Mix well until pasta is coated in sauce.",
        "Serve hot, topped with grated parmesan and fresh basil leaves.",
      ],
      prepTime: 10,
      cookTime: 20,
      difficulty: "Medium",
      starRating: 4,
    ),
    Recipe(
      name: "Club Sandwich",
      description:
          "Sandwich filled with chicken, and vegetables, served with fries",
      imagePath: "assets/club_sandwich.jpg",
      ingredients: [
        "6 slices of bread",
        "200g cooked chicken breast, sliced or shredded",
        "4 lettuce leaves",
        "2 tomatoes, sliced",
        "4 slices of cheese (cheddar or American)",
        "4 slices of cooked bacon or turkey bacon (optional)",
        "4 tbsp mayonnaise",
        "2 boiled eggs, sliced (optional)",
        "Butter, for toasting",
        "Salt and black pepper, to taste",
        "Toothpicks, for holding the sandwich",
      ],
      instructions: [
        "Lightly toast the bread slices with butter.",
        "Spread mayonnaise on one side of each toasted slice.",
        "Place lettuce, tomato slices, and chicken on the first slice of bread.",
        "Add a second slice of bread, then layer cheese, bacon (optional), and sliced egg.",
        "Top with the third slice of bread, mayonnaise side down.",
        "Secure the sandwich with toothpicks and cut into quarters.",
        "Serve with French fries or potato chips.",
      ],
      prepTime: 15,
      cookTime: 10,
      difficulty: "Easy",
      starRating: 2,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Recipes"),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, '/detail', arguments: recipe);
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    // Recipe image placeholder
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.asset(
                        recipe.imagePath,
                        height: 120,
                        width: 120,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Recipe info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            recipe.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            recipe.description,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.timer,
                                size: 16,
                                color: Colors.grey.shade600,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                "${recipe.prepTime + recipe.cookTime} min",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(5, (index) {
                                  return Icon(
                                    index < recipe.starRating
                                        ? Icons.star
                                        : Icons.star_border,
                                    size: 16,
                                    color: index < recipe.starRating
                                        ? Colors.amber
                                        : Colors.grey.shade300,
                                  );
                                }),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                recipe.difficulty,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Colors.grey.shade400,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
