import 'package:hive/hive.dart';
import '../models/notification_config.dart';

class NotificationRepository {
  final Box<NotificationConfig> _box;

  NotificationRepository() : _box = Hive.box<NotificationConfig>('notifications');

  Future<void> saveConfig(NotificationConfig config) async {
    await _box.clear(); // solo guardamos una configuración
    await _box.add(config);
  }

  NotificationConfig? getConfig() {
    return _box.isNotEmpty ? _box.getAt(0) : null;
  }
}
