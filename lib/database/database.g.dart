// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $ProductosTableTable extends ProductosTable
    with TableInfo<$ProductosTableTable, ProductosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductosTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _fotoMeta = const VerificationMeta('foto');
  @override
  late final GeneratedColumn<String> foto = GeneratedColumn<String>(
    'foto',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantidadMeta = const VerificationMeta(
    'cantidad',
  );
  @override
  late final GeneratedColumn<int> cantidad = GeneratedColumn<int>(
    'cantidad',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _precioMeta = const VerificationMeta('precio');
  @override
  late final GeneratedColumn<double> precio = GeneratedColumn<double>(
    'precio',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, foto, nombre, cantidad, precio];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'productos_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('foto')) {
      context.handle(
        _fotoMeta,
        foto.isAcceptableOrUnknown(data['foto']!, _fotoMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('cantidad')) {
      context.handle(
        _cantidadMeta,
        cantidad.isAcceptableOrUnknown(data['cantidad']!, _cantidadMeta),
      );
    }
    if (data.containsKey('precio')) {
      context.handle(
        _precioMeta,
        precio.isAcceptableOrUnknown(data['precio']!, _precioMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      foto: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      cantidad: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cantidad'],
      )!,
      precio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio'],
      )!,
    );
  }

  @override
  $ProductosTableTable createAlias(String alias) {
    return $ProductosTableTable(attachedDatabase, alias);
  }
}

class ProductosTableData extends DataClass
    implements Insertable<ProductosTableData> {
  final int id;
  final String? foto;
  final String nombre;
  final int cantidad;
  final double precio;
  const ProductosTableData({
    required this.id,
    this.foto,
    required this.nombre,
    required this.cantidad,
    required this.precio,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || foto != null) {
      map['foto'] = Variable<String>(foto);
    }
    map['nombre'] = Variable<String>(nombre);
    map['cantidad'] = Variable<int>(cantidad);
    map['precio'] = Variable<double>(precio);
    return map;
  }

  ProductosTableCompanion toCompanion(bool nullToAbsent) {
    return ProductosTableCompanion(
      id: Value(id),
      foto: foto == null && nullToAbsent ? const Value.absent() : Value(foto),
      nombre: Value(nombre),
      cantidad: Value(cantidad),
      precio: Value(precio),
    );
  }

  factory ProductosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductosTableData(
      id: serializer.fromJson<int>(json['id']),
      foto: serializer.fromJson<String?>(json['foto']),
      nombre: serializer.fromJson<String>(json['nombre']),
      cantidad: serializer.fromJson<int>(json['cantidad']),
      precio: serializer.fromJson<double>(json['precio']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'foto': serializer.toJson<String?>(foto),
      'nombre': serializer.toJson<String>(nombre),
      'cantidad': serializer.toJson<int>(cantidad),
      'precio': serializer.toJson<double>(precio),
    };
  }

  ProductosTableData copyWith({
    int? id,
    Value<String?> foto = const Value.absent(),
    String? nombre,
    int? cantidad,
    double? precio,
  }) => ProductosTableData(
    id: id ?? this.id,
    foto: foto.present ? foto.value : this.foto,
    nombre: nombre ?? this.nombre,
    cantidad: cantidad ?? this.cantidad,
    precio: precio ?? this.precio,
  );
  ProductosTableData copyWithCompanion(ProductosTableCompanion data) {
    return ProductosTableData(
      id: data.id.present ? data.id.value : this.id,
      foto: data.foto.present ? data.foto.value : this.foto,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      cantidad: data.cantidad.present ? data.cantidad.value : this.cantidad,
      precio: data.precio.present ? data.precio.value : this.precio,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductosTableData(')
          ..write('id: $id, ')
          ..write('foto: $foto, ')
          ..write('nombre: $nombre, ')
          ..write('cantidad: $cantidad, ')
          ..write('precio: $precio')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, foto, nombre, cantidad, precio);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductosTableData &&
          other.id == this.id &&
          other.foto == this.foto &&
          other.nombre == this.nombre &&
          other.cantidad == this.cantidad &&
          other.precio == this.precio);
}

class ProductosTableCompanion extends UpdateCompanion<ProductosTableData> {
  final Value<int> id;
  final Value<String?> foto;
  final Value<String> nombre;
  final Value<int> cantidad;
  final Value<double> precio;
  const ProductosTableCompanion({
    this.id = const Value.absent(),
    this.foto = const Value.absent(),
    this.nombre = const Value.absent(),
    this.cantidad = const Value.absent(),
    this.precio = const Value.absent(),
  });
  ProductosTableCompanion.insert({
    this.id = const Value.absent(),
    this.foto = const Value.absent(),
    required String nombre,
    this.cantidad = const Value.absent(),
    this.precio = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<ProductosTableData> custom({
    Expression<int>? id,
    Expression<String>? foto,
    Expression<String>? nombre,
    Expression<int>? cantidad,
    Expression<double>? precio,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (foto != null) 'foto': foto,
      if (nombre != null) 'nombre': nombre,
      if (cantidad != null) 'cantidad': cantidad,
      if (precio != null) 'precio': precio,
    });
  }

  ProductosTableCompanion copyWith({
    Value<int>? id,
    Value<String?>? foto,
    Value<String>? nombre,
    Value<int>? cantidad,
    Value<double>? precio,
  }) {
    return ProductosTableCompanion(
      id: id ?? this.id,
      foto: foto ?? this.foto,
      nombre: nombre ?? this.nombre,
      cantidad: cantidad ?? this.cantidad,
      precio: precio ?? this.precio,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (foto.present) {
      map['foto'] = Variable<String>(foto.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (cantidad.present) {
      map['cantidad'] = Variable<int>(cantidad.value);
    }
    if (precio.present) {
      map['precio'] = Variable<double>(precio.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductosTableCompanion(')
          ..write('id: $id, ')
          ..write('foto: $foto, ')
          ..write('nombre: $nombre, ')
          ..write('cantidad: $cantidad, ')
          ..write('precio: $precio')
          ..write(')'))
        .toString();
  }
}

class $ListasCompraTableTable extends ListasCompraTable
    with TableInfo<$ListasCompraTableTable, ListasCompraTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ListasCompraTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fechaMeta = const VerificationMeta('fecha');
  @override
  late final GeneratedColumn<DateTime> fecha = GeneratedColumn<DateTime>(
    'fecha',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nombre, fecha];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'listas_compra_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ListasCompraTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('fecha')) {
      context.handle(
        _fechaMeta,
        fecha.isAcceptableOrUnknown(data['fecha']!, _fechaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ListasCompraTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ListasCompraTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      fecha: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}fecha'],
      )!,
    );
  }

  @override
  $ListasCompraTableTable createAlias(String alias) {
    return $ListasCompraTableTable(attachedDatabase, alias);
  }
}

class ListasCompraTableData extends DataClass
    implements Insertable<ListasCompraTableData> {
  final int id;
  final String nombre;
  final DateTime fecha;
  const ListasCompraTableData({
    required this.id,
    required this.nombre,
    required this.fecha,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['nombre'] = Variable<String>(nombre);
    map['fecha'] = Variable<DateTime>(fecha);
    return map;
  }

  ListasCompraTableCompanion toCompanion(bool nullToAbsent) {
    return ListasCompraTableCompanion(
      id: Value(id),
      nombre: Value(nombre),
      fecha: Value(fecha),
    );
  }

  factory ListasCompraTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ListasCompraTableData(
      id: serializer.fromJson<int>(json['id']),
      nombre: serializer.fromJson<String>(json['nombre']),
      fecha: serializer.fromJson<DateTime>(json['fecha']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nombre': serializer.toJson<String>(nombre),
      'fecha': serializer.toJson<DateTime>(fecha),
    };
  }

  ListasCompraTableData copyWith({int? id, String? nombre, DateTime? fecha}) =>
      ListasCompraTableData(
        id: id ?? this.id,
        nombre: nombre ?? this.nombre,
        fecha: fecha ?? this.fecha,
      );
  ListasCompraTableData copyWithCompanion(ListasCompraTableCompanion data) {
    return ListasCompraTableData(
      id: data.id.present ? data.id.value : this.id,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      fecha: data.fecha.present ? data.fecha.value : this.fecha,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ListasCompraTableData(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nombre, fecha);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ListasCompraTableData &&
          other.id == this.id &&
          other.nombre == this.nombre &&
          other.fecha == this.fecha);
}

class ListasCompraTableCompanion
    extends UpdateCompanion<ListasCompraTableData> {
  final Value<int> id;
  final Value<String> nombre;
  final Value<DateTime> fecha;
  const ListasCompraTableCompanion({
    this.id = const Value.absent(),
    this.nombre = const Value.absent(),
    this.fecha = const Value.absent(),
  });
  ListasCompraTableCompanion.insert({
    this.id = const Value.absent(),
    required String nombre,
    this.fecha = const Value.absent(),
  }) : nombre = Value(nombre);
  static Insertable<ListasCompraTableData> custom({
    Expression<int>? id,
    Expression<String>? nombre,
    Expression<DateTime>? fecha,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nombre != null) 'nombre': nombre,
      if (fecha != null) 'fecha': fecha,
    });
  }

  ListasCompraTableCompanion copyWith({
    Value<int>? id,
    Value<String>? nombre,
    Value<DateTime>? fecha,
  }) {
    return ListasCompraTableCompanion(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      fecha: fecha ?? this.fecha,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (fecha.present) {
      map['fecha'] = Variable<DateTime>(fecha.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ListasCompraTableCompanion(')
          ..write('id: $id, ')
          ..write('nombre: $nombre, ')
          ..write('fecha: $fecha')
          ..write(')'))
        .toString();
  }
}

class $ItemsListaTableTable extends ItemsListaTable
    with TableInfo<$ItemsListaTableTable, ItemsListaTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsListaTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _listaIdMeta = const VerificationMeta(
    'listaId',
  );
  @override
  late final GeneratedColumn<int> listaId = GeneratedColumn<int>(
    'lista_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES listas_compra_table (id)',
    ),
  );
  static const VerificationMeta _productoIdMeta = const VerificationMeta(
    'productoId',
  );
  @override
  late final GeneratedColumn<int> productoId = GeneratedColumn<int>(
    'producto_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nombreMeta = const VerificationMeta('nombre');
  @override
  late final GeneratedColumn<String> nombre = GeneratedColumn<String>(
    'nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _precioMeta = const VerificationMeta('precio');
  @override
  late final GeneratedColumn<double> precio = GeneratedColumn<double>(
    'precio',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _tiendaMeta = const VerificationMeta('tienda');
  @override
  late final GeneratedColumn<String> tienda = GeneratedColumn<String>(
    'tienda',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _compradoMeta = const VerificationMeta(
    'comprado',
  );
  @override
  late final GeneratedColumn<bool> comprado = GeneratedColumn<bool>(
    'comprado',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("comprado" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    listaId,
    productoId,
    nombre,
    precio,
    tienda,
    comprado,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items_lista_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ItemsListaTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('lista_id')) {
      context.handle(
        _listaIdMeta,
        listaId.isAcceptableOrUnknown(data['lista_id']!, _listaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_listaIdMeta);
    }
    if (data.containsKey('producto_id')) {
      context.handle(
        _productoIdMeta,
        productoId.isAcceptableOrUnknown(data['producto_id']!, _productoIdMeta),
      );
    }
    if (data.containsKey('nombre')) {
      context.handle(
        _nombreMeta,
        nombre.isAcceptableOrUnknown(data['nombre']!, _nombreMeta),
      );
    } else if (isInserting) {
      context.missing(_nombreMeta);
    }
    if (data.containsKey('precio')) {
      context.handle(
        _precioMeta,
        precio.isAcceptableOrUnknown(data['precio']!, _precioMeta),
      );
    }
    if (data.containsKey('tienda')) {
      context.handle(
        _tiendaMeta,
        tienda.isAcceptableOrUnknown(data['tienda']!, _tiendaMeta),
      );
    }
    if (data.containsKey('comprado')) {
      context.handle(
        _compradoMeta,
        comprado.isAcceptableOrUnknown(data['comprado']!, _compradoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ItemsListaTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemsListaTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      listaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lista_id'],
      )!,
      productoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}producto_id'],
      ),
      nombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nombre'],
      )!,
      precio: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}precio'],
      )!,
      tienda: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tienda'],
      ),
      comprado: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}comprado'],
      )!,
    );
  }

  @override
  $ItemsListaTableTable createAlias(String alias) {
    return $ItemsListaTableTable(attachedDatabase, alias);
  }
}

class ItemsListaTableData extends DataClass
    implements Insertable<ItemsListaTableData> {
  final int id;
  final int listaId;
  final int? productoId;
  final String nombre;
  final double precio;
  final String? tienda;
  final bool comprado;
  const ItemsListaTableData({
    required this.id,
    required this.listaId,
    this.productoId,
    required this.nombre,
    required this.precio,
    this.tienda,
    required this.comprado,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['lista_id'] = Variable<int>(listaId);
    if (!nullToAbsent || productoId != null) {
      map['producto_id'] = Variable<int>(productoId);
    }
    map['nombre'] = Variable<String>(nombre);
    map['precio'] = Variable<double>(precio);
    if (!nullToAbsent || tienda != null) {
      map['tienda'] = Variable<String>(tienda);
    }
    map['comprado'] = Variable<bool>(comprado);
    return map;
  }

  ItemsListaTableCompanion toCompanion(bool nullToAbsent) {
    return ItemsListaTableCompanion(
      id: Value(id),
      listaId: Value(listaId),
      productoId: productoId == null && nullToAbsent
          ? const Value.absent()
          : Value(productoId),
      nombre: Value(nombre),
      precio: Value(precio),
      tienda: tienda == null && nullToAbsent
          ? const Value.absent()
          : Value(tienda),
      comprado: Value(comprado),
    );
  }

  factory ItemsListaTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemsListaTableData(
      id: serializer.fromJson<int>(json['id']),
      listaId: serializer.fromJson<int>(json['listaId']),
      productoId: serializer.fromJson<int?>(json['productoId']),
      nombre: serializer.fromJson<String>(json['nombre']),
      precio: serializer.fromJson<double>(json['precio']),
      tienda: serializer.fromJson<String?>(json['tienda']),
      comprado: serializer.fromJson<bool>(json['comprado']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'listaId': serializer.toJson<int>(listaId),
      'productoId': serializer.toJson<int?>(productoId),
      'nombre': serializer.toJson<String>(nombre),
      'precio': serializer.toJson<double>(precio),
      'tienda': serializer.toJson<String?>(tienda),
      'comprado': serializer.toJson<bool>(comprado),
    };
  }

  ItemsListaTableData copyWith({
    int? id,
    int? listaId,
    Value<int?> productoId = const Value.absent(),
    String? nombre,
    double? precio,
    Value<String?> tienda = const Value.absent(),
    bool? comprado,
  }) => ItemsListaTableData(
    id: id ?? this.id,
    listaId: listaId ?? this.listaId,
    productoId: productoId.present ? productoId.value : this.productoId,
    nombre: nombre ?? this.nombre,
    precio: precio ?? this.precio,
    tienda: tienda.present ? tienda.value : this.tienda,
    comprado: comprado ?? this.comprado,
  );
  ItemsListaTableData copyWithCompanion(ItemsListaTableCompanion data) {
    return ItemsListaTableData(
      id: data.id.present ? data.id.value : this.id,
      listaId: data.listaId.present ? data.listaId.value : this.listaId,
      productoId: data.productoId.present
          ? data.productoId.value
          : this.productoId,
      nombre: data.nombre.present ? data.nombre.value : this.nombre,
      precio: data.precio.present ? data.precio.value : this.precio,
      tienda: data.tienda.present ? data.tienda.value : this.tienda,
      comprado: data.comprado.present ? data.comprado.value : this.comprado,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemsListaTableData(')
          ..write('id: $id, ')
          ..write('listaId: $listaId, ')
          ..write('productoId: $productoId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('tienda: $tienda, ')
          ..write('comprado: $comprado')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, listaId, productoId, nombre, precio, tienda, comprado);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemsListaTableData &&
          other.id == this.id &&
          other.listaId == this.listaId &&
          other.productoId == this.productoId &&
          other.nombre == this.nombre &&
          other.precio == this.precio &&
          other.tienda == this.tienda &&
          other.comprado == this.comprado);
}

class ItemsListaTableCompanion extends UpdateCompanion<ItemsListaTableData> {
  final Value<int> id;
  final Value<int> listaId;
  final Value<int?> productoId;
  final Value<String> nombre;
  final Value<double> precio;
  final Value<String?> tienda;
  final Value<bool> comprado;
  const ItemsListaTableCompanion({
    this.id = const Value.absent(),
    this.listaId = const Value.absent(),
    this.productoId = const Value.absent(),
    this.nombre = const Value.absent(),
    this.precio = const Value.absent(),
    this.tienda = const Value.absent(),
    this.comprado = const Value.absent(),
  });
  ItemsListaTableCompanion.insert({
    this.id = const Value.absent(),
    required int listaId,
    this.productoId = const Value.absent(),
    required String nombre,
    this.precio = const Value.absent(),
    this.tienda = const Value.absent(),
    this.comprado = const Value.absent(),
  }) : listaId = Value(listaId),
       nombre = Value(nombre);
  static Insertable<ItemsListaTableData> custom({
    Expression<int>? id,
    Expression<int>? listaId,
    Expression<int>? productoId,
    Expression<String>? nombre,
    Expression<double>? precio,
    Expression<String>? tienda,
    Expression<bool>? comprado,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (listaId != null) 'lista_id': listaId,
      if (productoId != null) 'producto_id': productoId,
      if (nombre != null) 'nombre': nombre,
      if (precio != null) 'precio': precio,
      if (tienda != null) 'tienda': tienda,
      if (comprado != null) 'comprado': comprado,
    });
  }

  ItemsListaTableCompanion copyWith({
    Value<int>? id,
    Value<int>? listaId,
    Value<int?>? productoId,
    Value<String>? nombre,
    Value<double>? precio,
    Value<String?>? tienda,
    Value<bool>? comprado,
  }) {
    return ItemsListaTableCompanion(
      id: id ?? this.id,
      listaId: listaId ?? this.listaId,
      productoId: productoId ?? this.productoId,
      nombre: nombre ?? this.nombre,
      precio: precio ?? this.precio,
      tienda: tienda ?? this.tienda,
      comprado: comprado ?? this.comprado,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (listaId.present) {
      map['lista_id'] = Variable<int>(listaId.value);
    }
    if (productoId.present) {
      map['producto_id'] = Variable<int>(productoId.value);
    }
    if (nombre.present) {
      map['nombre'] = Variable<String>(nombre.value);
    }
    if (precio.present) {
      map['precio'] = Variable<double>(precio.value);
    }
    if (tienda.present) {
      map['tienda'] = Variable<String>(tienda.value);
    }
    if (comprado.present) {
      map['comprado'] = Variable<bool>(comprado.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsListaTableCompanion(')
          ..write('id: $id, ')
          ..write('listaId: $listaId, ')
          ..write('productoId: $productoId, ')
          ..write('nombre: $nombre, ')
          ..write('precio: $precio, ')
          ..write('tienda: $tienda, ')
          ..write('comprado: $comprado')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProductosTableTable productosTable = $ProductosTableTable(this);
  late final $ListasCompraTableTable listasCompraTable =
      $ListasCompraTableTable(this);
  late final $ItemsListaTableTable itemsListaTable = $ItemsListaTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    productosTable,
    listasCompraTable,
    itemsListaTable,
  ];
}

typedef $$ProductosTableTableCreateCompanionBuilder =
    ProductosTableCompanion Function({
      Value<int> id,
      Value<String?> foto,
      required String nombre,
      Value<int> cantidad,
      Value<double> precio,
    });
typedef $$ProductosTableTableUpdateCompanionBuilder =
    ProductosTableCompanion Function({
      Value<int> id,
      Value<String?> foto,
      Value<String> nombre,
      Value<int> cantidad,
      Value<double> precio,
    });

class $$ProductosTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProductosTableTable> {
  $$ProductosTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foto => $composableBuilder(
    column: $table.foto,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductosTableTable> {
  $$ProductosTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foto => $composableBuilder(
    column: $table.foto,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cantidad => $composableBuilder(
    column: $table.cantidad,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductosTableTable> {
  $$ProductosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foto =>
      $composableBuilder(column: $table.foto, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<int> get cantidad =>
      $composableBuilder(column: $table.cantidad, builder: (column) => column);

  GeneratedColumn<double> get precio =>
      $composableBuilder(column: $table.precio, builder: (column) => column);
}

class $$ProductosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductosTableTable,
          ProductosTableData,
          $$ProductosTableTableFilterComposer,
          $$ProductosTableTableOrderingComposer,
          $$ProductosTableTableAnnotationComposer,
          $$ProductosTableTableCreateCompanionBuilder,
          $$ProductosTableTableUpdateCompanionBuilder,
          (
            ProductosTableData,
            BaseReferences<
              _$AppDatabase,
              $ProductosTableTable,
              ProductosTableData
            >,
          ),
          ProductosTableData,
          PrefetchHooks Function()
        > {
  $$ProductosTableTableTableManager(
    _$AppDatabase db,
    $ProductosTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> foto = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<int> cantidad = const Value.absent(),
                Value<double> precio = const Value.absent(),
              }) => ProductosTableCompanion(
                id: id,
                foto: foto,
                nombre: nombre,
                cantidad: cantidad,
                precio: precio,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> foto = const Value.absent(),
                required String nombre,
                Value<int> cantidad = const Value.absent(),
                Value<double> precio = const Value.absent(),
              }) => ProductosTableCompanion.insert(
                id: id,
                foto: foto,
                nombre: nombre,
                cantidad: cantidad,
                precio: precio,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductosTableTable,
      ProductosTableData,
      $$ProductosTableTableFilterComposer,
      $$ProductosTableTableOrderingComposer,
      $$ProductosTableTableAnnotationComposer,
      $$ProductosTableTableCreateCompanionBuilder,
      $$ProductosTableTableUpdateCompanionBuilder,
      (
        ProductosTableData,
        BaseReferences<_$AppDatabase, $ProductosTableTable, ProductosTableData>,
      ),
      ProductosTableData,
      PrefetchHooks Function()
    >;
typedef $$ListasCompraTableTableCreateCompanionBuilder =
    ListasCompraTableCompanion Function({
      Value<int> id,
      required String nombre,
      Value<DateTime> fecha,
    });
typedef $$ListasCompraTableTableUpdateCompanionBuilder =
    ListasCompraTableCompanion Function({
      Value<int> id,
      Value<String> nombre,
      Value<DateTime> fecha,
    });

final class $$ListasCompraTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ListasCompraTableTable,
          ListasCompraTableData
        > {
  $$ListasCompraTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ItemsListaTableTable, List<ItemsListaTableData>>
  _itemsListaTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.itemsListaTable,
    aliasName: $_aliasNameGenerator(
      db.listasCompraTable.id,
      db.itemsListaTable.listaId,
    ),
  );

  $$ItemsListaTableTableProcessedTableManager get itemsListaTableRefs {
    final manager = $$ItemsListaTableTableTableManager(
      $_db,
      $_db.itemsListaTable,
    ).filter((f) => f.listaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _itemsListaTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ListasCompraTableTableFilterComposer
    extends Composer<_$AppDatabase, $ListasCompraTableTable> {
  $$ListasCompraTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> itemsListaTableRefs(
    Expression<bool> Function($$ItemsListaTableTableFilterComposer f) f,
  ) {
    final $$ItemsListaTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemsListaTable,
      getReferencedColumn: (t) => t.listaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemsListaTableTableFilterComposer(
            $db: $db,
            $table: $db.itemsListaTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ListasCompraTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ListasCompraTableTable> {
  $$ListasCompraTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get fecha => $composableBuilder(
    column: $table.fecha,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ListasCompraTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ListasCompraTableTable> {
  $$ListasCompraTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<DateTime> get fecha =>
      $composableBuilder(column: $table.fecha, builder: (column) => column);

  Expression<T> itemsListaTableRefs<T extends Object>(
    Expression<T> Function($$ItemsListaTableTableAnnotationComposer a) f,
  ) {
    final $$ItemsListaTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.itemsListaTable,
      getReferencedColumn: (t) => t.listaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ItemsListaTableTableAnnotationComposer(
            $db: $db,
            $table: $db.itemsListaTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ListasCompraTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ListasCompraTableTable,
          ListasCompraTableData,
          $$ListasCompraTableTableFilterComposer,
          $$ListasCompraTableTableOrderingComposer,
          $$ListasCompraTableTableAnnotationComposer,
          $$ListasCompraTableTableCreateCompanionBuilder,
          $$ListasCompraTableTableUpdateCompanionBuilder,
          (ListasCompraTableData, $$ListasCompraTableTableReferences),
          ListasCompraTableData,
          PrefetchHooks Function({bool itemsListaTableRefs})
        > {
  $$ListasCompraTableTableTableManager(
    _$AppDatabase db,
    $ListasCompraTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ListasCompraTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ListasCompraTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ListasCompraTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<DateTime> fecha = const Value.absent(),
              }) => ListasCompraTableCompanion(
                id: id,
                nombre: nombre,
                fecha: fecha,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nombre,
                Value<DateTime> fecha = const Value.absent(),
              }) => ListasCompraTableCompanion.insert(
                id: id,
                nombre: nombre,
                fecha: fecha,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ListasCompraTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemsListaTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (itemsListaTableRefs) db.itemsListaTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (itemsListaTableRefs)
                    await $_getPrefetchedData<
                      ListasCompraTableData,
                      $ListasCompraTableTable,
                      ItemsListaTableData
                    >(
                      currentTable: table,
                      referencedTable: $$ListasCompraTableTableReferences
                          ._itemsListaTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ListasCompraTableTableReferences(
                            db,
                            table,
                            p0,
                          ).itemsListaTableRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.listaId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ListasCompraTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ListasCompraTableTable,
      ListasCompraTableData,
      $$ListasCompraTableTableFilterComposer,
      $$ListasCompraTableTableOrderingComposer,
      $$ListasCompraTableTableAnnotationComposer,
      $$ListasCompraTableTableCreateCompanionBuilder,
      $$ListasCompraTableTableUpdateCompanionBuilder,
      (ListasCompraTableData, $$ListasCompraTableTableReferences),
      ListasCompraTableData,
      PrefetchHooks Function({bool itemsListaTableRefs})
    >;
typedef $$ItemsListaTableTableCreateCompanionBuilder =
    ItemsListaTableCompanion Function({
      Value<int> id,
      required int listaId,
      Value<int?> productoId,
      required String nombre,
      Value<double> precio,
      Value<String?> tienda,
      Value<bool> comprado,
    });
typedef $$ItemsListaTableTableUpdateCompanionBuilder =
    ItemsListaTableCompanion Function({
      Value<int> id,
      Value<int> listaId,
      Value<int?> productoId,
      Value<String> nombre,
      Value<double> precio,
      Value<String?> tienda,
      Value<bool> comprado,
    });

final class $$ItemsListaTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ItemsListaTableTable,
          ItemsListaTableData
        > {
  $$ItemsListaTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ListasCompraTableTable _listaIdTable(_$AppDatabase db) =>
      db.listasCompraTable.createAlias(
        $_aliasNameGenerator(
          db.itemsListaTable.listaId,
          db.listasCompraTable.id,
        ),
      );

  $$ListasCompraTableTableProcessedTableManager get listaId {
    final $_column = $_itemColumn<int>('lista_id')!;

    final manager = $$ListasCompraTableTableTableManager(
      $_db,
      $_db.listasCompraTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_listaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ItemsListaTableTableFilterComposer
    extends Composer<_$AppDatabase, $ItemsListaTableTable> {
  $$ItemsListaTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productoId => $composableBuilder(
    column: $table.productoId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tienda => $composableBuilder(
    column: $table.tienda,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get comprado => $composableBuilder(
    column: $table.comprado,
    builder: (column) => ColumnFilters(column),
  );

  $$ListasCompraTableTableFilterComposer get listaId {
    final $$ListasCompraTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listaId,
      referencedTable: $db.listasCompraTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListasCompraTableTableFilterComposer(
            $db: $db,
            $table: $db.listasCompraTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemsListaTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemsListaTableTable> {
  $$ItemsListaTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productoId => $composableBuilder(
    column: $table.productoId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nombre => $composableBuilder(
    column: $table.nombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get precio => $composableBuilder(
    column: $table.precio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tienda => $composableBuilder(
    column: $table.tienda,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get comprado => $composableBuilder(
    column: $table.comprado,
    builder: (column) => ColumnOrderings(column),
  );

  $$ListasCompraTableTableOrderingComposer get listaId {
    final $$ListasCompraTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.listaId,
      referencedTable: $db.listasCompraTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ListasCompraTableTableOrderingComposer(
            $db: $db,
            $table: $db.listasCompraTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ItemsListaTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemsListaTableTable> {
  $$ItemsListaTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get productoId => $composableBuilder(
    column: $table.productoId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nombre =>
      $composableBuilder(column: $table.nombre, builder: (column) => column);

  GeneratedColumn<double> get precio =>
      $composableBuilder(column: $table.precio, builder: (column) => column);

  GeneratedColumn<String> get tienda =>
      $composableBuilder(column: $table.tienda, builder: (column) => column);

  GeneratedColumn<bool> get comprado =>
      $composableBuilder(column: $table.comprado, builder: (column) => column);

  $$ListasCompraTableTableAnnotationComposer get listaId {
    final $$ListasCompraTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.listaId,
          referencedTable: $db.listasCompraTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ListasCompraTableTableAnnotationComposer(
                $db: $db,
                $table: $db.listasCompraTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ItemsListaTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemsListaTableTable,
          ItemsListaTableData,
          $$ItemsListaTableTableFilterComposer,
          $$ItemsListaTableTableOrderingComposer,
          $$ItemsListaTableTableAnnotationComposer,
          $$ItemsListaTableTableCreateCompanionBuilder,
          $$ItemsListaTableTableUpdateCompanionBuilder,
          (ItemsListaTableData, $$ItemsListaTableTableReferences),
          ItemsListaTableData,
          PrefetchHooks Function({bool listaId})
        > {
  $$ItemsListaTableTableTableManager(
    _$AppDatabase db,
    $ItemsListaTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemsListaTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemsListaTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemsListaTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> listaId = const Value.absent(),
                Value<int?> productoId = const Value.absent(),
                Value<String> nombre = const Value.absent(),
                Value<double> precio = const Value.absent(),
                Value<String?> tienda = const Value.absent(),
                Value<bool> comprado = const Value.absent(),
              }) => ItemsListaTableCompanion(
                id: id,
                listaId: listaId,
                productoId: productoId,
                nombre: nombre,
                precio: precio,
                tienda: tienda,
                comprado: comprado,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int listaId,
                Value<int?> productoId = const Value.absent(),
                required String nombre,
                Value<double> precio = const Value.absent(),
                Value<String?> tienda = const Value.absent(),
                Value<bool> comprado = const Value.absent(),
              }) => ItemsListaTableCompanion.insert(
                id: id,
                listaId: listaId,
                productoId: productoId,
                nombre: nombre,
                precio: precio,
                tienda: tienda,
                comprado: comprado,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ItemsListaTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({listaId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (listaId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.listaId,
                                referencedTable:
                                    $$ItemsListaTableTableReferences
                                        ._listaIdTable(db),
                                referencedColumn:
                                    $$ItemsListaTableTableReferences
                                        ._listaIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ItemsListaTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemsListaTableTable,
      ItemsListaTableData,
      $$ItemsListaTableTableFilterComposer,
      $$ItemsListaTableTableOrderingComposer,
      $$ItemsListaTableTableAnnotationComposer,
      $$ItemsListaTableTableCreateCompanionBuilder,
      $$ItemsListaTableTableUpdateCompanionBuilder,
      (ItemsListaTableData, $$ItemsListaTableTableReferences),
      ItemsListaTableData,
      PrefetchHooks Function({bool listaId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProductosTableTableTableManager get productosTable =>
      $$ProductosTableTableTableManager(_db, _db.productosTable);
  $$ListasCompraTableTableTableManager get listasCompraTable =>
      $$ListasCompraTableTableTableManager(_db, _db.listasCompraTable);
  $$ItemsListaTableTableTableManager get itemsListaTable =>
      $$ItemsListaTableTableTableManager(_db, _db.itemsListaTable);
}
