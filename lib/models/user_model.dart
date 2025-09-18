import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String? id;
  final String name;
  final String location;
  final String company;
  final String image;
  final DateTime createdAt;

  UserModel({
    this.id,
    required this.name,
    required this.location,
    required this.company,
    required this.image,
    required this.createdAt,
  });

  // Convert UserModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'location': location,
      'company': company,
      'image': image,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create UserModel from Firestore document
  factory UserModel.fromMap(Map<String, dynamic> map, String id) {
    return UserModel(
      id: id,
      name: map['name'] ?? '',
      location: map['location'] ?? '',
      company: map['company'] ?? '',
      image: map['image'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  // Create UserModel from Firestore DocumentSnapshot
  factory UserModel.fromDocument(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return UserModel.fromMap(data, doc.id);
  }

  // Copy with method for updating user data
  UserModel copyWith({
    String? id,
    String? name,
    String? location,
    String? company,
    String? image,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      company: company ?? this.company,
      image: image ?? this.image,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'UserModel{id: $id, name: $name, location: $location, company: $company, image: $image, createdAt: $createdAt}';
  }
}
