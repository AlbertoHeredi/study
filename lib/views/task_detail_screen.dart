import 'package:flutter/material.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';
import '../presenters/task_detail_presenter.dart';
import '../presenters/task_detail_view_contract.dart';
import 'error_detail_screen.dart';
import 'home_screen.dart';

class TaskDetailScreen extends StatefulWidget {
  final Task task;
  final int index;

  const TaskDetailScreen({Key? key, required this.task, required this.index})
      : super(key: key);

  @override
  _TaskDetailScreenState createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen>
    implements TaskDetailViewContract {
  late TaskDetailPresenter presenter;
  bool isCompleted = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    presenter = TaskDetailPresenter(this, TaskRepository());
    presenter.loadTask(widget.task);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(
        "Detalle Tarea",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.red, // 👈 aquí defines el color rojo
        ),
        textAlign: TextAlign.center,
      )
      )),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(widget.task.title,
                style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("Fecha: ${widget.task.date.toLocal().toString().split(' ')[0]}"),
            SizedBox(height: 16),
            CheckboxListTile(
              title: Text("Pendiente"),
              value: !isCompleted,
              onChanged: (val) {
                setState(() => isCompleted = false);
              },
            ),
            CheckboxListTile(
              title: Text("Completada"),
              value: isCompleted,
              onChanged: (val) {
                setState(() => isCompleted = true);
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                presenter.updateTask(widget.index, widget.task, isCompleted);
              },
              child: Text("Guardar"),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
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
          ],
        ),
      ),
    );
  }

  // Métodos del contrato
  @override
  void showLoading() => setState(() => isLoading = true);

  @override
  void showTask(Task task) {
    setState(() {
      isLoading = false;
      isCompleted = task.isCompleted;
    });
  }

  @override
  void showSuccess(String message) {
    setState(() => isLoading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  @override
  void showError(String message) {
    setState(() => isLoading = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ErrorDetailScreen(
          message: message,
          onRetry: () {
            presenter.loadTask(widget.task);
          },
        ),
      ),
    );
  }
}
