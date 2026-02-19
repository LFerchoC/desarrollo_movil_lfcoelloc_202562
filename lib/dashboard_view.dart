import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  final VoidCallback onToggleTheme;

  const DashboardView({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    // Detectar si es modo oscuro para mostrar el texto correcto
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: Icon(
              isDark ? Icons.wb_sunny : Icons.nightlight_round,
              color: Colors.white,
            ),
            tooltip: isDark ? 'Cambiar a Día' : 'Cambiar a Noche',
          ),
        ],
      ),
    );
  }
}
