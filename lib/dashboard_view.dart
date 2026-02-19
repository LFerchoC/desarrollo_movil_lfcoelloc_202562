import 'package:desarrollo_movil_lfcoelloc_202562/services/theme_service.dart';
import 'package:flutter/material.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    //bool isDark = Theme.of(context).brightness == Brightness.dark;
 var themeStatus = themeMode.value == 'light';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(onPressed: () {
          if (themeStatus) {
            themeMode.value = 'dark';
          } else {
            themeMode.value = 'light';
          }
        }, icon: Icon(Icons.sunny))
        ],
      ),
      body: const Center(child: Text('Bienvenido al Dashboard')),
    );
  }
}
