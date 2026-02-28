import '../models/task.dart';
import '../repositories/task_repository.dart';
import 'task_list_view_contract.dart';

class TaskListPresenter {
  final TaskListViewContract view;
  final TaskRepository repository;

  TaskListPresenter(this.view, this.repository);

  void loadTasks() {
    view.showLoading();
    try {
      final tasks = repository.getAllTasks();
      view.showTasks(tasks);
    } catch (e) {
      view.showError("Error al cargar las tareas");
    }
  }
}
