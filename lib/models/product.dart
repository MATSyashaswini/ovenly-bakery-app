class Product {
  final String id;
  final String name;
  final String image;
  final double price;
  final String category;

  // ✅ OPTIONAL (fix error)
  final List<String> ingredients;
  final String recipe;

  // ✅ OPTIONAL (fix isFeatured error)
  final bool isFeatured;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.category,

    // ✅ DEFAULT VALUES (IMPORTANT FIX)
    this.ingredients = const [],
    this.recipe = "",
    this.isFeatured = false,
  });
}