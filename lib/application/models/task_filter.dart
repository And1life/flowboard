import 'package:flowboard/domain/entities/task.dart';

class TaskFilter {
  final TaskStatus? status;
  final TaskPriority? priority;
  final String? query;

  const TaskFilter({this.status, this.priority, this.query});

  bool get isEmpty {
    return status == null &&
        priority == null &&
        (query?.trim().isEmpty ?? true);
  }
}
