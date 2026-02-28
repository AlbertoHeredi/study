import '../models/task.dart';
abstract class CalendarViewContract {
  void showLoading();
  void showCalendar(List<Task> tasks);
  void showError(String message);
}
