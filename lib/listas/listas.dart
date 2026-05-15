import 'package:flutter/material.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:compras/database/database.dart';

// ══════════════════════════════════════════
//   PANTALLA PRINCIPAL — LISTAS
// ══════════════════════════════════════════
class Listas extends StatefulWidget {
  const Listas({super.key});

  @override
  State<Listas> createState() => _ListasState();
}

class _ListasState extends State<Listas> {
  final db = AppDatabase();

  static const _headerColor = Color(0xFF3A5A8A);
  static const _borderColor = Color(0xFFCDD5E0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listas de compra")),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _headerColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text("Nueva lista"),
        onPressed: _crearLista,
      ),
      body: StreamBuilder<List<ListasCompraTableData>>(
        stream: db.obtenerListas(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final listas = snapshot.data!;

          if (listas.isEmpty) {
            return const Center(
              child: Text(
                "No hay listas aún.\nPulsa + para crear una.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black45, fontSize: 15),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: listas.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, i) => _buildListaTile(listas[i]),
          );
        },
      ),
    );
  }

  Widget _buildListaTile(ListasCompraTableData lista) {
    final fecha =
        "${lista.fecha.day.toString().padLeft(2, '0')}/"
        "${lista.fecha.month.toString().padLeft(2, '0')}/"
        "${lista.fecha.year}";

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: _borderColor),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: const CircleAvatar(
          backgroundColor: Color(0xFF3A5A8A),
          child: Icon(Icons.shopping_cart, color: Colors.white, size: 20),
        ),
        title: Text(
          lista.nombre,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          fecha,
          style: const TextStyle(fontSize: 12, color: Colors.black45),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Color(0xFFCC2222), size: 20),
          onPressed: () => _confirmarBorrar(lista),
        ),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetalleLista(lista: lista)),
        ),
      ),
    );
  }

  Future<void> _crearLista() async {
    final ctrl = TextEditingController();

    final nombre = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Nueva lista"),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: "Nombre de la lista",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: _headerColor,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, ctrl.text.trim()),
            child: const Text("Crear"),
          ),
        ],
      ),
    );

    if (nombre != null && nombre.isNotEmpty) {
      await db.insertarLista(ListasCompraTableCompanion.insert(nombre: nombre));
    }
  }

  Future<void> _confirmarBorrar(ListasCompraTableData lista) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Borrar lista"),
        content: Text('¿Seguro que quieres borrar "${lista.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancelar"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Borrar"),
          ),
        ],
      ),
    );

    if (confirm == true) await db.borrarLista(lista.id);
  }
}

// ══════════════════════════════════════════
//   PANTALLA DETALLE — ITEMS DE LA LISTA
// ══════════════════════════════════════════
class DetalleLista extends StatefulWidget {
  final ListasCompraTableData lista;
  const DetalleLista({super.key, required this.lista});

  @override
  State<DetalleLista> createState() => _DetalleListaState();
}

class _DetalleListaState extends State<DetalleLista> {
  final db = AppDatabase();

  static const _headerColor = Color(0xFF3A5A8A);
  static const _borderColor = Color(0xFFCDD5E0);

  static const _tiendas = [
    "Carrefour",
    "Eroski",
    "Alcampo",
    "Gadis",
    "Mercadona",
    "Lidl",
    "Aldi",
    "Dia",
    "Otra",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.lista.nombre)),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: _headerColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text("Añadir item"),
        onPressed: _addItem,
      ),
      body: StreamBuilder<List<ItemsListaTableData>>(
        stream: db.obtenerItemsDeLista(widget.lista.id),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final items = snapshot.data!;

          if (items.isEmpty) {
            return const Center(
              child: Text(
                "Lista vacía.\nPulsa + para añadir productos.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black45, fontSize: 15),
              ),
            );
          }

          final total = items.fold(0.0, (sum, item) => sum + item.precio);
          final comprados = items.where((i) => i.comprado).length;

          return Column(
            children: [
              _buildResumen(total, comprados, items.length),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (context, i) => _buildItemTile(items[i]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildResumen(double total, int comprados, int totalItems) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: _headerColor,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$comprados / $totalItems productos",
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
          Text(
            "Total: ${total.toStringAsFixed(2)}€",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemTile(ItemsListaTableData item) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: _borderColor),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        onTap: () => _editarItem(item),
        leading: Checkbox(
          value: item.comprado,
          activeColor: _headerColor,
          onChanged: (val) => db.actualizarItem(
            ItemsListaTableCompanion(
              id: Value(item.id),
              comprado: Value(val ?? false),
            ),
          ),
        ),
        title: Text(
          item.nombre,
          style: TextStyle(
            fontSize: 14,
            decoration: item.comprado ? TextDecoration.lineThrough : null,
            color: item.comprado ? Colors.black38 : Colors.black87,
          ),
        ),
        subtitle: item.tienda != null
            ? Text(
                item.tienda!,
                style: const TextStyle(fontSize: 12, color: Colors.black45),
              )
            : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "${item.precio.toStringAsFixed(2)}€",
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Color(0xFF3A5A8A),
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(
                Icons.delete,
                color: Color(0xFFCC2222),
                size: 18,
              ),
              onPressed: () => db.borrarItem(item.id),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addItem() async {
    final nombreCtrl = TextEditingController();
    final precioCtrl = TextEditingController(text: "0.00");
    String? tiendaSeleccionada;

    final productos = await db.obtenerProductos().first;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text("Añadir producto"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Autocomplete<ProductosTableData>(
                  optionsBuilder: (text) {
                    if (text.text.isEmpty) return const [];
                    return productos.where(
                      (p) => p.nombre.toLowerCase().contains(
                        text.text.toLowerCase(),
                      ),
                    );
                  },
                  displayStringForOption: (p) => p.nombre,
                  onSelected: (p) {
                    nombreCtrl.text = p.nombre;
                    precioCtrl.text = p.precio.toStringAsFixed(2);
                  },
                  fieldViewBuilder: (context, ctrl, focusNode, onSubmit) {
                    ctrl.addListener(() => nombreCtrl.text = ctrl.text);
                    return TextField(
                      controller: ctrl,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        labelText: "Producto",
                        border: OutlineInputBorder(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: precioCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: "Precio (€)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: tiendaSeleccionada,
                  decoration: const InputDecoration(
                    labelText: "Tienda",
                    border: OutlineInputBorder(),
                  ),
                  items: _tiendas
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) =>
                      setStateDialog(() => tiendaSeleccionada = val),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _headerColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final nombre = nombreCtrl.text.trim();
                if (nombre.isEmpty) return;

                await db.insertarItem(
                  ItemsListaTableCompanion.insert(
                    listaId: widget.lista.id,
                    nombre: nombre,
                    precio: Value(double.tryParse(precioCtrl.text) ?? 0.0),
                    tienda: Value(tiendaSeleccionada),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Añadir"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _editarItem(ItemsListaTableData item) async {
    final nombreCtrl = TextEditingController(text: item.nombre);
    final precioCtrl = TextEditingController(
      text: item.precio.toStringAsFixed(2),
    );
    String? tiendaSeleccionada = _tiendas.contains(item.tienda)
        ? item.tienda
        : null;

    final productos = await db.obtenerProductos().first;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text("Editar producto"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Autocomplete<ProductosTableData>(
                  initialValue: TextEditingValue(text: item.nombre),
                  optionsBuilder: (text) {
                    if (text.text.isEmpty) return const [];
                    return productos.where(
                      (p) => p.nombre.toLowerCase().contains(
                        text.text.toLowerCase(),
                      ),
                    );
                  },
                  displayStringForOption: (p) => p.nombre,
                  onSelected: (p) {
                    nombreCtrl.text = p.nombre;
                    precioCtrl.text = p.precio.toStringAsFixed(2);
                  },
                  fieldViewBuilder: (context, ctrl, focusNode, onSubmit) {
                    ctrl.addListener(() => nombreCtrl.text = ctrl.text);
                    return TextField(
                      controller: ctrl,
                      focusNode: focusNode,
                      decoration: const InputDecoration(
                        labelText: "Producto",
                        border: OutlineInputBorder(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: precioCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: "Precio (€)",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: tiendaSeleccionada,
                  decoration: const InputDecoration(
                    labelText: "Tienda",
                    border: OutlineInputBorder(),
                  ),
                  items: _tiendas
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (val) =>
                      setStateDialog(() => tiendaSeleccionada = val),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: _headerColor,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                final nombre = nombreCtrl.text.trim();
                if (nombre.isEmpty) return;

                await db.actualizarItem(
                  ItemsListaTableCompanion(
                    id: Value(item.id),
                    nombre: Value(nombre),
                    precio: Value(double.tryParse(precioCtrl.text) ?? 0.0),
                    tienda: Value(tiendaSeleccionada),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}
