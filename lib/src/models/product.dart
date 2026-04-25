class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    this.imageUrl,
    this.imageAsset,
    required this.description,
    this.rating = 4.5,
  }) : assert(
          imageUrl != null || imageAsset != null,
          'Provide either imageUrl or imageAsset',
        );

  final String id;
  final String name;
  final String category;
  final double price;
  final String? imageUrl;
  final String? imageAsset;
  final String description;
  final double rating;
}

