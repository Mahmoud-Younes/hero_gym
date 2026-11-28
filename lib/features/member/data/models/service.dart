class Service {
  final String id;
  final String name;
  final String description;
  final bool active;

  const Service({
    required this.id,
    required this.name,
    required this.description,
    required this.active,
  });

  factory Service.fromMap(String id, Map<String, dynamic> map) {
    return Service(
      id: id,
      name: (map['name'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      active: (map['active'] as bool?) ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'active': active,
    };
  }
}
