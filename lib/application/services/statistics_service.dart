import 'package:flowboard/application/models/project_statistics.dart';
import 'package:flowboard/domain/entities/project.dart';
import 'package:flowboard/domain/entities/task.dart';

class StatisticsService {
  ProjectStatistics calculate(Project project) {
    final tasks = project.tasks;

    int todoTasks = 0;
    int inProgressTasks = 0;
    int completedTasks = 0;

    for (final task in tasks) {
      switch (task.status) {
        case TaskStatus.todo:
          todoTasks++;

        case TaskStatus.inProgress:
          inProgressTasks++;

        case TaskStatus.done:
          completedTasks++;
      }
    }

    return ProjectStatistics(
      totalTasks: tasks.length,
      todoTasks: todoTasks,
      inProgressTasks: inProgressTasks,
      completedTasks: completedTasks,
    );
  }
}
