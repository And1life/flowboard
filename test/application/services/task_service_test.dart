import 'package:flowboard/domain/exceptions/flowboard_exception.dart';
import 'package:flowboard/infrastructure/repositories/repository.dart';
import 'package:test/test.dart';
import 'package:flowboard/application/services/task_service.dart';
import 'package:flowboard/domain/entities/task.dart';
import 'package:flowboard/infrastructure/repositories/task_repository.dart';
import 'package:flowboard/application/models/task_filter.dart';

class FakeTaskRepository implements Repository<Task> {
  final List<Task> tasks = [];

  @override
  void create(Task item) {
    tasks.add(item);
  }

  @override
  Task? findById(int id) {
    for (final task in tasks) {
      if (task.id == id) {
        return task;
      }
    }

    return null;
  }

  @override
  List<Task> findAll() {
    return tasks.toList();
  }

  @override
  void delete(int id) {
    tasks.removeWhere((task) => task.id == id);
  }
}

void main() {
  group('TaskService', () {
    test('creates a task', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final task = Task(
        id: 1,
        title: 'Learn Dart',
        description: 'Study testing',
      );

      service.createTask(task);

      final result = service.getTask(1);

      expect(result, equals(task));
    });
    test('rejects task with empty title', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final task = Task(id: 2, title: '', description: 'Empty title');

      expect(
        () => service.createTask(task),
        throwsA(isA<FlowboardException>()),
      );
    });

    test('returns null when task does not exist', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final result = service.getTask(5);

      expect(result, isNull);
    });

    test('deletes a task', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final task = Task(
        id: 3,
        title: 'Test title',
        description: 'test description',
      );

      service.createTask(task);

      expect(service.getTask(3), equals(task));

      service.deleteTask(3);

      expect(service.getTask(3), isNull);
    });

    test('returns all tasks', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final task1 = Task(
        id: 4,
        title: 'Test title 4',
        description: 'Test description 4',
      );

      final task2 = Task(
        id: 5,
        title: 'Test title 5',
        description: 'Test description 5',
      );

      final task3 = Task(
        id: 6,
        title: 'Test title 6',
        description: 'Test description 6',
      );

      service.createTask(task1);
      service.createTask(task2);
      service.createTask(task3);

      final List<Task> expectedTasks = [task1, task2, task3];

      expect(expectedTasks, equals(service.getTasks()));
    });

    test('rejects task with whitespace-only title', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final task = Task(id: 6, title: '      ', description: 'Empty title');

      expect(
        () => service.createTask(task),
        throwsA(isA<FlowboardException>()),
      );
    });

    test('does not expose internal task list', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      final task = Task(
        id: 7,
        title: 'Test task',
        description: 'Test description',
      );

      service.createTask(task);

      final tasks = service.getTasks();

      tasks.clear();

      expect(service.getTask(7), equals(task));
    });

    test('works with repository abstraction', () {
      final repository = FakeTaskRepository();
      final service = TaskService(repository);

      final task = Task(
        id: 8,
        title: 'Test abstraction',
        description: 'Test description',
      );

      service.createTask(task);

      expect(service.getTask(8), equals(task));
    });

    test('returns tasks filtered by status', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      service.createTask(
        Task(
          id: 1,
          title: 'Learn Dart',
          description: '',
          status: TaskStatus.todo,
        ),
      );

      service.createTask(
        Task(
          id: 2,
          title: 'Learn Flutter',
          description: '',
          status: TaskStatus.done,
        ),
      );

      final result = service.getTasks(
        filter: const TaskFilter(status: TaskStatus.done),
      );

      expect(result.map((task) => task.id), equals([2]));
    });

    test('returns tasks filtered by multiple criteria', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      service.createTask(
        Task(
          id: 1,
          title: 'Learn Dart',
          description: '',
          priority: TaskPriority.high,
        ),
      );

      service.createTask(
        Task(
          id: 2,
          title: 'Learn Flutter',
          description: '',
          priority: TaskPriority.high,
        ),
      );

      service.createTask(
        Task(
          id: 3,
          title: 'Learn Dart basics',
          description: '',
          priority: TaskPriority.low,
        ),
      );

      final result = service.getTasks(
        filter: const TaskFilter(priority: TaskPriority.high, query: 'dart'),
      );

      expect(result.map((task) => task.id), equals([1]));
    });

    test('returns empty list when no tasks match filter', () {
      final repository = TaskRepository();
      final service = TaskService(repository);

      service.createTask(Task(id: 1, title: 'Learn Dart', description: ''));

      final result = service.getTasks(
        filter: const TaskFilter(query: 'Python'),
      );

      expect(result, isEmpty);
    });
  });
}
