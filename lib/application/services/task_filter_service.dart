import 'package:flowboard/application/models/task_filter.dart';
import 'package:flowboard/domain/entities/task.dart';

class TaskFilterService {
  List<Task> filter(List<Task> tasks, TaskFilter filter) {
    if (filter.isEmpty) {
      return tasks.toList();
    }

    final query = filter.query?.trim().toLowerCase();

    return tasks.where((task) {
      if (filter.status != null && task.status != filter.status) {
        return false;
      }

      if (filter.priority != null && task.priority != filter.priority) {
        return false;
      }

      if (query != null && query.isNotEmpty) {
        final matchesTitle = task.title.toLowerCase().contains(query);
        final matchesDescription = task.description.toLowerCase().contains(
          query,
        );

        if (!matchesTitle && !matchesDescription) {
          return false;
        }
      }

      return true;
    }).toList();
  }
}
