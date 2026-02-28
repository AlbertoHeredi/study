import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzdata;
import '../models/notification_config.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tzdata.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: androidSettings);

    await _notifications.initialize(settings);
  }

  static Future<void> scheduleTaskNotification(
      int id, String title, DateTime presentationDate) async {

    // Verificar si las notificaciones están activas en Hive
    final box = Hive.box<NotificationConfig>('notifications');
    final config = box.isNotEmpty ? box.getAt(0) : null;
    final isActive = config?.isActive ?? true;

    if (!isActive) return; // 🔕 notificaciones desactivadas, no programar

    // Ajusta la hora a las 08:00 a.m.
    final scheduledDate = DateTime(
      presentationDate.year,
      presentationDate.month,
      presentationDate.day,
      8, // hora fija
      0,
    );

    await _notifications.zonedSchedule(
      id,
      'Recordatorio de trabajo',
      'Hoy debes presentar: $title',
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'task_channel',
          'Tareas',
          channelDescription: 'Recordatorios de presentación de trabajos',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
    );
  }
}
