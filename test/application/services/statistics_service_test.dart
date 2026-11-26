import 'package:test/test.dart';

import 'package:flowboard/application/services/statistics_service.dart';
import 'package:flowboard/domain/entities/project.dart';
import 'package:flowboard/domain/entities/task.dart';

void main() {
  group('StatisticsService', () {
    test('calculates statistics for an empty project', () {
      final service = StatisticsService();

      final project = Project(
        id: 1,
        name: 'Flowboard',
        description: 'Dart project manager',
      );

      final result = service.calculate(project);

      expect(result.totalTasks, equals(0));
      expect(result.todoTasks, equals(0));
      expect(result.inProgressTasks, equals(0));
      expect(result.completedTasks, equals(0));
      expect(result.completionPercentage, equals(0.0));
    });

    test('calculates statistics for a project with mixed task statuses', () {
      final service = StatisticsService();

      final project = Project(
        id: 1,
        name: 'Flowboard',
        description: 'Dart project manager,',
        tasks: [
          Task(
            id: 1,
            title: 'Create project',
            description: '',
            status: TaskStatus.done,
          ),
          Task(
            id: 2,
            title: 'Create repository',
            description: '',
            status: TaskStatus.done,
          ),
          Task(
            id: 3,
            title: 'Write tests',
            description: '',
            status: TaskStatus.inProgress,
          ),
          Task(
            id: 4,
            title: 'Create CLI',
            description: '',
            status: TaskStatus.todo,
          ),
        ],
      );

      final result = service.calculate(project);

      expect(result.totalTasks, equals(4));
      expect(result.todoTasks, equals(1));
      expect(result.inProgressTasks, equals(1));
      expect(result.completedTasks, equals(2));
      expect(result.completionPercentage, equals(50.0));
    });

    test('calculates statistics for a fully completed project', () {
      final service = StatisticsService();

      final project = Project(
        id: 1,
        name: 'Flowboard',
        description: '',
        tasks: [
          Task(
            id: 1,
            title: 'First task',
            description: '',
            status: TaskStatus.done,
          ),
          Task(
            id: 2,
            title: 'Second task',
            description: '',
            status: TaskStatus.done,
          ),
        ],
      );

      final result = service.calculate(project);

      expect(result.totalTasks, equals(2));
      expect(result.todoTasks, equals(0));
      expect(result.inProgressTasks, equals(0));
      expect(result.completedTasks, equals(2));
      expect(result.completionPercentage, equals(100.0));
    });

    test('calculates statistics for a project without completed tasks', () {
      final service = StatisticsService();

      final project = Project(
        id: 1,
        name: 'Flowboard',
        description: '',
        tasks: [
          Task(
            id: 1,
            title: 'First task',
            description: '',
            status: TaskStatus.todo,
          ),
          Task(
            id: 2,
            title: 'Second task',
            description: '',
            status: TaskStatus.inProgress,
          ),
        ],
      );

      final result = service.calculate(project);

      expect(result.totalTasks, equals(2));
      expect(result.todoTasks, equals(1));
      expect(result.inProgressTasks, equals(1));
      expect(result.completedTasks, equals(0));
      expect(result.completionPercentage, equals(0.0));
    });

    test('calculates fractional completion percentage', () {
      final service = StatisticsService();

      final project = Project(
        id: 1,
        name: 'Flowboard',
        description: '',
        tasks: [
          Task(
            id: 1,
            title: 'First task',
            description: '',
            status: TaskStatus.done,
          ),
          Task(
            id: 2,
            title: 'Second task',
            description: '',
            status: TaskStatus.todo,
          ),
          Task(
            id: 3,
            title: 'Third task',
            description: '',
            status: TaskStatus.todo,
          ),
        ],
      );

      final result = service.calculate(project);

      expect(result.completionPercentage, closeTo(33.3333, 0.0001));
    });
  });
}
