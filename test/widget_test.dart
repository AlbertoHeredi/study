import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:study/main.dart';
import 'package:study/views/home_screen.dart';

void main() {
  testWidgets('Carga inicial de la pantalla Home', (WidgetTester tester) async {
    // Construye la app y dispara un frame
    await tester.pumpWidget( HomeScreen());

    // Verifica que el título de la app esté presente
    expect(find.text('Study Flow'), findsOneWidget);

    // Verifica que los botones principales estén presentes
    expect(find.text('Listar'), findsOneWidget);
    expect(find.text('Registrar'), findsOneWidget);
    expect(find.text('Calendario'), findsOneWidget);
    expect(find.text('Notificaciones'), findsOneWidget);
  });

  testWidgets('Navegación hacia Registrar Tarea', (WidgetTester tester) async {
    await tester.pumpWidget( MyApp());

    // Toca el botón "Registrar"
    await tester.tap(find.text('Registrar'));
    await tester.pumpAndSettle();

    // Verifica que la pantalla de registro se muestre
    expect(find.text('Registrar Tarea'), findsOneWidget);
    expect(find.text('Título'), findsOneWidget);
    expect(find.text('Seleccionar fecha'), findsOneWidget);
  });
}
