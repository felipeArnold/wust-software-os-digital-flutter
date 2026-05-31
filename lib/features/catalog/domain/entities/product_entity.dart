class ProductEntity {
  const ProductEntity({required this.id, required this.name, required this.priceSale});

  final int id;
  final String name;
  final double priceSale;

  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      priceSale: (json['price_sale'] as num).toDouble(),
    );
  }
}
