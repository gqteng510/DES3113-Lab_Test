import 'package:flutter_test/flutter_test.dart';
import 'package:lab_test/models/task_model.dart';

void main() {
  group('TaskModel Tests', () {
    test('TaskModel creation works correctly', () {
      final now = DateTime.now();
      final task = TaskModel(
        id: '123',
        title: 'Test Task',
        description: 'Test Description',
        createdAt: now,
        userId: 'user456',
      );

      expect(task.id, '123');
      expect(task.title, 'Test Task');
      expect(task.description, 'Test Description');
      expect(task.createdAt, now);
      expect(task.userId, 'user456');
    });

    test('toMap converts TaskModel to correct Map', () {
      final now = DateTime.now();
      final task = TaskModel(
        id: '123',
        title: 'Test Task',
        description: 'Test Description',
        createdAt: now,
        userId: 'user456',
      );

      final map = task.toMap();

      expect(map['title'], 'Test Task');
      expect(map['description'], 'Test Description');
      expect(map['userId'], 'user456');
      expect(map['createdAt'], isNotNull);
    });
  });
}
