class Planet {

  final int id;
  final String name;
  final double mass;
  final double gravity;
  final double rotationSpeed;

  Planet({
    required this.id,
    required this.name,
    required this.mass,
    required this.gravity,
    required this.rotationSpeed,
  });

  factory Planet.fromJson(Map<String, dynamic> json) {
    return Planet(
      id: json["id"],
      name: json["name"],
      mass: json["mass"].toDouble(),
      gravity: json["gravity"].toDouble(),
      rotationSpeed: json["rotationSpeed"].toDouble(),
    );
  }
}