class Task {
  final String title;
  final String description;

  Task ({required this.title, required this.description});
  
}

enum TaskStatus {toDo, inProgress, done}