class Task {
  final String title;
  final String description;
  final String createdAt;
  final String deadline;
  final TaskStatus status;

  Task ({
    required this.title,
    required this.description,
    required this.createdAt,
    required this.deadline,
    required this.status
  });
}

enum TaskStatus {toDo, inProgress, done}