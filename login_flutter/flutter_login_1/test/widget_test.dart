import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_login_1/screens/login.dart';

void main() {
  testWidgets('Muestra pantalla de login', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(home: Login(), debugShowCheckedModeBanner: false),
    );

    expect(find.text('INICIO DE SESION'), findsOneWidget);
    expect(find.text('Usuario'), findsOneWidget);
    expect(find.text('Contrasena'), findsOneWidget);
    expect(find.text('Ingresar'), findsOneWidget);
  });
}
