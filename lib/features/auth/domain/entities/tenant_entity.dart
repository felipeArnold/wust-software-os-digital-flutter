class TenantEntity {
  const TenantEntity({
    required this.id,
    required this.name,
    required this.country,
    required this.currency,
    required this.timezone,
    required this.locale,
  });

  final int id;
  final String name;
  final String country;
  final String currency;
  final String timezone;
  final String locale;

  bool get isBrazil => country.toUpperCase() == 'BR';
}
