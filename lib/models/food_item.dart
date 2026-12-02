class FoodItem {
  final String id;
  final String name;
  final String categoryId;
  final double price;
  final String description;
  final String imageUrl;
  final double rating;
  final int calories;
  final int prepTimeMinutes;
  final bool isPopular;
  final bool isVegetarian;

  FoodItem({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.calories,
    required this.prepTimeMinutes,
    this.isPopular = false,
    this.isVegetarian = false,
  });
}
