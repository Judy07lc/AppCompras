import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:provider/provider.dart';
import 'settings_provider.dart';

class GeneralSettings extends StatefulWidget {
  const GeneralSettings({super.key});

  @override
  State<GeneralSettings> createState() => _GeneralSettingsState();
}

class _GeneralSettingsState extends State<GeneralSettings> {
  late Color colorTemporal;
  late List<String> menuItems;

  @override
  void initState() {
    super.initState();
    final settings = context.read<SettingsProvider>();
    colorTemporal = settings.colorMenu;
    menuItems = List.from(settings.menuOrder);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Color del menú:",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colorTemporal,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black26),
                ),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                onPressed: _mostrarColorPicker,
                child: const Text("Elegir color"),
              ),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            "Orden del menú",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 220,
            child: ReorderableListView(
              children: [
                for (final item in menuItems)
                  ListTile(
                    key: ValueKey(item),
                    title: Text(item),
                    leading: const Icon(Icons.drag_handle),
                  ),
              ],
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex--;
                  final item = menuItems.removeAt(oldIndex);
                  menuItems.insert(newIndex, item);
                });
              },
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton.icon(
            onPressed: () async {
              await context.read<SettingsProvider>().guardarSettings(
                colorMenu: colorTemporal,
                menuOrder: menuItems,
              );
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Ajustes guardados")),
                );
              }
            },
            icon: const Icon(Icons.save),
            label: const Text("Guardar"),
          ),
        ],
      ),
    );
  }

  void _mostrarColorPicker() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Selecciona un color"),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: colorTemporal,
              onColorChanged: (color) {
                setState(() {
                  colorTemporal = color;
                });
              },
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Cerrar"),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        );
      },
    );
  }
}
