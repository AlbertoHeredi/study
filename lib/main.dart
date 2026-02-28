import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/notification_config.dart';
import 'models/task.dart';
import 'models/user.dart';
import 'views/login_screen.dart'; // importa tu LoginScreen
import 'services/notification_service.dart'; // importa tu servicio de notificaciones

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(TaskAdapter());
  Hive.registerAdapter(NotificationConfigAdapter());
  Hive.registerAdapter(UserAdapter());

  await Hive.openBox<Task>('tasks');
  await Hive.openBox<NotificationConfig>('notifications');
  var userBox = await Hive.openBox<User>('users');

  if (userBox.isEmpty) {
    userBox.add(User(username: "alberto", password: "123"));
  }

  await NotificationService.init(); // 👈 inicializa notificaciones

  runApp(MyApp());
}



class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Academic Task Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginScreen(), // pantalla de inicio: LoginScreen
    );
  }
}

