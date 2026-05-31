class PersonEntity {
  const PersonEntity({
    required this.id,
    required this.name,
    this.surname,
    this.document,
    this.phone,
    this.email,
  });

  final int id;
  final String name;
  final String? surname;
  final String? document;
  final String? phone;
  final String? email;

  String get fullName => surname != null ? '$name $surname' : name;

  factory PersonEntity.fromJson(Map<String, dynamic> json) {
    return PersonEntity(
      id: json['id'] as int,
      name: json['name'] as String,
      surname: json['surname'] as String?,
      document: json['document'] as String?,
      phone: json['phone'] as String?,
      email: json['email'] as String?,
    );
  }
}
