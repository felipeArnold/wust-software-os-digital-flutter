import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/features/catalog/domain/entities/product_entity.dart';
import 'package:wust_os_digital/features/catalog/domain/entities/service_entity.dart';
import 'package:wust_os_digital/features/clients/domain/entities/person_entity.dart';
import 'package:wust_os_digital/features/vehicles/domain/entities/vehicle_entity.dart';

class WizardOrderItem {
  const WizardOrderItem({
    required this.name,
    required this.quantity,
    required this.unitPrice,
    this.id,
    this.discount = 0,
  });

  final int? id;
  final String name;
  final int quantity;
  final double unitPrice;
  final double discount;

  double get total => (unitPrice * quantity) - discount;

  WizardOrderItem copyWith({int? quantity, double? discount}) {
    return WizardOrderItem(
      id: id,
      name: name,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice,
      discount: discount ?? this.discount,
    );
  }

  Map<String, dynamic> toJson({bool isProduct = true}) => {
        if (id != null) (isProduct ? 'product_id' : 'service_id'): id,
        (isProduct ? 'product_name' : 'service_name'): name,
        'quantity': quantity,
        'unit_price': unitPrice,
        'discount': discount,
      };
}

class WizardState {
  const WizardState({
    this.client,
    this.vehicle,
    this.photos = const [],
    this.products = const [],
    this.services = const [],
    this.description,
    this.priority = 'medium',
    this.currentStep = 0,
  });

  final PersonEntity? client;
  final VehicleEntity? vehicle;
  final List<File> photos;
  final List<WizardOrderItem> products;
  final List<WizardOrderItem> services;
  final String? description;
  final String priority;
  final int currentStep;

  double get totalParts => products.fold(0, (sum, p) => sum + p.total);
  double get totalServices => services.fold(0, (sum, s) => sum + s.total);
  double get total => totalParts + totalServices;

  bool get step1Valid => client != null;

  WizardState copyWith({
    PersonEntity? client,
    VehicleEntity? vehicle,
    List<File>? photos,
    List<WizardOrderItem>? products,
    List<WizardOrderItem>? services,
    String? description,
    String? priority,
    int? currentStep,
  }) {
    return WizardState(
      client: client ?? this.client,
      vehicle: vehicle ?? this.vehicle,
      photos: photos ?? this.photos,
      products: products ?? this.products,
      services: services ?? this.services,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      currentStep: currentStep ?? this.currentStep,
    );
  }
}

final wizardNotifierProvider = NotifierProvider<WizardNotifier, WizardState>(
  WizardNotifier.new,
);

class WizardNotifier extends Notifier<WizardState> {
  @override
  WizardState build() => const WizardState();

  void selectClient(PersonEntity client) => state = state.copyWith(client: client, vehicle: null);
  void selectVehicle(VehicleEntity vehicle) => state = state.copyWith(vehicle: vehicle);
  void clearVehicle() => state = state.copyWith(vehicle: null);

  void addPhoto(File photo) => state = state.copyWith(photos: [...state.photos, photo]);
  void removePhoto(int index) {
    final photos = [...state.photos]..removeAt(index);
    state = state.copyWith(photos: photos);
  }

  void addProduct(ProductEntity product) {
    final existing = state.products.indexWhere((p) => p.id == product.id);
    if (existing >= 0) {
      final updated = [...state.products];
      updated[existing] = updated[existing].copyWith(quantity: updated[existing].quantity + 1);
      state = state.copyWith(products: updated);
    } else {
      state = state.copyWith(
        products: [
          ...state.products,
          WizardOrderItem(id: product.id, name: product.name, quantity: 1, unitPrice: product.priceSale),
        ],
      );
    }
  }

  void addService(ServiceEntity service) {
    final existing = state.services.indexWhere((s) => s.id == service.id);
    if (existing >= 0) {
      final updated = [...state.services];
      updated[existing] = updated[existing].copyWith(quantity: updated[existing].quantity + 1);
      state = state.copyWith(services: updated);
    } else {
      state = state.copyWith(
        services: [
          ...state.services,
          WizardOrderItem(id: service.id, name: service.name, quantity: 1, unitPrice: service.price),
        ],
      );
    }
  }

  void removeProduct(int index) {
    final updated = [...state.products]..removeAt(index);
    state = state.copyWith(products: updated);
  }

  void removeService(int index) {
    final updated = [...state.services]..removeAt(index);
    state = state.copyWith(services: updated);
  }

  void setDescription(String value) => state = state.copyWith(description: value);
  void setPriority(String value) => state = state.copyWith(priority: value);

  void nextStep() {
    if (state.currentStep < 3) state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void previousStep() {
    if (state.currentStep > 0) state = state.copyWith(currentStep: state.currentStep - 1);
  }

  void reset() => state = const WizardState();
}
