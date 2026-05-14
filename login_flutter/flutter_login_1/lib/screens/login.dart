import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import 'inicio.dart';

class Login extends StatelessWidget {
  final usuarioCtrl = TextEditingController();
  final claveCtrl = TextEditingController();

  Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('INICIO DE SESIÓN')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usuarioCtrl,
              decoration: const InputDecoration(labelText: 'Usuario'),
            ),
            TextField(
              controller: claveCtrl,
              decoration: const InputDecoration(labelText: 'Contraseña'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text('Ingresar'),
              onPressed: () async {
                bool ok = await DatabaseHelper.instance.loginUsuario(
                  usuarioCtrl.text,
                  claveCtrl.text,
                );

                if (!context.mounted) return;

                if (ok) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const Inicio()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Usuario o contraseña incorrectos'),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
