class ServiceEntity {
  const ServiceEntity({required this.id, required this.name, required this.price});

  final int id;
  final String name;
  final double price;

  factory ServiceEntity.fromJson(Map<String, dynamic> json) {
    return ServiceEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }
}
