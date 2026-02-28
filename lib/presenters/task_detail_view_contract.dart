import '../models/task.dart';

abstract class TaskDetailViewContract {
  void showLoading();
  void showTask(Task task);
  void showSuccess(String message);
  void showError(String message);
}
