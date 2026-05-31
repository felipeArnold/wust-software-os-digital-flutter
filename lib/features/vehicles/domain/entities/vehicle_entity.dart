class VehicleEntity {
  const VehicleEntity({
    required this.id,
    required this.plate,
    this.brand,
    this.model,
    this.year,
    this.color,
    this.type,
  });

  final int id;
  final String plate;
  final String? brand;
  final String? model;
  final int? year;
  final String? color;
  final String? type;

  String get label => [brand, model, '($plate)'].whereType<String>().join(' ');

  factory VehicleEntity.fromJson(Map<String, dynamic> json) {
    return VehicleEntity(
      id: json['id'] as int,
      plate: json['plate'] as String,
      brand: json['brand'] as String?,
      model: json['model'] as String?,
      year: json['year'] as int?,
      color: json['color'] as String?,
      type: json['type'] as String?,
    );
  }
}
