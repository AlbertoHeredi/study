import 'package:flutter/material.dart';

class ErrorScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Error")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.settings, size: 50, color: Colors.red),
            SizedBox(height: 10),
            Text("Error Servidor", style: TextStyle(fontSize: 18)),
            ElevatedButton(
              child: Text("Reintentar"),
              onPressed: () => Navigator.pop(context),
            ),
            IconButton(icon: Icon(Icons.home), onPressed: () => Navigator.popUntil(context, (route) => route.isFirst)),
          ],
        ),
      ),
    );
  }
}
