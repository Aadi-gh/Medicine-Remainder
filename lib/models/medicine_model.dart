/// Model class representing a medicine entry
class Medicine {
  final int? id;
  final String name;
  final String dose;
  final String time; // Stored as HH:mm format

  Medicine({
    this.id,
    required this.name,
    required this.dose,
    required this.time,
  });

  /// Convert Medicine object to Map for database operations
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'dose': dose,
      'time': time,
    };
  }

  /// Create Medicine object from Map (database row)
  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'] as int?,
      name: map['name'] as String,
      dose: map['dose'] as String,
      time: map['time'] as String,
    );
  }

  /// Create a copy of Medicine with updated fields
  Medicine copyWith({
    int? id,
    String? name,
    String? dose,
    String? time,
  }) {
    return Medicine(
      id: id ?? this.id,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      time: time ?? this.time,
    );
  }

  @override
  String toString() {
    return 'Medicine{id: $id, name: $name, dose: $dose, time: $time}';
  }
}
