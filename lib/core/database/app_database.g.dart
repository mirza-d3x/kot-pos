// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CartRecordsTable extends CartRecords
    with TableInfo<$CartRecordsTable, CartRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CartRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _vatIdMeta = const VerificationMeta('vatId');
  @override
  late final GeneratedColumn<int> vatId = GeneratedColumn<int>(
    'vat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceFilsMeta = const VerificationMeta(
    'priceFils',
  );
  @override
  late final GeneratedColumn<int> priceFils = GeneratedColumn<int>(
    'price_fils',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vatPercentMeta = const VerificationMeta(
    'vatPercent',
  );
  @override
  late final GeneratedColumn<double> vatPercent = GeneratedColumn<double>(
    'vat_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    productId,
    vatId,
    name,
    priceFils,
    vatPercent,
    quantity,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cart_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CartRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('vat_id')) {
      context.handle(
        _vatIdMeta,
        vatId.isAcceptableOrUnknown(data['vat_id']!, _vatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vatIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price_fils')) {
      context.handle(
        _priceFilsMeta,
        priceFils.isAcceptableOrUnknown(data['price_fils']!, _priceFilsMeta),
      );
    } else if (isInserting) {
      context.missing(_priceFilsMeta);
    }
    if (data.containsKey('vat_percent')) {
      context.handle(
        _vatPercentMeta,
        vatPercent.isAcceptableOrUnknown(data['vat_percent']!, _vatPercentMeta),
      );
    } else if (isInserting) {
      context.missing(_vatPercentMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId};
  @override
  CartRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CartRecord(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      vatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vat_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      priceFils: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_fils'],
      )!,
      vatPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vat_percent'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $CartRecordsTable createAlias(String alias) {
    return $CartRecordsTable(attachedDatabase, alias);
  }
}

class CartRecord extends DataClass implements Insertable<CartRecord> {
  final int productId;
  final int vatId;
  final String name;
  final int priceFils;
  final double vatPercent;
  final int quantity;
  final int position;
  const CartRecord({
    required this.productId,
    required this.vatId,
    required this.name,
    required this.priceFils,
    required this.vatPercent,
    required this.quantity,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<int>(productId);
    map['vat_id'] = Variable<int>(vatId);
    map['name'] = Variable<String>(name);
    map['price_fils'] = Variable<int>(priceFils);
    map['vat_percent'] = Variable<double>(vatPercent);
    map['quantity'] = Variable<int>(quantity);
    map['position'] = Variable<int>(position);
    return map;
  }

  CartRecordsCompanion toCompanion(bool nullToAbsent) {
    return CartRecordsCompanion(
      productId: Value(productId),
      vatId: Value(vatId),
      name: Value(name),
      priceFils: Value(priceFils),
      vatPercent: Value(vatPercent),
      quantity: Value(quantity),
      position: Value(position),
    );
  }

  factory CartRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CartRecord(
      productId: serializer.fromJson<int>(json['productId']),
      vatId: serializer.fromJson<int>(json['vatId']),
      name: serializer.fromJson<String>(json['name']),
      priceFils: serializer.fromJson<int>(json['priceFils']),
      vatPercent: serializer.fromJson<double>(json['vatPercent']),
      quantity: serializer.fromJson<int>(json['quantity']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<int>(productId),
      'vatId': serializer.toJson<int>(vatId),
      'name': serializer.toJson<String>(name),
      'priceFils': serializer.toJson<int>(priceFils),
      'vatPercent': serializer.toJson<double>(vatPercent),
      'quantity': serializer.toJson<int>(quantity),
      'position': serializer.toJson<int>(position),
    };
  }

  CartRecord copyWith({
    int? productId,
    int? vatId,
    String? name,
    int? priceFils,
    double? vatPercent,
    int? quantity,
    int? position,
  }) => CartRecord(
    productId: productId ?? this.productId,
    vatId: vatId ?? this.vatId,
    name: name ?? this.name,
    priceFils: priceFils ?? this.priceFils,
    vatPercent: vatPercent ?? this.vatPercent,
    quantity: quantity ?? this.quantity,
    position: position ?? this.position,
  );
  CartRecord copyWithCompanion(CartRecordsCompanion data) {
    return CartRecord(
      productId: data.productId.present ? data.productId.value : this.productId,
      vatId: data.vatId.present ? data.vatId.value : this.vatId,
      name: data.name.present ? data.name.value : this.name,
      priceFils: data.priceFils.present ? data.priceFils.value : this.priceFils,
      vatPercent: data.vatPercent.present
          ? data.vatPercent.value
          : this.vatPercent,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CartRecord(')
          ..write('productId: $productId, ')
          ..write('vatId: $vatId, ')
          ..write('name: $name, ')
          ..write('priceFils: $priceFils, ')
          ..write('vatPercent: $vatPercent, ')
          ..write('quantity: $quantity, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    productId,
    vatId,
    name,
    priceFils,
    vatPercent,
    quantity,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CartRecord &&
          other.productId == this.productId &&
          other.vatId == this.vatId &&
          other.name == this.name &&
          other.priceFils == this.priceFils &&
          other.vatPercent == this.vatPercent &&
          other.quantity == this.quantity &&
          other.position == this.position);
}

class CartRecordsCompanion extends UpdateCompanion<CartRecord> {
  final Value<int> productId;
  final Value<int> vatId;
  final Value<String> name;
  final Value<int> priceFils;
  final Value<double> vatPercent;
  final Value<int> quantity;
  final Value<int> position;
  const CartRecordsCompanion({
    this.productId = const Value.absent(),
    this.vatId = const Value.absent(),
    this.name = const Value.absent(),
    this.priceFils = const Value.absent(),
    this.vatPercent = const Value.absent(),
    this.quantity = const Value.absent(),
    this.position = const Value.absent(),
  });
  CartRecordsCompanion.insert({
    this.productId = const Value.absent(),
    required int vatId,
    required String name,
    required int priceFils,
    required double vatPercent,
    required int quantity,
    required int position,
  }) : vatId = Value(vatId),
       name = Value(name),
       priceFils = Value(priceFils),
       vatPercent = Value(vatPercent),
       quantity = Value(quantity),
       position = Value(position);
  static Insertable<CartRecord> custom({
    Expression<int>? productId,
    Expression<int>? vatId,
    Expression<String>? name,
    Expression<int>? priceFils,
    Expression<double>? vatPercent,
    Expression<int>? quantity,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (vatId != null) 'vat_id': vatId,
      if (name != null) 'name': name,
      if (priceFils != null) 'price_fils': priceFils,
      if (vatPercent != null) 'vat_percent': vatPercent,
      if (quantity != null) 'quantity': quantity,
      if (position != null) 'position': position,
    });
  }

  CartRecordsCompanion copyWith({
    Value<int>? productId,
    Value<int>? vatId,
    Value<String>? name,
    Value<int>? priceFils,
    Value<double>? vatPercent,
    Value<int>? quantity,
    Value<int>? position,
  }) {
    return CartRecordsCompanion(
      productId: productId ?? this.productId,
      vatId: vatId ?? this.vatId,
      name: name ?? this.name,
      priceFils: priceFils ?? this.priceFils,
      vatPercent: vatPercent ?? this.vatPercent,
      quantity: quantity ?? this.quantity,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (vatId.present) {
      map['vat_id'] = Variable<int>(vatId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (priceFils.present) {
      map['price_fils'] = Variable<int>(priceFils.value);
    }
    if (vatPercent.present) {
      map['vat_percent'] = Variable<double>(vatPercent.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CartRecordsCompanion(')
          ..write('productId: $productId, ')
          ..write('vatId: $vatId, ')
          ..write('name: $name, ')
          ..write('priceFils: $priceFils, ')
          ..write('vatPercent: $vatPercent, ')
          ..write('quantity: $quantity, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $CategoryRecordsTable extends CategoryRecords
    with TableInfo<$CategoryRecordsTable, CategoryRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoryRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arabicNameMeta = const VerificationMeta(
    'arabicName',
  );
  @override
  late final GeneratedColumn<String> arabicName = GeneratedColumn<String>(
    'arabic_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorCodeMeta = const VerificationMeta(
    'colorCode',
  );
  @override
  late final GeneratedColumn<String> colorCode = GeneratedColumn<String>(
    'color_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    categoryId,
    name,
    arabicName,
    colorCode,
    imageUrl,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'category_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('arabic_name')) {
      context.handle(
        _arabicNameMeta,
        arabicName.isAcceptableOrUnknown(data['arabic_name']!, _arabicNameMeta),
      );
    } else if (isInserting) {
      context.missing(_arabicNameMeta);
    }
    if (data.containsKey('color_code')) {
      context.handle(
        _colorCodeMeta,
        colorCode.isAcceptableOrUnknown(data['color_code']!, _colorCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_colorCodeMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {categoryId};
  @override
  CategoryRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRecord(
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      arabicName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_name'],
      )!,
      colorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_code'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $CategoryRecordsTable createAlias(String alias) {
    return $CategoryRecordsTable(attachedDatabase, alias);
  }
}

class CategoryRecord extends DataClass implements Insertable<CategoryRecord> {
  final int categoryId;
  final String name;
  final String arabicName;
  final String colorCode;
  final String? imageUrl;
  final int position;
  const CategoryRecord({
    required this.categoryId,
    required this.name,
    required this.arabicName,
    required this.colorCode,
    this.imageUrl,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['category_id'] = Variable<int>(categoryId);
    map['name'] = Variable<String>(name);
    map['arabic_name'] = Variable<String>(arabicName);
    map['color_code'] = Variable<String>(colorCode);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['position'] = Variable<int>(position);
    return map;
  }

  CategoryRecordsCompanion toCompanion(bool nullToAbsent) {
    return CategoryRecordsCompanion(
      categoryId: Value(categoryId),
      name: Value(name),
      arabicName: Value(arabicName),
      colorCode: Value(colorCode),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      position: Value(position),
    );
  }

  factory CategoryRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRecord(
      categoryId: serializer.fromJson<int>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      arabicName: serializer.fromJson<String>(json['arabicName']),
      colorCode: serializer.fromJson<String>(json['colorCode']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'categoryId': serializer.toJson<int>(categoryId),
      'name': serializer.toJson<String>(name),
      'arabicName': serializer.toJson<String>(arabicName),
      'colorCode': serializer.toJson<String>(colorCode),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'position': serializer.toJson<int>(position),
    };
  }

  CategoryRecord copyWith({
    int? categoryId,
    String? name,
    String? arabicName,
    String? colorCode,
    Value<String?> imageUrl = const Value.absent(),
    int? position,
  }) => CategoryRecord(
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    arabicName: arabicName ?? this.arabicName,
    colorCode: colorCode ?? this.colorCode,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    position: position ?? this.position,
  );
  CategoryRecord copyWithCompanion(CategoryRecordsCompanion data) {
    return CategoryRecord(
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      arabicName: data.arabicName.present
          ? data.arabicName.value
          : this.arabicName,
      colorCode: data.colorCode.present ? data.colorCode.value : this.colorCode,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRecord(')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('arabicName: $arabicName, ')
          ..write('colorCode: $colorCode, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(categoryId, name, arabicName, colorCode, imageUrl, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRecord &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.arabicName == this.arabicName &&
          other.colorCode == this.colorCode &&
          other.imageUrl == this.imageUrl &&
          other.position == this.position);
}

class CategoryRecordsCompanion extends UpdateCompanion<CategoryRecord> {
  final Value<int> categoryId;
  final Value<String> name;
  final Value<String> arabicName;
  final Value<String> colorCode;
  final Value<String?> imageUrl;
  final Value<int> position;
  const CategoryRecordsCompanion({
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.arabicName = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.position = const Value.absent(),
  });
  CategoryRecordsCompanion.insert({
    this.categoryId = const Value.absent(),
    required String name,
    required String arabicName,
    required String colorCode,
    this.imageUrl = const Value.absent(),
    required int position,
  }) : name = Value(name),
       arabicName = Value(arabicName),
       colorCode = Value(colorCode),
       position = Value(position);
  static Insertable<CategoryRecord> custom({
    Expression<int>? categoryId,
    Expression<String>? name,
    Expression<String>? arabicName,
    Expression<String>? colorCode,
    Expression<String>? imageUrl,
    Expression<int>? position,
  }) {
    return RawValuesInsertable({
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (arabicName != null) 'arabic_name': arabicName,
      if (colorCode != null) 'color_code': colorCode,
      if (imageUrl != null) 'image_url': imageUrl,
      if (position != null) 'position': position,
    });
  }

  CategoryRecordsCompanion copyWith({
    Value<int>? categoryId,
    Value<String>? name,
    Value<String>? arabicName,
    Value<String>? colorCode,
    Value<String?>? imageUrl,
    Value<int>? position,
  }) {
    return CategoryRecordsCompanion(
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      arabicName: arabicName ?? this.arabicName,
      colorCode: colorCode ?? this.colorCode,
      imageUrl: imageUrl ?? this.imageUrl,
      position: position ?? this.position,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (arabicName.present) {
      map['arabic_name'] = Variable<String>(arabicName.value);
    }
    if (colorCode.present) {
      map['color_code'] = Variable<String>(colorCode.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRecordsCompanion(')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('arabicName: $arabicName, ')
          ..write('colorCode: $colorCode, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }
}

class $PrinterPreferencesTable extends PrinterPreferences
    with TableInfo<$PrinterPreferencesTable, PrinterPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrinterPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  @override
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviceNameMeta = const VerificationMeta(
    'deviceName',
  );
  @override
  late final GeneratedColumn<String> deviceName = GeneratedColumn<String>(
    'device_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paperWidthMeta = const VerificationMeta(
    'paperWidth',
  );
  @override
  late final GeneratedColumn<String> paperWidth = GeneratedColumn<String>(
    'paper_width',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _allowsAutomaticChoiceMeta =
      const VerificationMeta('allowsAutomaticChoice');
  @override
  late final GeneratedColumn<bool> allowsAutomaticChoice =
      GeneratedColumn<bool>(
        'allows_automatic_choice',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("allows_automatic_choice" IN (0, 1))',
        ),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    deviceId,
    deviceName,
    paperWidth,
    allowsAutomaticChoice,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'printer_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrinterPreference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    }
    if (data.containsKey('device_name')) {
      context.handle(
        _deviceNameMeta,
        deviceName.isAcceptableOrUnknown(data['device_name']!, _deviceNameMeta),
      );
    }
    if (data.containsKey('paper_width')) {
      context.handle(
        _paperWidthMeta,
        paperWidth.isAcceptableOrUnknown(data['paper_width']!, _paperWidthMeta),
      );
    } else if (isInserting) {
      context.missing(_paperWidthMeta);
    }
    if (data.containsKey('allows_automatic_choice')) {
      context.handle(
        _allowsAutomaticChoiceMeta,
        allowsAutomaticChoice.isAcceptableOrUnknown(
          data['allows_automatic_choice']!,
          _allowsAutomaticChoiceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_allowsAutomaticChoiceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrinterPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrinterPreference(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      ),
      deviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_name'],
      ),
      paperWidth: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paper_width'],
      )!,
      allowsAutomaticChoice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allows_automatic_choice'],
      )!,
    );
  }

  @override
  $PrinterPreferencesTable createAlias(String alias) {
    return $PrinterPreferencesTable(attachedDatabase, alias);
  }
}

class PrinterPreference extends DataClass
    implements Insertable<PrinterPreference> {
  final int id;
  final String? deviceId;
  final String? deviceName;
  final String paperWidth;
  final bool allowsAutomaticChoice;
  const PrinterPreference({
    required this.id,
    this.deviceId,
    this.deviceName,
    required this.paperWidth,
    required this.allowsAutomaticChoice,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || deviceId != null) {
      map['device_id'] = Variable<String>(deviceId);
    }
    if (!nullToAbsent || deviceName != null) {
      map['device_name'] = Variable<String>(deviceName);
    }
    map['paper_width'] = Variable<String>(paperWidth);
    map['allows_automatic_choice'] = Variable<bool>(allowsAutomaticChoice);
    return map;
  }

  PrinterPreferencesCompanion toCompanion(bool nullToAbsent) {
    return PrinterPreferencesCompanion(
      id: Value(id),
      deviceId: deviceId == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceId),
      deviceName: deviceName == null && nullToAbsent
          ? const Value.absent()
          : Value(deviceName),
      paperWidth: Value(paperWidth),
      allowsAutomaticChoice: Value(allowsAutomaticChoice),
    );
  }

  factory PrinterPreference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrinterPreference(
      id: serializer.fromJson<int>(json['id']),
      deviceId: serializer.fromJson<String?>(json['deviceId']),
      deviceName: serializer.fromJson<String?>(json['deviceName']),
      paperWidth: serializer.fromJson<String>(json['paperWidth']),
      allowsAutomaticChoice: serializer.fromJson<bool>(
        json['allowsAutomaticChoice'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'deviceId': serializer.toJson<String?>(deviceId),
      'deviceName': serializer.toJson<String?>(deviceName),
      'paperWidth': serializer.toJson<String>(paperWidth),
      'allowsAutomaticChoice': serializer.toJson<bool>(allowsAutomaticChoice),
    };
  }

  PrinterPreference copyWith({
    int? id,
    Value<String?> deviceId = const Value.absent(),
    Value<String?> deviceName = const Value.absent(),
    String? paperWidth,
    bool? allowsAutomaticChoice,
  }) => PrinterPreference(
    id: id ?? this.id,
    deviceId: deviceId.present ? deviceId.value : this.deviceId,
    deviceName: deviceName.present ? deviceName.value : this.deviceName,
    paperWidth: paperWidth ?? this.paperWidth,
    allowsAutomaticChoice: allowsAutomaticChoice ?? this.allowsAutomaticChoice,
  );
  PrinterPreference copyWithCompanion(PrinterPreferencesCompanion data) {
    return PrinterPreference(
      id: data.id.present ? data.id.value : this.id,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      deviceName: data.deviceName.present
          ? data.deviceName.value
          : this.deviceName,
      paperWidth: data.paperWidth.present
          ? data.paperWidth.value
          : this.paperWidth,
      allowsAutomaticChoice: data.allowsAutomaticChoice.present
          ? data.allowsAutomaticChoice.value
          : this.allowsAutomaticChoice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrinterPreference(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('deviceName: $deviceName, ')
          ..write('paperWidth: $paperWidth, ')
          ..write('allowsAutomaticChoice: $allowsAutomaticChoice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, deviceId, deviceName, paperWidth, allowsAutomaticChoice);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrinterPreference &&
          other.id == this.id &&
          other.deviceId == this.deviceId &&
          other.deviceName == this.deviceName &&
          other.paperWidth == this.paperWidth &&
          other.allowsAutomaticChoice == this.allowsAutomaticChoice);
}

class PrinterPreferencesCompanion extends UpdateCompanion<PrinterPreference> {
  final Value<int> id;
  final Value<String?> deviceId;
  final Value<String?> deviceName;
  final Value<String> paperWidth;
  final Value<bool> allowsAutomaticChoice;
  const PrinterPreferencesCompanion({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.deviceName = const Value.absent(),
    this.paperWidth = const Value.absent(),
    this.allowsAutomaticChoice = const Value.absent(),
  });
  PrinterPreferencesCompanion.insert({
    this.id = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.deviceName = const Value.absent(),
    required String paperWidth,
    required bool allowsAutomaticChoice,
  }) : paperWidth = Value(paperWidth),
       allowsAutomaticChoice = Value(allowsAutomaticChoice);
  static Insertable<PrinterPreference> custom({
    Expression<int>? id,
    Expression<String>? deviceId,
    Expression<String>? deviceName,
    Expression<String>? paperWidth,
    Expression<bool>? allowsAutomaticChoice,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (deviceId != null) 'device_id': deviceId,
      if (deviceName != null) 'device_name': deviceName,
      if (paperWidth != null) 'paper_width': paperWidth,
      if (allowsAutomaticChoice != null)
        'allows_automatic_choice': allowsAutomaticChoice,
    });
  }

  PrinterPreferencesCompanion copyWith({
    Value<int>? id,
    Value<String?>? deviceId,
    Value<String?>? deviceName,
    Value<String>? paperWidth,
    Value<bool>? allowsAutomaticChoice,
  }) {
    return PrinterPreferencesCompanion(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      deviceName: deviceName ?? this.deviceName,
      paperWidth: paperWidth ?? this.paperWidth,
      allowsAutomaticChoice:
          allowsAutomaticChoice ?? this.allowsAutomaticChoice,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (deviceName.present) {
      map['device_name'] = Variable<String>(deviceName.value);
    }
    if (paperWidth.present) {
      map['paper_width'] = Variable<String>(paperWidth.value);
    }
    if (allowsAutomaticChoice.present) {
      map['allows_automatic_choice'] = Variable<bool>(
        allowsAutomaticChoice.value,
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrinterPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('deviceId: $deviceId, ')
          ..write('deviceName: $deviceName, ')
          ..write('paperWidth: $paperWidth, ')
          ..write('allowsAutomaticChoice: $allowsAutomaticChoice')
          ..write(')'))
        .toString();
  }
}

class $ProductRecordsTable extends ProductRecords
    with TableInfo<$ProductRecordsTable, ProductRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arabicNameMeta = const VerificationMeta(
    'arabicName',
  );
  @override
  late final GeneratedColumn<String> arabicName = GeneratedColumn<String>(
    'arabic_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorCodeMeta = const VerificationMeta(
    'colorCode',
  );
  @override
  late final GeneratedColumn<String> colorCode = GeneratedColumn<String>(
    'color_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceFilsMeta = const VerificationMeta(
    'priceFils',
  );
  @override
  late final GeneratedColumn<int> priceFils = GeneratedColumn<int>(
    'price_fils',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vatIdMeta = const VerificationMeta('vatId');
  @override
  late final GeneratedColumn<int> vatId = GeneratedColumn<int>(
    'vat_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _vatPercentMeta = const VerificationMeta(
    'vatPercent',
  );
  @override
  late final GeneratedColumn<double> vatPercent = GeneratedColumn<double>(
    'vat_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isLockedMeta = const VerificationMeta(
    'isLocked',
  );
  @override
  late final GeneratedColumn<bool> isLocked = GeneratedColumn<bool>(
    'is_locked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_locked" IN (0, 1))',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    categoryId,
    productId,
    name,
    arabicName,
    colorCode,
    imageUrl,
    priceFils,
    vatId,
    vatPercent,
    isLocked,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('arabic_name')) {
      context.handle(
        _arabicNameMeta,
        arabicName.isAcceptableOrUnknown(data['arabic_name']!, _arabicNameMeta),
      );
    } else if (isInserting) {
      context.missing(_arabicNameMeta);
    }
    if (data.containsKey('color_code')) {
      context.handle(
        _colorCodeMeta,
        colorCode.isAcceptableOrUnknown(data['color_code']!, _colorCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_colorCodeMeta);
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('price_fils')) {
      context.handle(
        _priceFilsMeta,
        priceFils.isAcceptableOrUnknown(data['price_fils']!, _priceFilsMeta),
      );
    } else if (isInserting) {
      context.missing(_priceFilsMeta);
    }
    if (data.containsKey('vat_id')) {
      context.handle(
        _vatIdMeta,
        vatId.isAcceptableOrUnknown(data['vat_id']!, _vatIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vatIdMeta);
    }
    if (data.containsKey('vat_percent')) {
      context.handle(
        _vatPercentMeta,
        vatPercent.isAcceptableOrUnknown(data['vat_percent']!, _vatPercentMeta),
      );
    } else if (isInserting) {
      context.missing(_vatPercentMeta);
    }
    if (data.containsKey('is_locked')) {
      context.handle(
        _isLockedMeta,
        isLocked.isAcceptableOrUnknown(data['is_locked']!, _isLockedMeta),
      );
    } else if (isInserting) {
      context.missing(_isLockedMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {categoryId, productId};
  @override
  ProductRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductRecord(
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      arabicName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_name'],
      )!,
      colorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color_code'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      ),
      priceFils: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_fils'],
      )!,
      vatId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vat_id'],
      )!,
      vatPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vat_percent'],
      )!,
      isLocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_locked'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $ProductRecordsTable createAlias(String alias) {
    return $ProductRecordsTable(attachedDatabase, alias);
  }
}

class ProductRecord extends DataClass implements Insertable<ProductRecord> {
  final int categoryId;
  final int productId;
  final String name;
  final String arabicName;
  final String colorCode;
  final String? imageUrl;
  final int priceFils;
  final int vatId;
  final double vatPercent;
  final bool isLocked;
  final int position;
  const ProductRecord({
    required this.categoryId,
    required this.productId,
    required this.name,
    required this.arabicName,
    required this.colorCode,
    this.imageUrl,
    required this.priceFils,
    required this.vatId,
    required this.vatPercent,
    required this.isLocked,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['category_id'] = Variable<int>(categoryId);
    map['product_id'] = Variable<int>(productId);
    map['name'] = Variable<String>(name);
    map['arabic_name'] = Variable<String>(arabicName);
    map['color_code'] = Variable<String>(colorCode);
    if (!nullToAbsent || imageUrl != null) {
      map['image_url'] = Variable<String>(imageUrl);
    }
    map['price_fils'] = Variable<int>(priceFils);
    map['vat_id'] = Variable<int>(vatId);
    map['vat_percent'] = Variable<double>(vatPercent);
    map['is_locked'] = Variable<bool>(isLocked);
    map['position'] = Variable<int>(position);
    return map;
  }

  ProductRecordsCompanion toCompanion(bool nullToAbsent) {
    return ProductRecordsCompanion(
      categoryId: Value(categoryId),
      productId: Value(productId),
      name: Value(name),
      arabicName: Value(arabicName),
      colorCode: Value(colorCode),
      imageUrl: imageUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(imageUrl),
      priceFils: Value(priceFils),
      vatId: Value(vatId),
      vatPercent: Value(vatPercent),
      isLocked: Value(isLocked),
      position: Value(position),
    );
  }

  factory ProductRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductRecord(
      categoryId: serializer.fromJson<int>(json['categoryId']),
      productId: serializer.fromJson<int>(json['productId']),
      name: serializer.fromJson<String>(json['name']),
      arabicName: serializer.fromJson<String>(json['arabicName']),
      colorCode: serializer.fromJson<String>(json['colorCode']),
      imageUrl: serializer.fromJson<String?>(json['imageUrl']),
      priceFils: serializer.fromJson<int>(json['priceFils']),
      vatId: serializer.fromJson<int>(json['vatId']),
      vatPercent: serializer.fromJson<double>(json['vatPercent']),
      isLocked: serializer.fromJson<bool>(json['isLocked']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'categoryId': serializer.toJson<int>(categoryId),
      'productId': serializer.toJson<int>(productId),
      'name': serializer.toJson<String>(name),
      'arabicName': serializer.toJson<String>(arabicName),
      'colorCode': serializer.toJson<String>(colorCode),
      'imageUrl': serializer.toJson<String?>(imageUrl),
      'priceFils': serializer.toJson<int>(priceFils),
      'vatId': serializer.toJson<int>(vatId),
      'vatPercent': serializer.toJson<double>(vatPercent),
      'isLocked': serializer.toJson<bool>(isLocked),
      'position': serializer.toJson<int>(position),
    };
  }

  ProductRecord copyWith({
    int? categoryId,
    int? productId,
    String? name,
    String? arabicName,
    String? colorCode,
    Value<String?> imageUrl = const Value.absent(),
    int? priceFils,
    int? vatId,
    double? vatPercent,
    bool? isLocked,
    int? position,
  }) => ProductRecord(
    categoryId: categoryId ?? this.categoryId,
    productId: productId ?? this.productId,
    name: name ?? this.name,
    arabicName: arabicName ?? this.arabicName,
    colorCode: colorCode ?? this.colorCode,
    imageUrl: imageUrl.present ? imageUrl.value : this.imageUrl,
    priceFils: priceFils ?? this.priceFils,
    vatId: vatId ?? this.vatId,
    vatPercent: vatPercent ?? this.vatPercent,
    isLocked: isLocked ?? this.isLocked,
    position: position ?? this.position,
  );
  ProductRecord copyWithCompanion(ProductRecordsCompanion data) {
    return ProductRecord(
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      productId: data.productId.present ? data.productId.value : this.productId,
      name: data.name.present ? data.name.value : this.name,
      arabicName: data.arabicName.present
          ? data.arabicName.value
          : this.arabicName,
      colorCode: data.colorCode.present ? data.colorCode.value : this.colorCode,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      priceFils: data.priceFils.present ? data.priceFils.value : this.priceFils,
      vatId: data.vatId.present ? data.vatId.value : this.vatId,
      vatPercent: data.vatPercent.present
          ? data.vatPercent.value
          : this.vatPercent,
      isLocked: data.isLocked.present ? data.isLocked.value : this.isLocked,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductRecord(')
          ..write('categoryId: $categoryId, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('arabicName: $arabicName, ')
          ..write('colorCode: $colorCode, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('priceFils: $priceFils, ')
          ..write('vatId: $vatId, ')
          ..write('vatPercent: $vatPercent, ')
          ..write('isLocked: $isLocked, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    categoryId,
    productId,
    name,
    arabicName,
    colorCode,
    imageUrl,
    priceFils,
    vatId,
    vatPercent,
    isLocked,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductRecord &&
          other.categoryId == this.categoryId &&
          other.productId == this.productId &&
          other.name == this.name &&
          other.arabicName == this.arabicName &&
          other.colorCode == this.colorCode &&
          other.imageUrl == this.imageUrl &&
          other.priceFils == this.priceFils &&
          other.vatId == this.vatId &&
          other.vatPercent == this.vatPercent &&
          other.isLocked == this.isLocked &&
          other.position == this.position);
}

class ProductRecordsCompanion extends UpdateCompanion<ProductRecord> {
  final Value<int> categoryId;
  final Value<int> productId;
  final Value<String> name;
  final Value<String> arabicName;
  final Value<String> colorCode;
  final Value<String?> imageUrl;
  final Value<int> priceFils;
  final Value<int> vatId;
  final Value<double> vatPercent;
  final Value<bool> isLocked;
  final Value<int> position;
  final Value<int> rowid;
  const ProductRecordsCompanion({
    this.categoryId = const Value.absent(),
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.arabicName = const Value.absent(),
    this.colorCode = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.priceFils = const Value.absent(),
    this.vatId = const Value.absent(),
    this.vatPercent = const Value.absent(),
    this.isLocked = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductRecordsCompanion.insert({
    required int categoryId,
    required int productId,
    required String name,
    required String arabicName,
    required String colorCode,
    this.imageUrl = const Value.absent(),
    required int priceFils,
    required int vatId,
    required double vatPercent,
    required bool isLocked,
    required int position,
    this.rowid = const Value.absent(),
  }) : categoryId = Value(categoryId),
       productId = Value(productId),
       name = Value(name),
       arabicName = Value(arabicName),
       colorCode = Value(colorCode),
       priceFils = Value(priceFils),
       vatId = Value(vatId),
       vatPercent = Value(vatPercent),
       isLocked = Value(isLocked),
       position = Value(position);
  static Insertable<ProductRecord> custom({
    Expression<int>? categoryId,
    Expression<int>? productId,
    Expression<String>? name,
    Expression<String>? arabicName,
    Expression<String>? colorCode,
    Expression<String>? imageUrl,
    Expression<int>? priceFils,
    Expression<int>? vatId,
    Expression<double>? vatPercent,
    Expression<bool>? isLocked,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (categoryId != null) 'category_id': categoryId,
      if (productId != null) 'product_id': productId,
      if (name != null) 'name': name,
      if (arabicName != null) 'arabic_name': arabicName,
      if (colorCode != null) 'color_code': colorCode,
      if (imageUrl != null) 'image_url': imageUrl,
      if (priceFils != null) 'price_fils': priceFils,
      if (vatId != null) 'vat_id': vatId,
      if (vatPercent != null) 'vat_percent': vatPercent,
      if (isLocked != null) 'is_locked': isLocked,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductRecordsCompanion copyWith({
    Value<int>? categoryId,
    Value<int>? productId,
    Value<String>? name,
    Value<String>? arabicName,
    Value<String>? colorCode,
    Value<String?>? imageUrl,
    Value<int>? priceFils,
    Value<int>? vatId,
    Value<double>? vatPercent,
    Value<bool>? isLocked,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return ProductRecordsCompanion(
      categoryId: categoryId ?? this.categoryId,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      arabicName: arabicName ?? this.arabicName,
      colorCode: colorCode ?? this.colorCode,
      imageUrl: imageUrl ?? this.imageUrl,
      priceFils: priceFils ?? this.priceFils,
      vatId: vatId ?? this.vatId,
      vatPercent: vatPercent ?? this.vatPercent,
      isLocked: isLocked ?? this.isLocked,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (arabicName.present) {
      map['arabic_name'] = Variable<String>(arabicName.value);
    }
    if (colorCode.present) {
      map['color_code'] = Variable<String>(colorCode.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (priceFils.present) {
      map['price_fils'] = Variable<int>(priceFils.value);
    }
    if (vatId.present) {
      map['vat_id'] = Variable<int>(vatId.value);
    }
    if (vatPercent.present) {
      map['vat_percent'] = Variable<double>(vatPercent.value);
    }
    if (isLocked.present) {
      map['is_locked'] = Variable<bool>(isLocked.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductRecordsCompanion(')
          ..write('categoryId: $categoryId, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('arabicName: $arabicName, ')
          ..write('colorCode: $colorCode, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('priceFils: $priceFils, ')
          ..write('vatId: $vatId, ')
          ..write('vatPercent: $vatPercent, ')
          ..write('isLocked: $isLocked, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStampsTable extends SyncStamps
    with TableInfo<$SyncStampsTable, SyncStamp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStampsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, syncedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_stamps';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStamp> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_syncedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  SyncStamp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStamp(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      )!,
    );
  }

  @override
  $SyncStampsTable createAlias(String alias) {
    return $SyncStampsTable(attachedDatabase, alias);
  }
}

class SyncStamp extends DataClass implements Insertable<SyncStamp> {
  final String key;
  final DateTime syncedAt;
  const SyncStamp({required this.key, required this.syncedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['synced_at'] = Variable<DateTime>(syncedAt);
    return map;
  }

  SyncStampsCompanion toCompanion(bool nullToAbsent) {
    return SyncStampsCompanion(key: Value(key), syncedAt: Value(syncedAt));
  }

  factory SyncStamp.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStamp(
      key: serializer.fromJson<String>(json['key']),
      syncedAt: serializer.fromJson<DateTime>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'syncedAt': serializer.toJson<DateTime>(syncedAt),
    };
  }

  SyncStamp copyWith({String? key, DateTime? syncedAt}) =>
      SyncStamp(key: key ?? this.key, syncedAt: syncedAt ?? this.syncedAt);
  SyncStamp copyWithCompanion(SyncStampsCompanion data) {
    return SyncStamp(
      key: data.key.present ? data.key.value : this.key,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStamp(')
          ..write('key: $key, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, syncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStamp &&
          other.key == this.key &&
          other.syncedAt == this.syncedAt);
}

class SyncStampsCompanion extends UpdateCompanion<SyncStamp> {
  final Value<String> key;
  final Value<DateTime> syncedAt;
  final Value<int> rowid;
  const SyncStampsCompanion({
    this.key = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncStampsCompanion.insert({
    required String key,
    required DateTime syncedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       syncedAt = Value(syncedAt);
  static Insertable<SyncStamp> custom({
    Expression<String>? key,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncStampsCompanion copyWith({
    Value<String>? key,
    Value<DateTime>? syncedAt,
    Value<int>? rowid,
  }) {
    return SyncStampsCompanion(
      key: key ?? this.key,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStampsCompanion(')
          ..write('key: $key, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CartRecordsTable cartRecords = $CartRecordsTable(this);
  late final $CategoryRecordsTable categoryRecords = $CategoryRecordsTable(
    this,
  );
  late final $PrinterPreferencesTable printerPreferences =
      $PrinterPreferencesTable(this);
  late final $ProductRecordsTable productRecords = $ProductRecordsTable(this);
  late final $SyncStampsTable syncStamps = $SyncStampsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    cartRecords,
    categoryRecords,
    printerPreferences,
    productRecords,
    syncStamps,
  ];
}

typedef $$CartRecordsTableCreateCompanionBuilder =
    CartRecordsCompanion Function({
      Value<int> productId,
      required int vatId,
      required String name,
      required int priceFils,
      required double vatPercent,
      required int quantity,
      required int position,
    });
typedef $$CartRecordsTableUpdateCompanionBuilder =
    CartRecordsCompanion Function({
      Value<int> productId,
      Value<int> vatId,
      Value<String> name,
      Value<int> priceFils,
      Value<double> vatPercent,
      Value<int> quantity,
      Value<int> position,
    });

class $$CartRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CartRecordsTable> {
  $$CartRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vatId => $composableBuilder(
    column: $table.vatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceFils => $composableBuilder(
    column: $table.priceFils,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vatPercent => $composableBuilder(
    column: $table.vatPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CartRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CartRecordsTable> {
  $$CartRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vatId => $composableBuilder(
    column: $table.vatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceFils => $composableBuilder(
    column: $table.priceFils,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vatPercent => $composableBuilder(
    column: $table.vatPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CartRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CartRecordsTable> {
  $$CartRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<int> get vatId =>
      $composableBuilder(column: $table.vatId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get priceFils =>
      $composableBuilder(column: $table.priceFils, builder: (column) => column);

  GeneratedColumn<double> get vatPercent => $composableBuilder(
    column: $table.vatPercent,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$CartRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CartRecordsTable,
          CartRecord,
          $$CartRecordsTableFilterComposer,
          $$CartRecordsTableOrderingComposer,
          $$CartRecordsTableAnnotationComposer,
          $$CartRecordsTableCreateCompanionBuilder,
          $$CartRecordsTableUpdateCompanionBuilder,
          (
            CartRecord,
            BaseReferences<_$AppDatabase, $CartRecordsTable, CartRecord>,
          ),
          CartRecord,
          PrefetchHooks Function()
        > {
  $$CartRecordsTableTableManager(_$AppDatabase db, $CartRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CartRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CartRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CartRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<int> vatId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> priceFils = const Value.absent(),
                Value<double> vatPercent = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => CartRecordsCompanion(
                productId: productId,
                vatId: vatId,
                name: name,
                priceFils: priceFils,
                vatPercent: vatPercent,
                quantity: quantity,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                required int vatId,
                required String name,
                required int priceFils,
                required double vatPercent,
                required int quantity,
                required int position,
              }) => CartRecordsCompanion.insert(
                productId: productId,
                vatId: vatId,
                name: name,
                priceFils: priceFils,
                vatPercent: vatPercent,
                quantity: quantity,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CartRecordsTable, CartRecord>(table),
                  BaseReferences<_$AppDatabase, $CartRecordsTable, CartRecord>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CartRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CartRecordsTable,
      CartRecord,
      $$CartRecordsTableFilterComposer,
      $$CartRecordsTableOrderingComposer,
      $$CartRecordsTableAnnotationComposer,
      $$CartRecordsTableCreateCompanionBuilder,
      $$CartRecordsTableUpdateCompanionBuilder,
      (
        CartRecord,
        BaseReferences<_$AppDatabase, $CartRecordsTable, CartRecord>,
      ),
      CartRecord,
      PrefetchHooks Function()
    >;
typedef $$CategoryRecordsTableCreateCompanionBuilder =
    CategoryRecordsCompanion Function({
      Value<int> categoryId,
      required String name,
      required String arabicName,
      required String colorCode,
      Value<String?> imageUrl,
      required int position,
    });
typedef $$CategoryRecordsTableUpdateCompanionBuilder =
    CategoryRecordsCompanion Function({
      Value<int> categoryId,
      Value<String> name,
      Value<String> arabicName,
      Value<String> colorCode,
      Value<String?> imageUrl,
      Value<int> position,
    });

class $$CategoryRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $CategoryRecordsTable> {
  $$CategoryRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arabicName => $composableBuilder(
    column: $table.arabicName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CategoryRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoryRecordsTable> {
  $$CategoryRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arabicName => $composableBuilder(
    column: $table.arabicName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoryRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoryRecordsTable> {
  $$CategoryRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get arabicName => $composableBuilder(
    column: $table.arabicName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorCode =>
      $composableBuilder(column: $table.colorCode, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$CategoryRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoryRecordsTable,
          CategoryRecord,
          $$CategoryRecordsTableFilterComposer,
          $$CategoryRecordsTableOrderingComposer,
          $$CategoryRecordsTableAnnotationComposer,
          $$CategoryRecordsTableCreateCompanionBuilder,
          $$CategoryRecordsTableUpdateCompanionBuilder,
          (
            CategoryRecord,
            BaseReferences<
              _$AppDatabase,
              $CategoryRecordsTable,
              CategoryRecord
            >,
          ),
          CategoryRecord,
          PrefetchHooks Function()
        > {
  $$CategoryRecordsTableTableManager(
    _$AppDatabase db,
    $CategoryRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoryRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoryRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoryRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> arabicName = const Value.absent(),
                Value<String> colorCode = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<int> position = const Value.absent(),
              }) => CategoryRecordsCompanion(
                categoryId: categoryId,
                name: name,
                arabicName: arabicName,
                colorCode: colorCode,
                imageUrl: imageUrl,
                position: position,
              ),
          createCompanionCallback:
              ({
                Value<int> categoryId = const Value.absent(),
                required String name,
                required String arabicName,
                required String colorCode,
                Value<String?> imageUrl = const Value.absent(),
                required int position,
              }) => CategoryRecordsCompanion.insert(
                categoryId: categoryId,
                name: name,
                arabicName: arabicName,
                colorCode: colorCode,
                imageUrl: imageUrl,
                position: position,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoryRecordsTable, CategoryRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CategoryRecordsTable,
                    CategoryRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CategoryRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoryRecordsTable,
      CategoryRecord,
      $$CategoryRecordsTableFilterComposer,
      $$CategoryRecordsTableOrderingComposer,
      $$CategoryRecordsTableAnnotationComposer,
      $$CategoryRecordsTableCreateCompanionBuilder,
      $$CategoryRecordsTableUpdateCompanionBuilder,
      (
        CategoryRecord,
        BaseReferences<_$AppDatabase, $CategoryRecordsTable, CategoryRecord>,
      ),
      CategoryRecord,
      PrefetchHooks Function()
    >;
typedef $$PrinterPreferencesTableCreateCompanionBuilder =
    PrinterPreferencesCompanion Function({
      Value<int> id,
      Value<String?> deviceId,
      Value<String?> deviceName,
      required String paperWidth,
      required bool allowsAutomaticChoice,
    });
typedef $$PrinterPreferencesTableUpdateCompanionBuilder =
    PrinterPreferencesCompanion Function({
      Value<int> id,
      Value<String?> deviceId,
      Value<String?> deviceName,
      Value<String> paperWidth,
      Value<bool> allowsAutomaticChoice,
    });

class $$PrinterPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $PrinterPreferencesTable> {
  $$PrinterPreferencesTableFilterComposer({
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

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paperWidth => $composableBuilder(
    column: $table.paperWidth,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowsAutomaticChoice => $composableBuilder(
    column: $table.allowsAutomaticChoice,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrinterPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $PrinterPreferencesTable> {
  $$PrinterPreferencesTableOrderingComposer({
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

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paperWidth => $composableBuilder(
    column: $table.paperWidth,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowsAutomaticChoice => $composableBuilder(
    column: $table.allowsAutomaticChoice,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrinterPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrinterPreferencesTable> {
  $$PrinterPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get deviceName => $composableBuilder(
    column: $table.deviceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paperWidth => $composableBuilder(
    column: $table.paperWidth,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowsAutomaticChoice => $composableBuilder(
    column: $table.allowsAutomaticChoice,
    builder: (column) => column,
  );
}

class $$PrinterPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrinterPreferencesTable,
          PrinterPreference,
          $$PrinterPreferencesTableFilterComposer,
          $$PrinterPreferencesTableOrderingComposer,
          $$PrinterPreferencesTableAnnotationComposer,
          $$PrinterPreferencesTableCreateCompanionBuilder,
          $$PrinterPreferencesTableUpdateCompanionBuilder,
          (
            PrinterPreference,
            BaseReferences<
              _$AppDatabase,
              $PrinterPreferencesTable,
              PrinterPreference
            >,
          ),
          PrinterPreference,
          PrefetchHooks Function()
        > {
  $$PrinterPreferencesTableTableManager(
    _$AppDatabase db,
    $PrinterPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrinterPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrinterPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrinterPreferencesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String?> deviceName = const Value.absent(),
                Value<String> paperWidth = const Value.absent(),
                Value<bool> allowsAutomaticChoice = const Value.absent(),
              }) => PrinterPreferencesCompanion(
                id: id,
                deviceId: deviceId,
                deviceName: deviceName,
                paperWidth: paperWidth,
                allowsAutomaticChoice: allowsAutomaticChoice,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> deviceId = const Value.absent(),
                Value<String?> deviceName = const Value.absent(),
                required String paperWidth,
                required bool allowsAutomaticChoice,
              }) => PrinterPreferencesCompanion.insert(
                id: id,
                deviceId: deviceId,
                deviceName: deviceName,
                paperWidth: paperWidth,
                allowsAutomaticChoice: allowsAutomaticChoice,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PrinterPreferencesTable, PrinterPreference>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $PrinterPreferencesTable,
                    PrinterPreference
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrinterPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrinterPreferencesTable,
      PrinterPreference,
      $$PrinterPreferencesTableFilterComposer,
      $$PrinterPreferencesTableOrderingComposer,
      $$PrinterPreferencesTableAnnotationComposer,
      $$PrinterPreferencesTableCreateCompanionBuilder,
      $$PrinterPreferencesTableUpdateCompanionBuilder,
      (
        PrinterPreference,
        BaseReferences<
          _$AppDatabase,
          $PrinterPreferencesTable,
          PrinterPreference
        >,
      ),
      PrinterPreference,
      PrefetchHooks Function()
    >;
typedef $$ProductRecordsTableCreateCompanionBuilder =
    ProductRecordsCompanion Function({
      required int categoryId,
      required int productId,
      required String name,
      required String arabicName,
      required String colorCode,
      Value<String?> imageUrl,
      required int priceFils,
      required int vatId,
      required double vatPercent,
      required bool isLocked,
      required int position,
      Value<int> rowid,
    });
typedef $$ProductRecordsTableUpdateCompanionBuilder =
    ProductRecordsCompanion Function({
      Value<int> categoryId,
      Value<int> productId,
      Value<String> name,
      Value<String> arabicName,
      Value<String> colorCode,
      Value<String?> imageUrl,
      Value<int> priceFils,
      Value<int> vatId,
      Value<double> vatPercent,
      Value<bool> isLocked,
      Value<int> position,
      Value<int> rowid,
    });

class $$ProductRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductRecordsTable> {
  $$ProductRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arabicName => $composableBuilder(
    column: $table.arabicName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceFils => $composableBuilder(
    column: $table.priceFils,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get vatId => $composableBuilder(
    column: $table.vatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get vatPercent => $composableBuilder(
    column: $table.vatPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isLocked => $composableBuilder(
    column: $table.isLocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductRecordsTable> {
  $$ProductRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arabicName => $composableBuilder(
    column: $table.arabicName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get colorCode => $composableBuilder(
    column: $table.colorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceFils => $composableBuilder(
    column: $table.priceFils,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get vatId => $composableBuilder(
    column: $table.vatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get vatPercent => $composableBuilder(
    column: $table.vatPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isLocked => $composableBuilder(
    column: $table.isLocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductRecordsTable> {
  $$ProductRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get arabicName => $composableBuilder(
    column: $table.arabicName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get colorCode =>
      $composableBuilder(column: $table.colorCode, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<int> get priceFils =>
      $composableBuilder(column: $table.priceFils, builder: (column) => column);

  GeneratedColumn<int> get vatId =>
      $composableBuilder(column: $table.vatId, builder: (column) => column);

  GeneratedColumn<double> get vatPercent => $composableBuilder(
    column: $table.vatPercent,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isLocked =>
      $composableBuilder(column: $table.isLocked, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$ProductRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductRecordsTable,
          ProductRecord,
          $$ProductRecordsTableFilterComposer,
          $$ProductRecordsTableOrderingComposer,
          $$ProductRecordsTableAnnotationComposer,
          $$ProductRecordsTableCreateCompanionBuilder,
          $$ProductRecordsTableUpdateCompanionBuilder,
          (
            ProductRecord,
            BaseReferences<_$AppDatabase, $ProductRecordsTable, ProductRecord>,
          ),
          ProductRecord,
          PrefetchHooks Function()
        > {
  $$ProductRecordsTableTableManager(
    _$AppDatabase db,
    $ProductRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> categoryId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> arabicName = const Value.absent(),
                Value<String> colorCode = const Value.absent(),
                Value<String?> imageUrl = const Value.absent(),
                Value<int> priceFils = const Value.absent(),
                Value<int> vatId = const Value.absent(),
                Value<double> vatPercent = const Value.absent(),
                Value<bool> isLocked = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductRecordsCompanion(
                categoryId: categoryId,
                productId: productId,
                name: name,
                arabicName: arabicName,
                colorCode: colorCode,
                imageUrl: imageUrl,
                priceFils: priceFils,
                vatId: vatId,
                vatPercent: vatPercent,
                isLocked: isLocked,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int categoryId,
                required int productId,
                required String name,
                required String arabicName,
                required String colorCode,
                Value<String?> imageUrl = const Value.absent(),
                required int priceFils,
                required int vatId,
                required double vatPercent,
                required bool isLocked,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => ProductRecordsCompanion.insert(
                categoryId: categoryId,
                productId: productId,
                name: name,
                arabicName: arabicName,
                colorCode: colorCode,
                imageUrl: imageUrl,
                priceFils: priceFils,
                vatId: vatId,
                vatPercent: vatPercent,
                isLocked: isLocked,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductRecordsTable, ProductRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProductRecordsTable,
                    ProductRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductRecordsTable,
      ProductRecord,
      $$ProductRecordsTableFilterComposer,
      $$ProductRecordsTableOrderingComposer,
      $$ProductRecordsTableAnnotationComposer,
      $$ProductRecordsTableCreateCompanionBuilder,
      $$ProductRecordsTableUpdateCompanionBuilder,
      (
        ProductRecord,
        BaseReferences<_$AppDatabase, $ProductRecordsTable, ProductRecord>,
      ),
      ProductRecord,
      PrefetchHooks Function()
    >;
typedef $$SyncStampsTableCreateCompanionBuilder = SyncStampsCompanion Function({
  required String key,
  required DateTime syncedAt,
  Value<int> rowid,
});
typedef $$SyncStampsTableUpdateCompanionBuilder = SyncStampsCompanion Function({
  Value<String> key,
  Value<DateTime> syncedAt,
  Value<int> rowid,
});

class $$SyncStampsTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStampsTable> {
  $$SyncStampsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStampsTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStampsTable> {
  $$SyncStampsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStampsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStampsTable> {
  $$SyncStampsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$SyncStampsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStampsTable,
          SyncStamp,
          $$SyncStampsTableFilterComposer,
          $$SyncStampsTableOrderingComposer,
          $$SyncStampsTableAnnotationComposer,
          $$SyncStampsTableCreateCompanionBuilder,
          $$SyncStampsTableUpdateCompanionBuilder,
          (
            SyncStamp,
            BaseReferences<_$AppDatabase, $SyncStampsTable, SyncStamp>,
          ),
          SyncStamp,
          PrefetchHooks Function()
        > {
  $$SyncStampsTableTableManager(_$AppDatabase db, $SyncStampsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStampsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStampsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStampsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<DateTime> syncedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => SyncStampsCompanion(key: key, syncedAt: syncedAt, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required DateTime syncedAt,
                Value<int> rowid = const Value.absent(),
              }) => SyncStampsCompanion.insert(
                key: key,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStampsTable, SyncStamp>(table),
                  BaseReferences<_$AppDatabase, $SyncStampsTable, SyncStamp>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStampsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStampsTable,
      SyncStamp,
      $$SyncStampsTableFilterComposer,
      $$SyncStampsTableOrderingComposer,
      $$SyncStampsTableAnnotationComposer,
      $$SyncStampsTableCreateCompanionBuilder,
      $$SyncStampsTableUpdateCompanionBuilder,
      (SyncStamp, BaseReferences<_$AppDatabase, $SyncStampsTable, SyncStamp>),
      SyncStamp,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CartRecordsTableTableManager get cartRecords =>
      $$CartRecordsTableTableManager(_db, _db.cartRecords);
  $$CategoryRecordsTableTableManager get categoryRecords =>
      $$CategoryRecordsTableTableManager(_db, _db.categoryRecords);
  $$PrinterPreferencesTableTableManager get printerPreferences =>
      $$PrinterPreferencesTableTableManager(_db, _db.printerPreferences);
  $$ProductRecordsTableTableManager get productRecords =>
      $$ProductRecordsTableTableManager(_db, _db.productRecords);
  $$SyncStampsTableTableManager get syncStamps =>
      $$SyncStampsTableTableManager(_db, _db.syncStamps);
}
