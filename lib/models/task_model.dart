import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final String userId;
  final bool isCompleted;
  final String priority; // 'Low', 'Medium', 'High'
  final String category; // 'Work', 'Personal', 'Shopping', 'Health', 'Others'

  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.userId,
    this.isCompleted = false,
    this.priority = 'Medium',
    this.category = 'Personal',
  });

  // Convert TaskModel to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),
      'userId': userId,
      'isCompleted': isCompleted,
      'priority': priority,
      'category': category,
    };
  }

  // Create TaskModel from Firestore Document
  factory TaskModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    
    if (data == null) {
      throw Exception("Document data is null");
    }

    final timestamp = data['createdAt'] as Timestamp?;
    
    return TaskModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      createdAt: timestamp != null ? timestamp.toDate() : DateTime.now(),
      userId: data['userId'] ?? '',
      isCompleted: data['isCompleted'] ?? false,
      priority: data['priority'] ?? 'Medium',
      category: data['category'] ?? 'Personal',
    );
  }
}
