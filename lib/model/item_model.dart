class ItemModel {
  final String name;
  final String? description;
  final double price;
  final int quantity;
  final String imageUrl;

  ItemModel({
    required this.name,
    required this.price,
    required this.quantity,
    required this.imageUrl,
    this.description,
  });
}
