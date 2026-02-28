import 'package:hive/hive.dart';

part 'notification_config.g.dart';

@HiveType(typeId: 1)
class NotificationConfig extends HiveObject {
  @HiveField(0)
  bool isActive;

  NotificationConfig({required this.isActive});
}
