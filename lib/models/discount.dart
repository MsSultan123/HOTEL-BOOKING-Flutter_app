class Discount {
  final String id;
  final String code;
  final String description;
  final double percentage;
  final bool isActive;

  const Discount({
    required this.id,
    required this.code,
    required this.description,
    required this.percentage,
    required this.isActive,
  });

  Discount copyWith({
    bool? isActive,
  }) {
    return Discount(
      id: id,
      code: code,
      description: description,
      percentage: percentage,
      isActive: isActive ?? this.isActive,
    );
  }
}
