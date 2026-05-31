import 'package:wust_os_digital/features/clients/domain/entities/person_entity.dart';
import 'package:wust_os_digital/features/vehicles/domain/entities/vehicle_entity.dart';

class ServiceOrderEntity {
  const ServiceOrderEntity({
    required this.id,
    required this.number,
    required this.status,
    required this.priority,
    required this.openingDate,
    required this.totalValue,
    required this.partsValue,
    required this.laborValue,
    this.person,
    this.vehicle,
    this.attachments = const [],
    this.products = const [],
    this.services = const [],
  });

  final int id;
  final String number;
  final String status;
  final String priority;
  final DateTime openingDate;
  final double totalValue;
  final double partsValue;
  final double laborValue;
  final PersonEntity? person;
  final VehicleEntity? vehicle;
  final List<String> attachments;
  final List<OrderItemEntity> products;
  final List<OrderItemEntity> services;

  factory ServiceOrderEntity.fromJson(Map<String, dynamic> json) {
    final personJson = json['person'] as Map<String, dynamic>?;
    final vehicleJson = json['vehicle'] as Map<String, dynamic>?;

    return ServiceOrderEntity(
      id: json['id'] as int,
      number: json['number'] as String,
      status: json['status'] as String,
      priority: json['priority'] as String,
      openingDate: DateTime.parse(json['opening_date'] as String),
      totalValue: (json['total_value'] as num?)?.toDouble() ?? 0,
      partsValue: (json['parts_value'] as num?)?.toDouble() ?? 0,
      laborValue: (json['labor_value'] as num?)?.toDouble() ?? 0,
      person: personJson != null ? PersonEntity.fromJson(personJson) : null,
      vehicle: vehicleJson != null ? VehicleEntity.fromJson(vehicleJson) : null,
      attachments: List<String>.from(json['attachments'] as List? ?? []),
      products: ((json['products'] as List?) ?? [])
          .map((e) => OrderItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      services: ((json['services'] as List?) ?? [])
          .map((e) => OrderItemEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class OrderItemEntity {
  const OrderItemEntity({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    required this.discount,
  });

  final String name;
  final int quantity;
  final double unitPrice;
  final double discount;

  double get total => (unitPrice * quantity) - discount;

  factory OrderItemEntity.fromJson(Map<String, dynamic> json) {
    return OrderItemEntity(
      name: json['product_name'] as String? ?? json['service_name'] as String? ?? '',
      quantity: json['quantity'] as int? ?? 1,
      unitPrice: (json['unit_price'] as num?)?.toDouble() ?? 0,
      discount: (json['discount'] as num?)?.toDouble() ?? 0,
    );
  }
}
