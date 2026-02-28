import '../repositories/task_repository.dart';
import '../models/task.dart';
import 'task_detail_view_contract.dart';

class TaskDetailPresenter {
  final TaskDetailViewContract view;
  final TaskRepository repository;

  TaskDetailPresenter(this.view, this.repository);

  void loadTask(Task task) {
    view.showTask(task);
  }

  Future<void> updateTask(int index, Task task, bool isCompleted) async {
    view.showLoading();
    try {
      task.isCompleted = isCompleted;
      await repository.updateTask(index, task);
      view.showSuccess("Registro exitoso!!");
    } catch (e) {
      view.showError("Error al cargar Detalle");
    }
  }
}
