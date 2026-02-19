import 'package:desarrollo_movil_lfcoelloc_202562/dashboard_view.dart';
import 'package:desarrollo_movil_lfcoelloc_202562/registro_view.dart';
import 'package:desarrollo_movil_lfcoelloc_202562/services/theme_service.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeMode,
      builder: (context, themeModeValue, child) {
        return MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.purple,
              brightness: themeModeValue == 'dark'
                  ? Brightness.dark
                  : Brightness.light,
            ),
          ),
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({
    super.key,
    required this.title,
    required this.onToggleTheme,
  });

  final String title;
  final VoidCallback onToggleTheme;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Login'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // E-mail
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextFormField(
                obscureText: false,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  label: Text('E-mail'),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final bool emailValid = RegExp(
                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                  ).hasMatch(value ?? "");

                  if (value == null || value.isEmpty) {
                    return 'Por favor, introduce un correo';
                  } else if (!emailValid) {
                    return 'Introduce un correo válido';
                  }
                  return null;
                },
              ),
            ),
            // Password
            Padding(
              padding: const EdgeInsets.all(8),
              child: TextFormField(
                obscureText: true,
                decoration: const InputDecoration(
                  label: Text('Password'),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese la contraseña';
                  }

                  if (value.contains(' ')) {
                    return 'La contraseña no debe contener espacios';
                  }

                  if (!RegExp(r'^(?=.*[A-Z])').hasMatch(value)) {
                    return 'Debe contener al menos una mayúscula';
                  }

                  if (!RegExp(r'.*\d.*').hasMatch(value)) {
                    return 'Debe contener al menos un número';
                  }

                  if (!RegExp(r'^(?=.*[@$!%*?&._-])').hasMatch(value)) {
                    return 'Debe contener al menos un carácter especial';
                  }

                  if (value.length < 8) {
                    return 'Mínimo 8 caracteres';
                  }

                  return null;
                },
              ),
            ),
            // Botón Dashboard
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => DashboardView()),
                );
              },
              child: const Text('Acceder'),
            ),

            // Botón Registro
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegistroView()),
                );
              },
              child: const Text('Registro'),
            ),
          ],
        ),
      ),
    );
  }
}
