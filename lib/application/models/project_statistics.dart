class ProjectStatistics {
  final int totalTasks;
  final int todoTasks;
  final int inProgressTasks;
  final int completedTasks;

  const ProjectStatistics({
    required this.totalTasks,
    required this.todoTasks,
    required this.inProgressTasks,
    required this.completedTasks,
  });

  double get completionPercentage {
    if (totalTasks == 0) {
      return 0.0;
    }
    return (completedTasks / totalTasks) * 100;
  }
}
