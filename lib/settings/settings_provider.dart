import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  Color _colorMenu = Colors.blue;
  List<String> _menuOrder = [
    "Listas",
    "Productos",
    "Settings",
    "About",
    "Versión",
  ];

  Color get colorMenu => _colorMenu;
  List<String> get menuOrder => _menuOrder;

  SettingsProvider() {
    _cargarSettings();
  }

  Future<void> _cargarSettings() async {
    final prefs = await SharedPreferences.getInstance();

    final colorValue = prefs.getInt('colorMenu');
    if (colorValue != null) {
      _colorMenu = Color(colorValue);
    }

    final orden = prefs.getStringList('menuOrder');
    if (orden != null) {
      _menuOrder = orden;
    }

    notifyListeners();
  }

  Future<void> guardarSettings({
    required Color colorMenu,
    required List<String> menuOrder,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    _colorMenu = colorMenu;
    _menuOrder = menuOrder;

    await prefs.setInt('colorMenu', colorMenu.toARGB32());
    await prefs.setStringList('menuOrder', menuOrder);

    notifyListeners();
  }
}
