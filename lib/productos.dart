import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart'
    show getApplicationDocumentsDirectory;
import 'add_producto.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:compras/database/database.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:image_picker/image_picker.dart';

class Productos extends StatefulWidget {
  const Productos({super.key});

  @override
  State<Productos> createState() => _ProductosState();
}

class _ProductosState extends State<Productos> {
  final db = AppDatabase();

  int paginaActual = 0;
  final int elementosPorPagina = 5;
  int? filaEditando;
  TextEditingController? nombreCtrl;
  TextEditingController? cantidadCtrl;
  TextEditingController? precioCtrl;

  static const _headerColor = Color(0xFF3A5A8A);
  static const _toolbarColor = Color(0xFFEEF2F7);
  static const _borderColor = Color(0xFFCDD5E0);
  static const _rowAlt = Color(0xFFF7F9FC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Productos")),
      body: _buildGrid(),
    );
  }

  Widget _buildGrid() {
    return StreamBuilder(
      stream: db.obtenerProductos(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final productos = snapshot.data!;
        final totalPaginas = (productos.length / elementosPorPagina).ceil();
        final inicio = paginaActual * elementosPorPagina;
        final fin = (inicio + elementosPorPagina).clamp(0, productos.length);
        final productosPagina = productos.sublist(inicio, fin);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: _borderColor),
              borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ── TOOLBAR ──
                _buildToolbar(),

                // ── HEADER ──
                _buildHeader(),

                // ── FILAS ──
                ...productosPagina.asMap().entries.map((entry) {
                  final i = entry.key;
                  final p = entry.value;
                  return _buildFila(p, i);
                }),

                // ── FOOTER / PAGINACIÓN ──
                _buildFooter(productos.length, totalPaginas),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildToolbar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _toolbarColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
        border: Border(bottom: BorderSide(color: _borderColor)),
      ),
      child: Row(
        children: [
          // Botón Añadir
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: _headerColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              textStyle: const TextStyle(fontSize: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            icon: const Icon(Icons.add, size: 18),
            label: const Text("Añadir"),
            onPressed: () async {
              final nuevoProducto = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddProducto()),
              );
              if (nuevoProducto != null) {
                await db.insertarProducto(
                  ProductosTableCompanion.insert(
                    nombre: nuevoProducto["nombre"],
                    cantidad: Value(int.parse(nuevoProducto["cantidad"])),
                    precio: Value(double.parse(nuevoProducto["precio"])),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    const style = TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w600,
      fontSize: 13,
    );

    return Container(
      color: _headerColor,
      child: Row(
        children: [
          _headerCell("Foto", flex: 1, style: style, center: true), // ⭐ NUEVO
          _headerCell("Producto", flex: 3, style: style),
          _headerCell("Cantidad", flex: 2, style: style),
          _headerCell("Precio", flex: 2, style: style),
          _headerCell("Editar", flex: 1, style: style, center: true),
          _headerCell("Borrar", flex: 1, style: style, center: true),
        ],
      ),
    );
  }

  Widget _headerCell(
    String text, {
    required int flex,
    required TextStyle style,
    bool center = false,
  }) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        alignment: center ? Alignment.center : Alignment.centerLeft,
        child: Text(text, style: style),
      ),
    );
  }

  Widget _buildFila(dynamic p, int index) {
    final estaEditando = filaEditando == p.id;
    final bgColor = index.isOdd ? _rowAlt : Colors.white;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(bottom: BorderSide(color: _borderColor, width: 0.5)),
      ),
      child: estaEditando ? _filaEdicion(p) : _filaNormal(p),
    );
  }

  Widget _filaNormal(dynamic p) {
    return Row(
      children: [
        // ⭐ FOTO
        Expanded(
          flex: 1,
          child: Center(
            child: p.foto != null
                ? Image.file(
                    File(p.foto!),
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  )
                : IconButton(
                    icon: const Icon(Icons.camera_alt, size: 20),
                    onPressed: () => _tomarFoto(p),
                  ),
          ),
        ),

        // ⭐ PRODUCTO
        _dataCell(p.nombre, flex: 3),

        // ⭐ CANTIDAD
        _dataCell(p.cantidad.toString(), flex: 2),

        // ⭐ PRECIO
        _dataCell("${p.precio}€", flex: 2),

        // ⭐ EDITAR
        Expanded(
          flex: 1,
          child: Center(
            child: IconButton(
              icon: const Icon(Icons.edit, color: Color(0xFFE07B00), size: 18),
              splashRadius: 18,
              onPressed: () {
                setState(() {
                  filaEditando = p.id;
                  nombreCtrl = TextEditingController(text: p.nombre);
                  cantidadCtrl = TextEditingController(
                    text: p.cantidad.toString(),
                  );
                  precioCtrl = TextEditingController(text: p.precio.toString());
                });
              },
            ),
          ),
        ),

        // ⭐ BORRAR
        Expanded(
          flex: 1,
          child: Center(
            child: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Color(0xFFCC2222),
                size: 18,
              ),
              splashRadius: 18,
              onPressed: () => db.borrarProducto(p.id),
            ),
          ),
        ),
      ],
    );
  }

  Widget _filaEdicion(dynamic p) {
    return Row(
      children: [
        // ⭐ FOTO (igual que en fila normal, pero editable)
        Expanded(
          flex: 1,
          child: Center(
            child: p.foto != null
                ? Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Image.file(
                        File(p.foto!),
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                      ),
                      GestureDetector(
                        onTap: () => _tomarFoto(p),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            size: 12,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  )
                : IconButton(
                    icon: const Icon(Icons.camera_alt, size: 20),
                    onPressed: () => _tomarFoto(p),
                  ),
          ),
        ),

        // ⭐ CAMPOS EDITABLES
        _editCell(nombreCtrl!, flex: 3),
        _editCell(cantidadCtrl!, flex: 2, numeric: true),
        _editCell(precioCtrl!, flex: 2, numeric: true),

        // ⭐ GUARDAR
        Expanded(
          flex: 1,
          child: Center(
            child: IconButton(
              icon: const Icon(Icons.check, color: Colors.green, size: 18),
              splashRadius: 18,
              onPressed: () async {
                await db.actualizarProducto(
                  ProductosTableCompanion(
                    id: Value(p.id),
                    nombre: Value(nombreCtrl!.text),
                    cantidad: Value(int.parse(cantidadCtrl!.text)),
                    precio: Value(double.parse(precioCtrl!.text)),
                    foto: p.foto != null
                        ? Value(p.foto!)
                        : const Value.absent(),
                  ),
                );
                setState(() => filaEditando = null);
              },
            ),
          ),
        ),

        // ⭐ CANCELAR
        Expanded(
          flex: 1,
          child: Center(
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.red, size: 18),
              splashRadius: 18,
              onPressed: () => setState(() => filaEditando = null),
            ),
          ),
        ),
      ],
    );
  }

  Widget _dataCell(String text, {required int flex}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Text(text, style: const TextStyle(fontSize: 13)),
      ),
    );
  }

  Widget _editCell(
    TextEditingController ctrl, {
    required int flex,
    bool numeric = false,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: TextField(
          controller: ctrl,
          keyboardType: numeric ? TextInputType.number : TextInputType.text,
          style: const TextStyle(fontSize: 13),
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 6,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: BorderSide(color: _borderColor),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(int total, int totalPaginas) {
    final desde = total == 0 ? 0 : paginaActual * elementosPorPagina + 1;
    final hasta = ((paginaActual + 1) * elementosPorPagina).clamp(0, total);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: _toolbarColor,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(6)),
        border: Border(top: BorderSide(color: _borderColor)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "$desde–$hasta de $total registros",
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          Row(
            children: [
              _pageButton(
                icon: Icons.first_page,
                enabled: paginaActual > 0,
                onTap: () => setState(() => paginaActual = 0),
              ),
              _pageButton(
                icon: Icons.chevron_left,
                enabled: paginaActual > 0,
                onTap: () => setState(() => paginaActual--),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _headerColor,
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  "${paginaActual + 1} / ${totalPaginas == 0 ? 1 : totalPaginas}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              _pageButton(
                icon: Icons.chevron_right,
                enabled: paginaActual < totalPaginas - 1,
                onTap: () => setState(() => paginaActual++),
              ),
              _pageButton(
                icon: Icons.last_page,
                enabled: paginaActual < totalPaginas - 1,
                onTap: () => setState(() => paginaActual = totalPaginas - 1),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pageButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return IconButton(
      icon: Icon(icon, size: 18),
      onPressed: enabled ? onTap : null,
      splashRadius: 16,
      color: enabled ? _headerColor : Colors.black26,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      constraints: const BoxConstraints(),
    );
  }

  Future<void> _tomarFoto(dynamic p) async {
    // 1️⃣ Pedir permisos
    final permisoCamera = await Permission.camera.request();
    final permisoGaleria = await Permission.photos.request();

    if (!permisoCamera.isGranted && !permisoGaleria.isGranted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Permiso denegado")));
      return;
    }

    final ImagePicker picker = ImagePicker();

    // 2️⃣ Elegir camara o galeria
    final XFile? archivo = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Seleccionar foto"),
          actions: [
            TextButton(
              child: const Text("Camara"),
              onPressed: () async {
                final foto = await picker.pickImage(source: ImageSource.camera);
                Navigator.pop(context, foto);
              },
            ),
            TextButton(
              child: const Text("Galería"),
              onPressed: () async {
                final foto = await picker.pickImage(
                  source: ImageSource.gallery,
                );
                Navigator.pop(context, foto);
              },
            ),
          ],
        );
      },
    );

    if (archivo == null) return;

    // 3️⃣ Guardar la foto en la carpeta interna de la app
    final directory = await getApplicationDocumentsDirectory();
    final String newPath =
        "${directory.path}/${DateTime.now().millisecondsSinceEpoch}.jpg";

    final File nuevaImagen = await File(archivo.path).copy(newPath);

    // 4️⃣ Actualizar en la base de datos
    await db.actualizarProducto(
      ProductosTableCompanion(id: Value(p.id), foto: Value(nuevaImagen.path)),
    );

    print("✅ Foto guardada en: ${nuevaImagen.path}");
    print("✅ Existe el archivo: ${await File(nuevaImagen.path).exists()}");
    // 5️⃣ Refrescar la tabla
    setState(() {});
  }
}
