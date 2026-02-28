import 'package:flutter/material.dart';
import '../presenters/task_presenter.dart';
import '../repositories/task_repository.dart';
import '../presenters/task_view_contract.dart';
import 'success_screen.dart';
import 'error_screen.dart';
import 'home_screen.dart';
import 'menu_banner.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:image_picker/image_picker.dart';


class RegisterTaskScreen extends StatefulWidget {
  @override
  _RegisterTaskScreenState createState() => _RegisterTaskScreenState();
}

class _RegisterTaskScreenState extends State<RegisterTaskScreen>
    implements TaskViewContract {
  late TaskPresenter presenter;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    presenter = TaskPresenter(this, TaskRepository());
  }
 //scan/////
  Future<void> scanDocument() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      final inputImage = InputImage.fromFilePath(pickedFile.path);
      final textDetector = GoogleMlKit.vision.textRecognizer();
      final RecognizedText recognizedText =
      await textDetector.processImage(inputImage);

      String fullText = recognizedText.text;

      final lines = fullText.split('\n');
      String titulo = lines.isNotEmpty ? lines.first : "";
      RegExp fechaRegex = RegExp(r'\d{2}/\d{2}/\d{4}');
      String? fecha = fechaRegex.stringMatch(fullText);

      setState(() {
        _titleController.text = titulo;
        _dateController.text = fecha ?? "";
      });
    }
  }
  ///////////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red, // 👈 fondo rojo
        iconTheme: IconThemeData(color: Colors.white), // 👈 íconos (menu, back) en blanco
        title: Center(
          child: Text(
            "Registrar Tarea",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white, // 👈 texto blanco
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),

      drawer: MenuBanner(), // ✅ solo aquí
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: "Título"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _dateController,
              readOnly: true,
              decoration: InputDecoration(labelText: "Fecha"),
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: now,
                  firstDate: now,
                  lastDate: DateTime(now.year + 1),
                );
                if (picked != null) {
                  setState(() {
                    _selectedDate = picked;
                    _dateController.text =
                    "${picked.day}/${picked.month}/${picked.year}";
                  });
                }
              },
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (_selectedDate != null &&
                        _titleController.text.isNotEmpty) {
                      presenter.registerTask(
                        _titleController.text,
                        _selectedDate!,
                      );
                    } else {
                      showError("Debes ingresar título y seleccionar fecha");
                    }
                  },
                  child: Text("Guardar"),
                ),
                SizedBox(width: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    scanDocument();
                  },
                  child: Text("Escanear"),
                ),
              ],
            ),
            SizedBox(height: 30),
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
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Guardando tarea...")),
    );
  }

  @override
  void showSuccess(String message) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SuccessScreen()),
    );
  }

  @override
  void showError(String message) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ErrorScreen()),
    );
  }
}
