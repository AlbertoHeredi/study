import 'package:flutter/material.dart';
import '../presenters/notification_presenter.dart';
import '../presenters/notification_view_contract.dart';
import '../repositories/notification_repository.dart';
import '../models/notification_config.dart';
import 'error_screen.dart';
import 'home_screen.dart';
import 'menu_banner.dart';

class NotificationScreen extends StatefulWidget {
  @override
  _NotificationScreenState createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen>
    implements NotificationViewContract {
  late NotificationPresenter presenter;
  bool isActive = true;
  bool isLoading = false;
  String? successMessage;

  @override
  void initState() {
    super.initState();
    presenter = NotificationPresenter(this, NotificationRepository());
    presenter.loadConfig();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Configuración Notificaciones",
            style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      drawer: MenuBanner(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // centra verticalmente
            crossAxisAlignment: CrossAxisAlignment.center, // centra horizontalmente
            children: [
              if (successMessage != null)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(8),
                  color: Colors.green,
                  child: Text(
                    successMessage!,
                    style: TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),

              // 👇 Opciones alineadas
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Transform.translate(
                    offset: Offset(-16, 0), // 👈 mueve 10px a la izquierda
                    child: Checkbox(
                      value: isActive,
                      onChanged: (val) {
                        setState(() => isActive = true);
                      },
                    ),
                  ),
                  Transform.translate( offset: Offset(-8, 0), // 👈 mueve 8px a la izquierda
                     child: Text("Activar", style: TextStyle(fontSize: 16)), ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                    value: !isActive,
                    onChanged: (val) {
                      setState(() => isActive = false);
                    },
                  ),
                  SizedBox(width: 8),
                  Baseline(
                    baseline: 24,
                    baselineType: TextBaseline.alphabetic,
                    child: Text(
                      "Desactivar",
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  presenter.saveConfig(isActive);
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
      ),



    );
  }

  // Métodos del contrato
  @override
  void showLoading() {
    setState(() {
      isLoading = true;
      successMessage = null;
    });
  }

  @override
  void showSuccess(String message) {
    setState(() {
      isLoading = false;
      successMessage = message;
    });
  }

  @override
  void showError(String message) {
    setState(() => isLoading = false);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ErrorScreen()),
    );
  }

  @override
  void showConfig(NotificationConfig? config) {
    setState(() {
      isActive = config?.isActive ?? true;
    });
  }
}
