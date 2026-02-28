import 'package:flutter/material.dart';
import 'package:study/views/task_list_screen.dart';
import 'calendar_screen.dart';
import 'menu_banner.dart';
import 'notification_screen.dart';
import 'register_task_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> options = [
    {
      "icon": Icons.list,
      "label": "Listar",
      "screen": TaskListScreen(),
    },
    {
      "icon": Icons.add,
      "label": "Registrar",
      "screen": RegisterTaskScreen(),
    },
    {
      "icon": Icons.calendar_today,
      "label": "Calendario",
      "screen": CalendarScreen(), // tu pantalla de calendario
    },
    {
      "icon": Icons.notifications,
      "label": "Notificación",
      "screen": NotificationScreen(), // tu pantalla de notificaciones
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.red,
          iconTheme: IconThemeData(color: Colors.white),
          title: Center(child: Text(
        "Study Flow",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ))),
      drawer: MenuBanner(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0), // 👈 margen alrededor
          child: GridView.count(
            shrinkWrap: true, // ocupa solo el espacio necesario
            crossAxisCount: 2,
            mainAxisSpacing: 24, // espacio vertical entre botones
            crossAxisSpacing: 24, // espacio horizontal entre botones
            children: options.map((opt) {
              return GestureDetector(
                onTap: () {
                  if (opt["screen"] != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => opt["screen"]),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(opt["icon"], color: Colors.white, size: 40),
                      SizedBox(height: 8),
                      Text(
                        opt["label"],
                        style: TextStyle(color: Colors.white, fontSize: 14),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
