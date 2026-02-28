import 'package:hive/hive.dart';
import '../models/task.dart';
import '../services/notification_service.dart'; // 👈 importa tu servicio

class TaskRepository {
  final Box<Task> _taskBox;

  TaskRepository() : _taskBox = Hive.box<Task>('tasks');

  /// Crear una nueva tarea
  Future<void> createTask(Task task) async {
    final index = await _taskBox.add(task);

    // 👇 agenda notificación para la fecha de presentación
    NotificationService.scheduleTaskNotification(
      index, // usa el índice como id único
      task.title,
      task.date, // 👈 tu campo de fecha
    );
  }

  /// Actualizar una tarea existente
  Future<void> updateTask(int index, Task task) async {
    await _taskBox.putAt(index, task);

    // 👇 reprograma notificación si cambió la fecha
    NotificationService.scheduleTaskNotification(
      index,
      task.title,
      task.date,
    );
  }

  /// Obtener todas las tareas
  List<Task> getAllTasks() {
    return _taskBox.values.toList();
  }

  /// Obtener una tarea por índice
  Task? getTask(int index) {
    return _taskBox.getAt(index);
  }

  /// Eliminar una tarea por índice
  Future<void> deleteTask(int index) async {
    await _taskBox.deleteAt(index);
    // 👇 opcional: cancelar notificación si lo deseas
    // NotificationService.cancelNotification(index);
  }

  /// Marcar tarea como completada
  Future<void> toggleCompleted(int index) async {
    final task = _taskBox.getAt(index);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      await task.save();
    }
  }

  /// Vaciar todas las tareas
  Future<void> clearAll() async {
    await _taskBox.clear();
  }
}
