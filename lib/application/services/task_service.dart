import 'package:flowboard/application/models/task_filter.dart';
import 'package:flowboard/application/services/task_filter_service.dart';
import 'package:flowboard/domain/entities/task.dart';
import 'package:flowboard/domain/exceptions/flowboard_exception.dart';
import 'package:flowboard/infrastructure/repositories/repository.dart';

class TaskService {
  final Repository<Task> _repository;
  final TaskFilterService _filterService;

  TaskService(this._repository, {TaskFilterService? filterService})
    : _filterService = filterService ?? TaskFilterService();

  void createTask(Task task) {
    if (task.title.trim().isEmpty) {
      throw FlowboardException('Task title cannot be empty');
    }

    _repository.create(task);
  }

  Task? getTask(int id) {
    return _repository.findById(id);
  }

  List<Task> getTasks({TaskFilter filter = const TaskFilter()}) {
    final tasks = _repository.findAll();

    return _filterService.filter(tasks, filter);
  }

  void deleteTask(int id) {
    _repository.delete(id);
  }
}
