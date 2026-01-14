import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  String id;
  String name;
  String description;
  bool isChecked;

  Task({required this.id, required this.name, required this.description, required this.isChecked});

  Map<String, dynamic> toMap() {
    return {'name': name, 'description': description, 'isChecked': isChecked};
  }

  factory Task.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Task(
      id: doc.id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      isChecked: data['isChecked'] ?? false,
    );
  }
}