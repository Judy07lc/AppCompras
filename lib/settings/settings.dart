import 'package:compras/settings/general_settings.dart';
import 'package:flutter/material.dart';
import '../productos.dart';
import '../listas/listas.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // ⭐ Número de pestañas
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Settings"),
          bottom: const TabBar(
            tabs: [
              Tab(text: "Productos"),
              Tab(text: "Listas"),
              Tab(text: "General"),
            ],
          ),
        ),

        body: const TabBarView(
          children: [
            Productos(), // pestaña 1
            Listas(), // pestaña 2
            GeneralSettings(), // pestaña 3
          ],
        ),
      ),
    );
  }
}
