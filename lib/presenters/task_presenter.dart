import '../models/task.dart';
import '../repositories/task_repository.dart';
import 'task_view_contract.dart';

class TaskPresenter {
  final TaskViewContract view;
  final TaskRepository repository;

  TaskPresenter(this.view, this.repository);

  Future<void> registerTask(String title, DateTime date) async {
    try {
      view.showLoading();
      final task = Task(title: title, date: date);
      await repository.createTask(task);
      view.showSuccess("Registro exitoso!!");
    } catch (e) {
      view.showError("Error al registrar la tarea");
    }
  }

  List<Task> getTasks() {
    return repository.getAllTasks();
  }

  Future<void> deleteTask(int index) async {
    await repository.deleteTask(index);
  }

  Future<void> toggleCompleted(int index) async {
    await repository.toggleCompleted(index);
  }
}
