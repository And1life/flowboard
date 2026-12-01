import 'package:test/test.dart';

import 'package:flowboard/application/models/task_filter.dart';
import 'package:flowboard/domain/entities/task.dart';

void main() {
  group('TaskFilter', () {
    test('is empty when no criteria are provided', () {
      const filter = TaskFilter();

      expect(filter.isEmpty, isTrue);
    });

    test('is empty when query contains only whitespace', () {
      const filter = TaskFilter(query: '     ');

      expect(filter.isEmpty, isTrue);
    });

    test('is not empty when status is provided', () {
      const filter = TaskFilter(status: TaskStatus.done);

      expect(filter.isEmpty, isFalse);
    });

    test('is not empty when priority is provided', () {
      const filter = TaskFilter(priority: TaskPriority.high);

      expect(filter.isEmpty, isFalse);
    });

    test('is not empty when query is provided', () {
      const filter = TaskFilter(query: 'test');

      expect(filter.isEmpty, isFalse);
    });
  });
}
