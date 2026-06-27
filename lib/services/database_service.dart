import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String userId;

  DatabaseService({required this.userId});

  // Get collection reference for tasks
  CollectionReference get _taskCollection => _firestore.collection('tasks');

  // Create Task
  Future<void> createTask(
    String title, 
    String description, {
    String priority = 'Medium',
    String category = 'Personal',
  }) async {
    try {
      final newTask = TaskModel(
        id: '', // Firestore auto-generates the document ID
        title: title.trim(),
        description: description.trim(),
        createdAt: DateTime.now(),
        userId: userId,
        isCompleted: false,
        priority: priority,
        category: category,
      );

      await _taskCollection.add(newTask.toMap());
    } catch (e) {
      throw Exception('Failed to add task: ${e.toString()}');
    }
  }

  // Read Tasks (Stream) - Filtered by current user ID
  // Sorted in memory to avoid needing to build a Firebase composite index.
  Stream<List<TaskModel>> getTasks() {
    return _taskCollection
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final tasks = snapshot.docs
          .map((doc) => TaskModel.fromDocument(doc))
          .toList();
      
      // Sort tasks in-memory: newest first
      tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return tasks;
    });
  }

  // Update Task
  Future<void> updateTask(
    String taskId, 
    String title, 
    String description, {
    required bool isCompleted,
    required String priority,
    required String category,
  }) async {
    try {
      await _taskCollection.doc(taskId).update({
        'title': title.trim(),
        'description': description.trim(),
        'isCompleted': isCompleted,
        'priority': priority,
        'category': category,
      });
    } catch (e) {
      throw Exception('Failed to update task: ${e.toString()}');
    }
  }

  // Toggle Task Status
  Future<void> toggleTaskStatus(String taskId, bool isCompleted) async {
    try {
      await _taskCollection.doc(taskId).update({
        'isCompleted': isCompleted,
      });
    } catch (e) {
      throw Exception('Failed to update task status: ${e.toString()}');
    }
  }

  // Delete Task
  Future<void> deleteTask(String taskId) async {
    try {
      await _taskCollection.doc(taskId).delete();
    } catch (e) {
      throw Exception('Failed to delete task: ${e.toString()}');
    }
  }
}
