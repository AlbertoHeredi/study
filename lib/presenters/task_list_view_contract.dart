import '../models/task.dart';

abstract class TaskListViewContract {
  void showLoading();
  void showTasks(List<Task> tasks);
  void showError(String message);
}
