import '../repositories/task_repository.dart';
import '../models/task.dart';
import 'calendar_view_contract.dart';

class CalendarPresenter {
  final CalendarViewContract view;
  final TaskRepository repository;

  CalendarPresenter(this.view, this.repository);

  /// Cargar todas las tareas para mostrarlas en el calendario
  void loadCalendar() {
    try {
      view.showLoading();

      // Aquí usamos el repositorio para traer las tareas
      final tasks = repository.getAllTasks();

      if (tasks.isNotEmpty) {
        view.showCalendar(tasks);
      } else {
        view.showError("No hay tareas registradas");
      }
    } catch (e) {
      view.showError("Error al cargar Calendario");
    }
  }
}
