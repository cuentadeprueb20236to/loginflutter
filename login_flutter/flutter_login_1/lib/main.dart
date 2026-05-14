import 'package:flutter/material.dart';
import 'db/database_initializer.dart';
import 'screens/login.dart';

void main() {
  initializeDatabase();

  runApp(MaterialApp(
    home: Login(),
    debugShowCheckedModeBanner: false,
  ));
}
