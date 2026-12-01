import 'package:test/test.dart';

import 'package:flowboard/application/models/task_filter.dart';
import 'package:flowboard/application/services/task_filter_service.dart';
import 'package:flowboard/domain/entities/task.dart';

void main() {
  group('TaskFilterService', () {
    late TaskFilterService service;
    late List<Task> tasks;

    setUp(() {
      service = TaskFilterService();

      tasks = [
        Task(
          id: 1,
          title: 'Write tests',
          description: 'Unit testing',
          status: TaskStatus.todo,
          priority: TaskPriority.high,
        ),
        Task(
          id: 2,
          title: 'Create API',
          description: 'Write integration tests',
          status: TaskStatus.inProgress,
          priority: TaskPriority.high,
        ),
        Task(
          id: 3,
          title: 'Create CLI',
          description: 'Terminal interface',
          status: TaskStatus.done,
          priority: TaskPriority.medium,
        ),
        Task(
          id: 4,
          title: 'Update README',
          description: 'Project documentation',
          status: TaskStatus.todo,
          priority: TaskPriority.low,
        ),
      ];
    });

    test('returns all tasks when filter is empty', () {
      final result = service.filter(tasks, const TaskFilter());

      expect(result, equals(tasks));
    });

    test('filters tasks by status', () {
      final result = service.filter(
        tasks,
        const TaskFilter(status: TaskStatus.todo),
      );

      expect(result.map((task) => task.id), equals([1, 4]));
    });

    test('filters tasks by priority', () {
      final result = service.filter(
        tasks,
        const TaskFilter(priority: TaskPriority.high),
      );

      expect(result.map((task) => task.id), equals([1, 2]));
    });

    test('filters  tasks by title', () {
      final result = service.filter(tasks, const TaskFilter(query: 'CLI'));

      expect(result.map((task) => task.id), equals([3]));
    });

    test('filters tasks by description', () {
      final result = service.filter(
        tasks,
        const TaskFilter(query: 'integration'),
      );

      expect(result.map((task) => task.id), equals([2]));
    });

    test('filters tasks case-insensitively', () {
      final result = service.filter(tasks, const TaskFilter(query: 'TESTS'));

      expect(result.map((task) => task.id), equals([1, 2]));
    });

    test('ignores leading and trailing whitespace in query', () {
      final result = service.filter(
        tasks,
        const TaskFilter(query: '  tests   '),
      );

      expect(result.map((task) => task.id), equals([1, 2]));
    });

    test('filters tasks by multiple criteria', () {
      final result = service.filter(
        tasks,
        const TaskFilter(
          status: TaskStatus.todo,
          priority: TaskPriority.high,
          query: 'tests',
        ),
      );

      expect(result.map((task) => task.id), equals([1]));
    });

    test('returns empty list when no tasks match', () {
      final result = service.filter(
        tasks,
        const TaskFilter(query: 'nonexistent'),
      );

      expect(result, isEmpty);
    });

    test('returns empty list when source list is empty', () {
      final result = service.filter(
        [],
        const TaskFilter(status: TaskStatus.todo),
      );

      expect(result, isEmpty);
    });

    test('does not expose the original task list', () {
      final result = service.filter(tasks, const TaskFilter());

      expect(identical(result, tasks), isFalse);

      result.clear();

      expect(result, isEmpty);
      expect(tasks.length, equals(4));
    });

    test('preserves the original task order', () {
      final reversedTasks = tasks.reversed.toList();

      final result = service.filter(
        reversedTasks,
        const TaskFilter(status: TaskStatus.todo),
      );

      expect(result.map((task) => task.id), equals([4, 1]));
    });
  });
}
