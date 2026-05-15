import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'database/database.dart';
import 'productos.dart';
import 'listas/listas.dart';
import 'settings/settings.dart';
import 'settings/settings_provider.dart';

final db = AppDatabase();

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SettingsProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final colorMenu = settings.colorMenu;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorMenu,
        title: const Text("Página Principal"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: colorMenu),
              child: const Text(
                "Menú",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ...settings.menuOrder.map(
              (item) => _buildDrawerItem(context, item),
            ),
          ],
        ),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const Productos()),
          ),
          child: const Text("Ir a Productos"),
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, String item) {
    final icons = {
      "Listas": Icons.list,
      "Productos": Icons.shopping_bag,
      "Settings": Icons.settings,
      "About": Icons.info,
      "Versión": Icons.verified,
    };

    final pages = {
      "Listas": () => const Listas(),
      "Productos": () => const Productos(),
      "Settings": () => const Settings(),
    };

    return ListTile(
      leading: Icon(icons[item] ?? Icons.circle),
      title: Text(item),
      subtitle: item == "Versión" ? const Text("1.0.0") : null,
      onTap: () {
        Navigator.pop(context);
        if (pages.containsKey(item)) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => pages[item]!()),
          );
        }
      },
    );
  }
}
