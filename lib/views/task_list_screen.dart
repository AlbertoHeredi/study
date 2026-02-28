import 'package:flutter/material.dart';
import '../models/task.dart';
import '../presenters/task_list_presenter.dart';
import '../presenters/task_list_view_contract.dart';
import '../repositories/task_repository.dart';
import 'menu_banner.dart';
import 'home_screen.dart';

class TaskListScreen extends StatefulWidget {
  @override
  _TaskListScreenState createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen>
    implements TaskListViewContract {
  late TaskListPresenter presenter;
  List<Task> tasks = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    presenter = TaskListPresenter(this, TaskRepository());
    presenter.loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.red,
          iconTheme: IconThemeData(color: Colors.white),
          title: Center(child: Text(
            "Lista de Tareas",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white, // 👈 aquí defines el color rojo
            ),
            textAlign: TextAlign.center,
          ))),
      drawer: MenuBanner(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Barra de búsqueda
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: "Título"),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    // Aquí implementar búsqueda
                  },
                  child: Text("Buscar"),
                ),
              ],
            ),
            SizedBox(height: 20),
            isLoading
                ? Center(child: CircularProgressIndicator())
                : Expanded(
              child: Column(
                children: [
                  // Encabezado
                  Container(
                    color: Colors.red.shade100,
                    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    child: Row(
                      children: const [
                        Expanded(flex: 3, child: Text("Título", style: TextStyle(fontWeight: FontWeight.bold))),
                        Expanded(flex: 2, child: Text("Fecha", style: TextStyle(fontWeight: FontWeight.bold))),
                        Expanded(flex: 2, child: Text("Estado", style: TextStyle(fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                  Divider(height: 1),
                  // Filas
                  Expanded(
                    child: ListView.separated(
                      itemCount: tasks.length,
                      separatorBuilder: (_, __) => Divider(height: 1),
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                          child: Row(
                            children: [
                              Expanded(flex: 3, child: Text(task.title)),
                              Expanded(flex: 2, child: Text("${task.date.day}/${task.date.month}/${task.date.year}")),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  task.isCompleted ? "Completado" : "Pendiente",
                                  style: TextStyle(
                                    color: task.isCompleted ? Colors.green : Colors.orange,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            // Botón Home centrado abajo
            Align(
              alignment: Alignment.center,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(Icons.home, color: Colors.white, size: 32),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => HomeScreen()),
                          (route) => false,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void showLoading() {
    setState(() {
      isLoading = true;
    });
  }

  @override
  void showTasks(List<Task> tasks) {
    setState(() {
      isLoading = false;
      this.tasks = tasks;
    });
  }

  @override
  void showError(String message) {
    setState(() {
      isLoading = false;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}
