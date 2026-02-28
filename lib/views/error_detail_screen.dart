import 'package:flutter/material.dart';
import 'home_screen.dart';

class ErrorDetailScreen extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorDetailScreen({Key? key, required this.message, required this.onRetry})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.settings, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(message,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: onRetry,
            child: Text("Reintentar"),
          ),
          SizedBox(height: 16),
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
    );
  }
}
