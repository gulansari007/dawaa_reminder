class MedicineModel {
  final int? id;
  final String name;
  final String time; // "08:00"
  final String status; // pending | taken | missed

  MedicineModel({
    this.id,
    required this.name,
    required this.time,
    this.status = 'pending',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'time': time,
      'status': status,
    };
  }

  factory MedicineModel.fromMap(Map<String, dynamic> map) {
    return MedicineModel(
      id: map['id'],
      name: map['name'],
      time: map['time'],
      status: map['status'],
    );
  }
}
