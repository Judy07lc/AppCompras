import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'database.g.dart';

// ----------------------
//   TABLA PRODUCTOS
// ----------------------
class ProductosTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get foto => text().nullable()();
  TextColumn get nombre => text()();
  IntColumn get cantidad => integer().withDefault(const Constant(1))();
  RealColumn get precio => real().withDefault(const Constant(0.0))();
}

// ----------------------
//   TABLA LISTAS DE COMPRA
// ----------------------
class ListasCompraTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nombre => text()();
  DateTimeColumn get fecha => dateTime().withDefault(currentDateAndTime)();
}

// ----------------------
//   TABLA ITEMS DE LISTA
// ----------------------
class ItemsListaTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get listaId => integer().references(ListasCompraTable, #id)();
  IntColumn get productoId => integer().nullable()();
  TextColumn get nombre => text()();
  RealColumn get precio => real().withDefault(const Constant(0.0))();
  TextColumn get tienda => text().nullable()();
  BoolColumn get comprado => boolean().withDefault(const Constant(false))();
}

// ----------------------
//   BASE DE DATOS
// ----------------------
@DriftDatabase(tables: [ProductosTable, ListasCompraTable, ItemsListaTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(productosTable, productosTable.foto);
      }
      if (from < 3) {
        await migrator.createTable(listasCompraTable);
        await migrator.createTable(itemsListaTable);
      }
    },
  );

  // ── PRODUCTOS ──
  Future<int> insertarProducto(ProductosTableCompanion producto) =>
      into(productosTable).insert(producto);

  Stream<List<ProductosTableData>> obtenerProductos() =>
      select(productosTable).watch();

  Future<int> borrarProducto(int id) =>
      (delete(productosTable)..where((tbl) => tbl.id.equals(id))).go();

  Future<int> actualizarProducto(ProductosTableCompanion productos) => (update(
    productosTable,
  )..where((tbl) => tbl.id.equals(productos.id.value))).write(productos);

  // ── LISTAS ──
  Future<int> insertarLista(ListasCompraTableCompanion lista) =>
      into(listasCompraTable).insert(lista);

  Stream<List<ListasCompraTableData>> obtenerListas() =>
      select(listasCompraTable).watch();

  Future<int> borrarLista(int id) async {
    await (delete(
      itemsListaTable,
    )..where((tbl) => tbl.listaId.equals(id))).go();
    return (delete(listasCompraTable)..where((tbl) => tbl.id.equals(id))).go();
  }

  // ── ITEMS ──
  Future<int> insertarItem(ItemsListaTableCompanion item) =>
      into(itemsListaTable).insert(item);

  Stream<List<ItemsListaTableData>> obtenerItemsDeLista(int listaId) => (select(
    itemsListaTable,
  )..where((tbl) => tbl.listaId.equals(listaId))).watch();

  Future<int> actualizarItem(ItemsListaTableCompanion item) => (update(
    itemsListaTable,
  )..where((tbl) => tbl.id.equals(item.id.value))).write(item);

  Future<int> borrarItem(int id) =>
      (delete(itemsListaTable)..where((tbl) => tbl.id.equals(id))).go();
}

// ----------------------
//   CONEXIÓN SQLITE
// ----------------------
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'app.db'));
    return NativeDatabase.createInBackground(file);
  });
}
