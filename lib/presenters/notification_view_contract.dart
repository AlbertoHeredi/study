import '../models/notification_config.dart';

abstract class NotificationViewContract {
  void showLoading();
  void showSuccess(String message);
  void showError(String message);
  void showConfig(NotificationConfig? config);
}
