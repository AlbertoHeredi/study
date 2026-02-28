import '../repositories/notification_repository.dart';
import '../models/notification_config.dart';
import 'notification_view_contract.dart';

class NotificationPresenter {
  final NotificationViewContract view;
  final NotificationRepository repository;

  NotificationPresenter(this.view, this.repository);

  void loadConfig() {
    final config = repository.getConfig();
    view.showConfig(config);
  }

  Future<void> saveConfig(bool isActive) async {
    view.showLoading();
    try {
      final config = NotificationConfig(isActive: isActive);
      await repository.saveConfig(config);
      view.showSuccess("Registro exitoso!!");
    } catch (e) {
      view.showError("Error en Servidor");
    }
  }
}
