import 'package:flutter/material.dart';
import 'package:study/views/task_detail_screen.dart';
import 'package:table_calendar/table_calendar.dart';
import '../presenters/calendar_presenter.dart';
import '../presenters/calendar_view_contract.dart';
import '../repositories/task_repository.dart';
import '../models/task.dart';
import 'error_calendar_screen.dart';
import 'menu_banner.dart';

class CalendarScreen extends StatefulWidget {
  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen>
    implements CalendarViewContract {
  late CalendarPresenter presenter;
  bool isLoading = false;
  List<Task> tasks = [];
  Map<DateTime, List<Task>> events = {};

  @override
  void initState() {
    super.initState();
    presenter = CalendarPresenter(this, TaskRepository());
    presenter.loadCalendar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.red,
          iconTheme: IconThemeData(color: Colors.white),
          title: Center(child: Text(
        "Calendario Tareas",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ))),
      drawer: MenuBanner(),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : tasks.isEmpty
          ? ErrorCalendarScreen(
        message: "Error al cargar Calendario",
        onRetry: () => presenter.loadCalendar(),
      )
          : _buildCalendar(),
    );
  }

  Widget _buildCalendar() {
    // Construir mapa de eventos por fecha
    events.clear();
    for (var task in tasks) {
      final date = DateTime(task.date.year, task.date.month, task.date.day);
      events.putIfAbsent(date, () => []).add(task);
    }

    return Center( // 👈 centra todo el contenido
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center, // 👈 centra verticalmente
        children: [
          SizedBox(
            height: 400,
            child: TableCalendar(
              firstDay: DateTime.utc(2025, 1, 1),
              lastDay: DateTime.utc(2030, 12, 31),
              focusedDay: DateTime.now(),
              eventLoader: (day) {
                return events[DateTime(day.year, day.month, day.day)] ?? [];
              },
              onDaySelected: (selectedDay, focusedDay) {
                final tasksForDay = events[DateTime(
                  selectedDay.year,
                  selectedDay.month,
                  selectedDay.day,
                )] ?? [];

                if (tasksForDay.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("No existe tarea asignada para este día")),
                  );
                } else {
                  final task = tasksForDay.first as Task;
                  final index = tasks.indexOf(task);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TaskDetailScreen(task: task, index: index),
                    ),
                  );
                }
              },
              calendarBuilders: CalendarBuilders(
                markerBuilder: (context, date, tasksForDay) {
                  if (tasksForDay.isEmpty) return SizedBox();
                  final taskList = tasksForDay.cast<Task>();
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: taskList.map((task) {
                      return Container(
                        margin: EdgeInsets.symmetric(horizontal: 1.5),
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: task.isCompleted ? Colors.green : Colors.red,
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ),
          ),

          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _legendDot(Colors.red, "Pendiente"),
              SizedBox(width: 16),
              _legendDot(Colors.green, "Completada"),
            ],
          ),
          SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
            child: IconButton(
              icon: Icon(Icons.home, color: Colors.white, size: 32),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: 6),
        Text(label),
      ],
    );
  }

  @override
  void showLoading() {
    setState(() => isLoading = true);
  }

  @override
  void showCalendar(List<Task> tasks) {
    setState(() {
      isLoading = false;
      this.tasks = tasks;
    });
  }

  @override
  void showError(String message) {
    setState(() {
      isLoading = false;
      tasks = [];
    });
  }
}
