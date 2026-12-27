// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'islamic_database.dart';

// ignore_for_file: type=lint
class $IslamicLicensesTable extends IslamicLicenses
    with TableInfo<$IslamicLicensesTable, IslamicLicense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IslamicLicensesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allowsRedistributionMeta =
      const VerificationMeta('allowsRedistribution');
  @override
  late final GeneratedColumn<bool> allowsRedistribution = GeneratedColumn<bool>(
    'allows_redistribution',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allows_redistribution" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _requiresAttributionMeta =
      const VerificationMeta('requiresAttribution');
  @override
  late final GeneratedColumn<bool> requiresAttribution = GeneratedColumn<bool>(
    'requires_attribution',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("requires_attribution" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    url,
    allowsRedistribution,
    requiresAttribution,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'islamic_licenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<IslamicLicense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    }
    if (data.containsKey('allows_redistribution')) {
      context.handle(
        _allowsRedistributionMeta,
        allowsRedistribution.isAcceptableOrUnknown(
          data['allows_redistribution']!,
          _allowsRedistributionMeta,
        ),
      );
    }
    if (data.containsKey('requires_attribution')) {
      context.handle(
        _requiresAttributionMeta,
        requiresAttribution.isAcceptableOrUnknown(
          data['requires_attribution']!,
          _requiresAttributionMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IslamicLicense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IslamicLicense(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      ),
      allowsRedistribution: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allows_redistribution'],
      )!,
      requiresAttribution: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}requires_attribution'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $IslamicLicensesTable createAlias(String alias) {
    return $IslamicLicensesTable(attachedDatabase, alias);
  }
}

class IslamicLicense extends DataClass implements Insertable<IslamicLicense> {
  final int id;
  final String code;
  final String name;
  final String? url;
  final bool allowsRedistribution;
  final bool requiresAttribution;
  final String? notes;
  const IslamicLicense({
    required this.id,
    required this.code,
    required this.name,
    this.url,
    required this.allowsRedistribution,
    required this.requiresAttribution,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || url != null) {
      map['url'] = Variable<String>(url);
    }
    map['allows_redistribution'] = Variable<bool>(allowsRedistribution);
    map['requires_attribution'] = Variable<bool>(requiresAttribution);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  IslamicLicensesCompanion toCompanion(bool nullToAbsent) {
    return IslamicLicensesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      allowsRedistribution: Value(allowsRedistribution),
      requiresAttribution: Value(requiresAttribution),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory IslamicLicense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IslamicLicense(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      name: serializer.fromJson<String>(json['name']),
      url: serializer.fromJson<String?>(json['url']),
      allowsRedistribution: serializer.fromJson<bool>(
        json['allowsRedistribution'],
      ),
      requiresAttribution: serializer.fromJson<bool>(
        json['requiresAttribution'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'name': serializer.toJson<String>(name),
      'url': serializer.toJson<String?>(url),
      'allowsRedistribution': serializer.toJson<bool>(allowsRedistribution),
      'requiresAttribution': serializer.toJson<bool>(requiresAttribution),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  IslamicLicense copyWith({
    int? id,
    String? code,
    String? name,
    Value<String?> url = const Value.absent(),
    bool? allowsRedistribution,
    bool? requiresAttribution,
    Value<String?> notes = const Value.absent(),
  }) => IslamicLicense(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    url: url.present ? url.value : this.url,
    allowsRedistribution: allowsRedistribution ?? this.allowsRedistribution,
    requiresAttribution: requiresAttribution ?? this.requiresAttribution,
    notes: notes.present ? notes.value : this.notes,
  );
  IslamicLicense copyWithCompanion(IslamicLicensesCompanion data) {
    return IslamicLicense(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      name: data.name.present ? data.name.value : this.name,
      url: data.url.present ? data.url.value : this.url,
      allowsRedistribution: data.allowsRedistribution.present
          ? data.allowsRedistribution.value
          : this.allowsRedistribution,
      requiresAttribution: data.requiresAttribution.present
          ? data.requiresAttribution.value
          : this.requiresAttribution,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IslamicLicense(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('allowsRedistribution: $allowsRedistribution, ')
          ..write('requiresAttribution: $requiresAttribution, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    name,
    url,
    allowsRedistribution,
    requiresAttribution,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IslamicLicense &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.url == this.url &&
          other.allowsRedistribution == this.allowsRedistribution &&
          other.requiresAttribution == this.requiresAttribution &&
          other.notes == this.notes);
}

class IslamicLicensesCompanion extends UpdateCompanion<IslamicLicense> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String?> url;
  final Value<bool> allowsRedistribution;
  final Value<bool> requiresAttribution;
  final Value<String?> notes;
  const IslamicLicensesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.url = const Value.absent(),
    this.allowsRedistribution = const Value.absent(),
    this.requiresAttribution = const Value.absent(),
    this.notes = const Value.absent(),
  });
  IslamicLicensesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.url = const Value.absent(),
    this.allowsRedistribution = const Value.absent(),
    this.requiresAttribution = const Value.absent(),
    this.notes = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<IslamicLicense> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? url,
    Expression<bool>? allowsRedistribution,
    Expression<bool>? requiresAttribution,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (name != null) 'name': name,
      if (url != null) 'url': url,
      if (allowsRedistribution != null)
        'allows_redistribution': allowsRedistribution,
      if (requiresAttribution != null)
        'requires_attribution': requiresAttribution,
      if (notes != null) 'notes': notes,
    });
  }

  IslamicLicensesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String?>? url,
    Value<bool>? allowsRedistribution,
    Value<bool>? requiresAttribution,
    Value<String?>? notes,
  }) {
    return IslamicLicensesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      url: url ?? this.url,
      allowsRedistribution: allowsRedistribution ?? this.allowsRedistribution,
      requiresAttribution: requiresAttribution ?? this.requiresAttribution,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (allowsRedistribution.present) {
      map['allows_redistribution'] = Variable<bool>(allowsRedistribution.value);
    }
    if (requiresAttribution.present) {
      map['requires_attribution'] = Variable<bool>(requiresAttribution.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IslamicLicensesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('allowsRedistribution: $allowsRedistribution, ')
          ..write('requiresAttribution: $requiresAttribution, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $IslamicSourcesTable extends IslamicSources
    with TableInfo<$IslamicSourcesTable, IslamicSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IslamicSourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorArMeta = const VerificationMeta(
    'authorAr',
  );
  @override
  late final GeneratedColumn<String> authorAr = GeneratedColumn<String>(
    'author_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _authorEnMeta = const VerificationMeta(
    'authorEn',
  );
  @override
  late final GeneratedColumn<String> authorEn = GeneratedColumn<String>(
    'author_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceUrlMeta = const VerificationMeta(
    'sourceUrl',
  );
  @override
  late final GeneratedColumn<String> sourceUrl = GeneratedColumn<String>(
    'source_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bibliographicReferenceMeta =
      const VerificationMeta('bibliographicReference');
  @override
  late final GeneratedColumn<String> bibliographicReference =
      GeneratedColumn<String>(
        'bibliographic_reference',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _licenseIdMeta = const VerificationMeta(
    'licenseId',
  );
  @override
  late final GeneratedColumn<int> licenseId = GeneratedColumn<int>(
    'license_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_licenses (id)',
    ),
  );
  static const VerificationMeta _datasetVersionMeta = const VerificationMeta(
    'datasetVersion',
  );
  @override
  late final GeneratedColumn<String> datasetVersion = GeneratedColumn<String>(
    'dataset_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('1.0'),
  );
  static const VerificationMeta _downloadDateMeta = const VerificationMeta(
    'downloadDate',
  );
  @override
  late final GeneratedColumn<String> downloadDate = GeneratedColumn<String>(
    'download_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('verified'),
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    nameAr,
    nameEn,
    authorAr,
    authorEn,
    sourceUrl,
    bibliographicReference,
    licenseId,
    datasetVersion,
    downloadDate,
    verificationStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'islamic_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<IslamicSource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('author_ar')) {
      context.handle(
        _authorArMeta,
        authorAr.isAcceptableOrUnknown(data['author_ar']!, _authorArMeta),
      );
    }
    if (data.containsKey('author_en')) {
      context.handle(
        _authorEnMeta,
        authorEn.isAcceptableOrUnknown(data['author_en']!, _authorEnMeta),
      );
    }
    if (data.containsKey('source_url')) {
      context.handle(
        _sourceUrlMeta,
        sourceUrl.isAcceptableOrUnknown(data['source_url']!, _sourceUrlMeta),
      );
    }
    if (data.containsKey('bibliographic_reference')) {
      context.handle(
        _bibliographicReferenceMeta,
        bibliographicReference.isAcceptableOrUnknown(
          data['bibliographic_reference']!,
          _bibliographicReferenceMeta,
        ),
      );
    }
    if (data.containsKey('license_id')) {
      context.handle(
        _licenseIdMeta,
        licenseId.isAcceptableOrUnknown(data['license_id']!, _licenseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_licenseIdMeta);
    }
    if (data.containsKey('dataset_version')) {
      context.handle(
        _datasetVersionMeta,
        datasetVersion.isAcceptableOrUnknown(
          data['dataset_version']!,
          _datasetVersionMeta,
        ),
      );
    }
    if (data.containsKey('download_date')) {
      context.handle(
        _downloadDateMeta,
        downloadDate.isAcceptableOrUnknown(
          data['download_date']!,
          _downloadDateMeta,
        ),
      );
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IslamicSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IslamicSource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      authorAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_ar'],
      ),
      authorEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_en'],
      ),
      sourceUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_url'],
      ),
      bibliographicReference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bibliographic_reference'],
      ),
      licenseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}license_id'],
      )!,
      datasetVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dataset_version'],
      )!,
      downloadDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}download_date'],
      ),
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
    );
  }

  @override
  $IslamicSourcesTable createAlias(String alias) {
    return $IslamicSourcesTable(attachedDatabase, alias);
  }
}

class IslamicSource extends DataClass implements Insertable<IslamicSource> {
  final int id;
  final String code;
  final String nameAr;
  final String nameEn;
  final String? authorAr;
  final String? authorEn;
  final String? sourceUrl;
  final String? bibliographicReference;
  final int licenseId;
  final String datasetVersion;
  final String? downloadDate;
  final String verificationStatus;
  const IslamicSource({
    required this.id,
    required this.code,
    required this.nameAr,
    required this.nameEn,
    this.authorAr,
    this.authorEn,
    this.sourceUrl,
    this.bibliographicReference,
    required this.licenseId,
    required this.datasetVersion,
    this.downloadDate,
    required this.verificationStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['code'] = Variable<String>(code);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    if (!nullToAbsent || authorAr != null) {
      map['author_ar'] = Variable<String>(authorAr);
    }
    if (!nullToAbsent || authorEn != null) {
      map['author_en'] = Variable<String>(authorEn);
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    if (!nullToAbsent || bibliographicReference != null) {
      map['bibliographic_reference'] = Variable<String>(bibliographicReference);
    }
    map['license_id'] = Variable<int>(licenseId);
    map['dataset_version'] = Variable<String>(datasetVersion);
    if (!nullToAbsent || downloadDate != null) {
      map['download_date'] = Variable<String>(downloadDate);
    }
    map['verification_status'] = Variable<String>(verificationStatus);
    return map;
  }

  IslamicSourcesCompanion toCompanion(bool nullToAbsent) {
    return IslamicSourcesCompanion(
      id: Value(id),
      code: Value(code),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      authorAr: authorAr == null && nullToAbsent
          ? const Value.absent()
          : Value(authorAr),
      authorEn: authorEn == null && nullToAbsent
          ? const Value.absent()
          : Value(authorEn),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      bibliographicReference: bibliographicReference == null && nullToAbsent
          ? const Value.absent()
          : Value(bibliographicReference),
      licenseId: Value(licenseId),
      datasetVersion: Value(datasetVersion),
      downloadDate: downloadDate == null && nullToAbsent
          ? const Value.absent()
          : Value(downloadDate),
      verificationStatus: Value(verificationStatus),
    );
  }

  factory IslamicSource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IslamicSource(
      id: serializer.fromJson<int>(json['id']),
      code: serializer.fromJson<String>(json['code']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      authorAr: serializer.fromJson<String?>(json['authorAr']),
      authorEn: serializer.fromJson<String?>(json['authorEn']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      bibliographicReference: serializer.fromJson<String?>(
        json['bibliographicReference'],
      ),
      licenseId: serializer.fromJson<int>(json['licenseId']),
      datasetVersion: serializer.fromJson<String>(json['datasetVersion']),
      downloadDate: serializer.fromJson<String?>(json['downloadDate']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'code': serializer.toJson<String>(code),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'authorAr': serializer.toJson<String?>(authorAr),
      'authorEn': serializer.toJson<String?>(authorEn),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'bibliographicReference': serializer.toJson<String?>(
        bibliographicReference,
      ),
      'licenseId': serializer.toJson<int>(licenseId),
      'datasetVersion': serializer.toJson<String>(datasetVersion),
      'downloadDate': serializer.toJson<String?>(downloadDate),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
    };
  }

  IslamicSource copyWith({
    int? id,
    String? code,
    String? nameAr,
    String? nameEn,
    Value<String?> authorAr = const Value.absent(),
    Value<String?> authorEn = const Value.absent(),
    Value<String?> sourceUrl = const Value.absent(),
    Value<String?> bibliographicReference = const Value.absent(),
    int? licenseId,
    String? datasetVersion,
    Value<String?> downloadDate = const Value.absent(),
    String? verificationStatus,
  }) => IslamicSource(
    id: id ?? this.id,
    code: code ?? this.code,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    authorAr: authorAr.present ? authorAr.value : this.authorAr,
    authorEn: authorEn.present ? authorEn.value : this.authorEn,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    bibliographicReference: bibliographicReference.present
        ? bibliographicReference.value
        : this.bibliographicReference,
    licenseId: licenseId ?? this.licenseId,
    datasetVersion: datasetVersion ?? this.datasetVersion,
    downloadDate: downloadDate.present ? downloadDate.value : this.downloadDate,
    verificationStatus: verificationStatus ?? this.verificationStatus,
  );
  IslamicSource copyWithCompanion(IslamicSourcesCompanion data) {
    return IslamicSource(
      id: data.id.present ? data.id.value : this.id,
      code: data.code.present ? data.code.value : this.code,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      authorAr: data.authorAr.present ? data.authorAr.value : this.authorAr,
      authorEn: data.authorEn.present ? data.authorEn.value : this.authorEn,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      bibliographicReference: data.bibliographicReference.present
          ? data.bibliographicReference.value
          : this.bibliographicReference,
      licenseId: data.licenseId.present ? data.licenseId.value : this.licenseId,
      datasetVersion: data.datasetVersion.present
          ? data.datasetVersion.value
          : this.datasetVersion,
      downloadDate: data.downloadDate.present
          ? data.downloadDate.value
          : this.downloadDate,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IslamicSource(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('authorAr: $authorAr, ')
          ..write('authorEn: $authorEn, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('bibliographicReference: $bibliographicReference, ')
          ..write('licenseId: $licenseId, ')
          ..write('datasetVersion: $datasetVersion, ')
          ..write('downloadDate: $downloadDate, ')
          ..write('verificationStatus: $verificationStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    code,
    nameAr,
    nameEn,
    authorAr,
    authorEn,
    sourceUrl,
    bibliographicReference,
    licenseId,
    datasetVersion,
    downloadDate,
    verificationStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IslamicSource &&
          other.id == this.id &&
          other.code == this.code &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.authorAr == this.authorAr &&
          other.authorEn == this.authorEn &&
          other.sourceUrl == this.sourceUrl &&
          other.bibliographicReference == this.bibliographicReference &&
          other.licenseId == this.licenseId &&
          other.datasetVersion == this.datasetVersion &&
          other.downloadDate == this.downloadDate &&
          other.verificationStatus == this.verificationStatus);
}

class IslamicSourcesCompanion extends UpdateCompanion<IslamicSource> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String?> authorAr;
  final Value<String?> authorEn;
  final Value<String?> sourceUrl;
  final Value<String?> bibliographicReference;
  final Value<int> licenseId;
  final Value<String> datasetVersion;
  final Value<String?> downloadDate;
  final Value<String> verificationStatus;
  const IslamicSourcesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.authorAr = const Value.absent(),
    this.authorEn = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.bibliographicReference = const Value.absent(),
    this.licenseId = const Value.absent(),
    this.datasetVersion = const Value.absent(),
    this.downloadDate = const Value.absent(),
    this.verificationStatus = const Value.absent(),
  });
  IslamicSourcesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String nameAr,
    required String nameEn,
    this.authorAr = const Value.absent(),
    this.authorEn = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.bibliographicReference = const Value.absent(),
    required int licenseId,
    this.datasetVersion = const Value.absent(),
    this.downloadDate = const Value.absent(),
    this.verificationStatus = const Value.absent(),
  }) : code = Value(code),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       licenseId = Value(licenseId);
  static Insertable<IslamicSource> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? authorAr,
    Expression<String>? authorEn,
    Expression<String>? sourceUrl,
    Expression<String>? bibliographicReference,
    Expression<int>? licenseId,
    Expression<String>? datasetVersion,
    Expression<String>? downloadDate,
    Expression<String>? verificationStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (code != null) 'code': code,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (authorAr != null) 'author_ar': authorAr,
      if (authorEn != null) 'author_en': authorEn,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (bibliographicReference != null)
        'bibliographic_reference': bibliographicReference,
      if (licenseId != null) 'license_id': licenseId,
      if (datasetVersion != null) 'dataset_version': datasetVersion,
      if (downloadDate != null) 'download_date': downloadDate,
      if (verificationStatus != null) 'verification_status': verificationStatus,
    });
  }

  IslamicSourcesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String?>? authorAr,
    Value<String?>? authorEn,
    Value<String?>? sourceUrl,
    Value<String?>? bibliographicReference,
    Value<int>? licenseId,
    Value<String>? datasetVersion,
    Value<String?>? downloadDate,
    Value<String>? verificationStatus,
  }) {
    return IslamicSourcesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      authorAr: authorAr ?? this.authorAr,
      authorEn: authorEn ?? this.authorEn,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      bibliographicReference:
          bibliographicReference ?? this.bibliographicReference,
      licenseId: licenseId ?? this.licenseId,
      datasetVersion: datasetVersion ?? this.datasetVersion,
      downloadDate: downloadDate ?? this.downloadDate,
      verificationStatus: verificationStatus ?? this.verificationStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (authorAr.present) {
      map['author_ar'] = Variable<String>(authorAr.value);
    }
    if (authorEn.present) {
      map['author_en'] = Variable<String>(authorEn.value);
    }
    if (sourceUrl.present) {
      map['source_url'] = Variable<String>(sourceUrl.value);
    }
    if (bibliographicReference.present) {
      map['bibliographic_reference'] = Variable<String>(
        bibliographicReference.value,
      );
    }
    if (licenseId.present) {
      map['license_id'] = Variable<int>(licenseId.value);
    }
    if (datasetVersion.present) {
      map['dataset_version'] = Variable<String>(datasetVersion.value);
    }
    if (downloadDate.present) {
      map['download_date'] = Variable<String>(downloadDate.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IslamicSourcesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('authorAr: $authorAr, ')
          ..write('authorEn: $authorEn, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('bibliographicReference: $bibliographicReference, ')
          ..write('licenseId: $licenseId, ')
          ..write('datasetVersion: $datasetVersion, ')
          ..write('downloadDate: $downloadDate, ')
          ..write('verificationStatus: $verificationStatus')
          ..write(')'))
        .toString();
  }
}

class $QuranSurahsTable extends QuranSurahs
    with TableInfo<$QuranSurahsTable, QuranSurah> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranSurahsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _surahNumberMeta = const VerificationMeta(
    'surahNumber',
  );
  @override
  late final GeneratedColumn<int> surahNumber = GeneratedColumn<int>(
    'surah_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _transliterationEnMeta = const VerificationMeta(
    'transliterationEn',
  );
  @override
  late final GeneratedColumn<String> transliterationEn =
      GeneratedColumn<String>(
        'transliteration_en',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _ayahCountMeta = const VerificationMeta(
    'ayahCount',
  );
  @override
  late final GeneratedColumn<int> ayahCount = GeneratedColumn<int>(
    'ayah_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revelationTypeMeta = const VerificationMeta(
    'revelationType',
  );
  @override
  late final GeneratedColumn<String> revelationType = GeneratedColumn<String>(
    'revelation_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _revelationOrderMeta = const VerificationMeta(
    'revelationOrder',
  );
  @override
  late final GeneratedColumn<int> revelationOrder = GeneratedColumn<int>(
    'revelation_order',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    surahNumber,
    nameAr,
    nameEn,
    transliterationEn,
    ayahCount,
    revelationType,
    revelationOrder,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_surahs';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranSurah> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('surah_number')) {
      context.handle(
        _surahNumberMeta,
        surahNumber.isAcceptableOrUnknown(
          data['surah_number']!,
          _surahNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_surahNumberMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('transliteration_en')) {
      context.handle(
        _transliterationEnMeta,
        transliterationEn.isAcceptableOrUnknown(
          data['transliteration_en']!,
          _transliterationEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transliterationEnMeta);
    }
    if (data.containsKey('ayah_count')) {
      context.handle(
        _ayahCountMeta,
        ayahCount.isAcceptableOrUnknown(data['ayah_count']!, _ayahCountMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahCountMeta);
    }
    if (data.containsKey('revelation_type')) {
      context.handle(
        _revelationTypeMeta,
        revelationType.isAcceptableOrUnknown(
          data['revelation_type']!,
          _revelationTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_revelationTypeMeta);
    }
    if (data.containsKey('revelation_order')) {
      context.handle(
        _revelationOrderMeta,
        revelationOrder.isAcceptableOrUnknown(
          data['revelation_order']!,
          _revelationOrderMeta,
        ),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuranSurah map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranSurah(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      surahNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah_number'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      transliterationEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}transliteration_en'],
      )!,
      ayahCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_count'],
      )!,
      revelationType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revelation_type'],
      )!,
      revelationOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}revelation_order'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  $QuranSurahsTable createAlias(String alias) {
    return $QuranSurahsTable(attachedDatabase, alias);
  }
}

class QuranSurah extends DataClass implements Insertable<QuranSurah> {
  final int id;
  final int surahNumber;
  final String nameAr;
  final String nameEn;
  final String transliterationEn;
  final int ayahCount;
  final String revelationType;
  final int? revelationOrder;
  final int sourceId;
  const QuranSurah({
    required this.id,
    required this.surahNumber,
    required this.nameAr,
    required this.nameEn,
    required this.transliterationEn,
    required this.ayahCount,
    required this.revelationType,
    this.revelationOrder,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['surah_number'] = Variable<int>(surahNumber);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['transliteration_en'] = Variable<String>(transliterationEn);
    map['ayah_count'] = Variable<int>(ayahCount);
    map['revelation_type'] = Variable<String>(revelationType);
    if (!nullToAbsent || revelationOrder != null) {
      map['revelation_order'] = Variable<int>(revelationOrder);
    }
    map['source_id'] = Variable<int>(sourceId);
    return map;
  }

  QuranSurahsCompanion toCompanion(bool nullToAbsent) {
    return QuranSurahsCompanion(
      id: Value(id),
      surahNumber: Value(surahNumber),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      transliterationEn: Value(transliterationEn),
      ayahCount: Value(ayahCount),
      revelationType: Value(revelationType),
      revelationOrder: revelationOrder == null && nullToAbsent
          ? const Value.absent()
          : Value(revelationOrder),
      sourceId: Value(sourceId),
    );
  }

  factory QuranSurah.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranSurah(
      id: serializer.fromJson<int>(json['id']),
      surahNumber: serializer.fromJson<int>(json['surahNumber']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      transliterationEn: serializer.fromJson<String>(json['transliterationEn']),
      ayahCount: serializer.fromJson<int>(json['ayahCount']),
      revelationType: serializer.fromJson<String>(json['revelationType']),
      revelationOrder: serializer.fromJson<int?>(json['revelationOrder']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'surahNumber': serializer.toJson<int>(surahNumber),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'transliterationEn': serializer.toJson<String>(transliterationEn),
      'ayahCount': serializer.toJson<int>(ayahCount),
      'revelationType': serializer.toJson<String>(revelationType),
      'revelationOrder': serializer.toJson<int?>(revelationOrder),
      'sourceId': serializer.toJson<int>(sourceId),
    };
  }

  QuranSurah copyWith({
    int? id,
    int? surahNumber,
    String? nameAr,
    String? nameEn,
    String? transliterationEn,
    int? ayahCount,
    String? revelationType,
    Value<int?> revelationOrder = const Value.absent(),
    int? sourceId,
  }) => QuranSurah(
    id: id ?? this.id,
    surahNumber: surahNumber ?? this.surahNumber,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    transliterationEn: transliterationEn ?? this.transliterationEn,
    ayahCount: ayahCount ?? this.ayahCount,
    revelationType: revelationType ?? this.revelationType,
    revelationOrder: revelationOrder.present
        ? revelationOrder.value
        : this.revelationOrder,
    sourceId: sourceId ?? this.sourceId,
  );
  QuranSurah copyWithCompanion(QuranSurahsCompanion data) {
    return QuranSurah(
      id: data.id.present ? data.id.value : this.id,
      surahNumber: data.surahNumber.present
          ? data.surahNumber.value
          : this.surahNumber,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      transliterationEn: data.transliterationEn.present
          ? data.transliterationEn.value
          : this.transliterationEn,
      ayahCount: data.ayahCount.present ? data.ayahCount.value : this.ayahCount,
      revelationType: data.revelationType.present
          ? data.revelationType.value
          : this.revelationType,
      revelationOrder: data.revelationOrder.present
          ? data.revelationOrder.value
          : this.revelationOrder,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranSurah(')
          ..write('id: $id, ')
          ..write('surahNumber: $surahNumber, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('transliterationEn: $transliterationEn, ')
          ..write('ayahCount: $ayahCount, ')
          ..write('revelationType: $revelationType, ')
          ..write('revelationOrder: $revelationOrder, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    surahNumber,
    nameAr,
    nameEn,
    transliterationEn,
    ayahCount,
    revelationType,
    revelationOrder,
    sourceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranSurah &&
          other.id == this.id &&
          other.surahNumber == this.surahNumber &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.transliterationEn == this.transliterationEn &&
          other.ayahCount == this.ayahCount &&
          other.revelationType == this.revelationType &&
          other.revelationOrder == this.revelationOrder &&
          other.sourceId == this.sourceId);
}

class QuranSurahsCompanion extends UpdateCompanion<QuranSurah> {
  final Value<int> id;
  final Value<int> surahNumber;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> transliterationEn;
  final Value<int> ayahCount;
  final Value<String> revelationType;
  final Value<int?> revelationOrder;
  final Value<int> sourceId;
  const QuranSurahsCompanion({
    this.id = const Value.absent(),
    this.surahNumber = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.transliterationEn = const Value.absent(),
    this.ayahCount = const Value.absent(),
    this.revelationType = const Value.absent(),
    this.revelationOrder = const Value.absent(),
    this.sourceId = const Value.absent(),
  });
  QuranSurahsCompanion.insert({
    this.id = const Value.absent(),
    required int surahNumber,
    required String nameAr,
    required String nameEn,
    required String transliterationEn,
    required int ayahCount,
    required String revelationType,
    this.revelationOrder = const Value.absent(),
    required int sourceId,
  }) : surahNumber = Value(surahNumber),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       transliterationEn = Value(transliterationEn),
       ayahCount = Value(ayahCount),
       revelationType = Value(revelationType),
       sourceId = Value(sourceId);
  static Insertable<QuranSurah> custom({
    Expression<int>? id,
    Expression<int>? surahNumber,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? transliterationEn,
    Expression<int>? ayahCount,
    Expression<String>? revelationType,
    Expression<int>? revelationOrder,
    Expression<int>? sourceId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (surahNumber != null) 'surah_number': surahNumber,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (transliterationEn != null) 'transliteration_en': transliterationEn,
      if (ayahCount != null) 'ayah_count': ayahCount,
      if (revelationType != null) 'revelation_type': revelationType,
      if (revelationOrder != null) 'revelation_order': revelationOrder,
      if (sourceId != null) 'source_id': sourceId,
    });
  }

  QuranSurahsCompanion copyWith({
    Value<int>? id,
    Value<int>? surahNumber,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? transliterationEn,
    Value<int>? ayahCount,
    Value<String>? revelationType,
    Value<int?>? revelationOrder,
    Value<int>? sourceId,
  }) {
    return QuranSurahsCompanion(
      id: id ?? this.id,
      surahNumber: surahNumber ?? this.surahNumber,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      transliterationEn: transliterationEn ?? this.transliterationEn,
      ayahCount: ayahCount ?? this.ayahCount,
      revelationType: revelationType ?? this.revelationType,
      revelationOrder: revelationOrder ?? this.revelationOrder,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (surahNumber.present) {
      map['surah_number'] = Variable<int>(surahNumber.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (transliterationEn.present) {
      map['transliteration_en'] = Variable<String>(transliterationEn.value);
    }
    if (ayahCount.present) {
      map['ayah_count'] = Variable<int>(ayahCount.value);
    }
    if (revelationType.present) {
      map['revelation_type'] = Variable<String>(revelationType.value);
    }
    if (revelationOrder.present) {
      map['revelation_order'] = Variable<int>(revelationOrder.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranSurahsCompanion(')
          ..write('id: $id, ')
          ..write('surahNumber: $surahNumber, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('transliterationEn: $transliterationEn, ')
          ..write('ayahCount: $ayahCount, ')
          ..write('revelationType: $revelationType, ')
          ..write('revelationOrder: $revelationOrder, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }
}

class $QuranVersesTable extends QuranVerses
    with TableInfo<$QuranVersesTable, QuranVerse> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranVersesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _surahIdMeta = const VerificationMeta(
    'surahId',
  );
  @override
  late final GeneratedColumn<int> surahId = GeneratedColumn<int>(
    'surah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_surahs (id)',
    ),
  );
  static const VerificationMeta _ayahNumberMeta = const VerificationMeta(
    'ayahNumber',
  );
  @override
  late final GeneratedColumn<int> ayahNumber = GeneratedColumn<int>(
    'ayah_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textUthmaniMeta = const VerificationMeta(
    'textUthmani',
  );
  @override
  late final GeneratedColumn<String> textUthmani = GeneratedColumn<String>(
    'text_uthmani',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textImlaeiMeta = const VerificationMeta(
    'textImlaei',
  );
  @override
  late final GeneratedColumn<String> textImlaei = GeneratedColumn<String>(
    'text_imlaei',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _searchTextArMeta = const VerificationMeta(
    'searchTextAr',
  );
  @override
  late final GeneratedColumn<String> searchTextAr = GeneratedColumn<String>(
    'search_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _juzNumberMeta = const VerificationMeta(
    'juzNumber',
  );
  @override
  late final GeneratedColumn<int> juzNumber = GeneratedColumn<int>(
    'juz_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hizbNumberMeta = const VerificationMeta(
    'hizbNumber',
  );
  @override
  late final GeneratedColumn<int> hizbNumber = GeneratedColumn<int>(
    'hizb_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pageNumberMeta = const VerificationMeta(
    'pageNumber',
  );
  @override
  late final GeneratedColumn<int> pageNumber = GeneratedColumn<int>(
    'page_number',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    surahId,
    ayahNumber,
    textUthmani,
    textImlaei,
    searchTextAr,
    juzNumber,
    hizbNumber,
    pageNumber,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_verses';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranVerse> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('surah_id')) {
      context.handle(
        _surahIdMeta,
        surahId.isAcceptableOrUnknown(data['surah_id']!, _surahIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surahIdMeta);
    }
    if (data.containsKey('ayah_number')) {
      context.handle(
        _ayahNumberMeta,
        ayahNumber.isAcceptableOrUnknown(data['ayah_number']!, _ayahNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahNumberMeta);
    }
    if (data.containsKey('text_uthmani')) {
      context.handle(
        _textUthmaniMeta,
        textUthmani.isAcceptableOrUnknown(
          data['text_uthmani']!,
          _textUthmaniMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_textUthmaniMeta);
    }
    if (data.containsKey('text_imlaei')) {
      context.handle(
        _textImlaeiMeta,
        textImlaei.isAcceptableOrUnknown(data['text_imlaei']!, _textImlaeiMeta),
      );
    }
    if (data.containsKey('search_text_ar')) {
      context.handle(
        _searchTextArMeta,
        searchTextAr.isAcceptableOrUnknown(
          data['search_text_ar']!,
          _searchTextArMeta,
        ),
      );
    }
    if (data.containsKey('juz_number')) {
      context.handle(
        _juzNumberMeta,
        juzNumber.isAcceptableOrUnknown(data['juz_number']!, _juzNumberMeta),
      );
    }
    if (data.containsKey('hizb_number')) {
      context.handle(
        _hizbNumberMeta,
        hizbNumber.isAcceptableOrUnknown(data['hizb_number']!, _hizbNumberMeta),
      );
    }
    if (data.containsKey('page_number')) {
      context.handle(
        _pageNumberMeta,
        pageNumber.isAcceptableOrUnknown(data['page_number']!, _pageNumberMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {surahId, ayahNumber},
  ];
  @override
  QuranVerse map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranVerse(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      surahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah_id'],
      )!,
      ayahNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_number'],
      )!,
      textUthmani: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_uthmani'],
      )!,
      textImlaei: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_imlaei'],
      ),
      searchTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_ar'],
      )!,
      juzNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}juz_number'],
      ),
      hizbNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hizb_number'],
      ),
      pageNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}page_number'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  $QuranVersesTable createAlias(String alias) {
    return $QuranVersesTable(attachedDatabase, alias);
  }
}

class QuranVerse extends DataClass implements Insertable<QuranVerse> {
  final int id;
  final int surahId;
  final int ayahNumber;
  final String textUthmani;
  final String? textImlaei;
  final String searchTextAr;
  final int? juzNumber;
  final int? hizbNumber;
  final int? pageNumber;
  final int sourceId;
  const QuranVerse({
    required this.id,
    required this.surahId,
    required this.ayahNumber,
    required this.textUthmani,
    this.textImlaei,
    required this.searchTextAr,
    this.juzNumber,
    this.hizbNumber,
    this.pageNumber,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['surah_id'] = Variable<int>(surahId);
    map['ayah_number'] = Variable<int>(ayahNumber);
    map['text_uthmani'] = Variable<String>(textUthmani);
    if (!nullToAbsent || textImlaei != null) {
      map['text_imlaei'] = Variable<String>(textImlaei);
    }
    map['search_text_ar'] = Variable<String>(searchTextAr);
    if (!nullToAbsent || juzNumber != null) {
      map['juz_number'] = Variable<int>(juzNumber);
    }
    if (!nullToAbsent || hizbNumber != null) {
      map['hizb_number'] = Variable<int>(hizbNumber);
    }
    if (!nullToAbsent || pageNumber != null) {
      map['page_number'] = Variable<int>(pageNumber);
    }
    map['source_id'] = Variable<int>(sourceId);
    return map;
  }

  QuranVersesCompanion toCompanion(bool nullToAbsent) {
    return QuranVersesCompanion(
      id: Value(id),
      surahId: Value(surahId),
      ayahNumber: Value(ayahNumber),
      textUthmani: Value(textUthmani),
      textImlaei: textImlaei == null && nullToAbsent
          ? const Value.absent()
          : Value(textImlaei),
      searchTextAr: Value(searchTextAr),
      juzNumber: juzNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(juzNumber),
      hizbNumber: hizbNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(hizbNumber),
      pageNumber: pageNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(pageNumber),
      sourceId: Value(sourceId),
    );
  }

  factory QuranVerse.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranVerse(
      id: serializer.fromJson<int>(json['id']),
      surahId: serializer.fromJson<int>(json['surahId']),
      ayahNumber: serializer.fromJson<int>(json['ayahNumber']),
      textUthmani: serializer.fromJson<String>(json['textUthmani']),
      textImlaei: serializer.fromJson<String?>(json['textImlaei']),
      searchTextAr: serializer.fromJson<String>(json['searchTextAr']),
      juzNumber: serializer.fromJson<int?>(json['juzNumber']),
      hizbNumber: serializer.fromJson<int?>(json['hizbNumber']),
      pageNumber: serializer.fromJson<int?>(json['pageNumber']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'surahId': serializer.toJson<int>(surahId),
      'ayahNumber': serializer.toJson<int>(ayahNumber),
      'textUthmani': serializer.toJson<String>(textUthmani),
      'textImlaei': serializer.toJson<String?>(textImlaei),
      'searchTextAr': serializer.toJson<String>(searchTextAr),
      'juzNumber': serializer.toJson<int?>(juzNumber),
      'hizbNumber': serializer.toJson<int?>(hizbNumber),
      'pageNumber': serializer.toJson<int?>(pageNumber),
      'sourceId': serializer.toJson<int>(sourceId),
    };
  }

  QuranVerse copyWith({
    int? id,
    int? surahId,
    int? ayahNumber,
    String? textUthmani,
    Value<String?> textImlaei = const Value.absent(),
    String? searchTextAr,
    Value<int?> juzNumber = const Value.absent(),
    Value<int?> hizbNumber = const Value.absent(),
    Value<int?> pageNumber = const Value.absent(),
    int? sourceId,
  }) => QuranVerse(
    id: id ?? this.id,
    surahId: surahId ?? this.surahId,
    ayahNumber: ayahNumber ?? this.ayahNumber,
    textUthmani: textUthmani ?? this.textUthmani,
    textImlaei: textImlaei.present ? textImlaei.value : this.textImlaei,
    searchTextAr: searchTextAr ?? this.searchTextAr,
    juzNumber: juzNumber.present ? juzNumber.value : this.juzNumber,
    hizbNumber: hizbNumber.present ? hizbNumber.value : this.hizbNumber,
    pageNumber: pageNumber.present ? pageNumber.value : this.pageNumber,
    sourceId: sourceId ?? this.sourceId,
  );
  QuranVerse copyWithCompanion(QuranVersesCompanion data) {
    return QuranVerse(
      id: data.id.present ? data.id.value : this.id,
      surahId: data.surahId.present ? data.surahId.value : this.surahId,
      ayahNumber: data.ayahNumber.present
          ? data.ayahNumber.value
          : this.ayahNumber,
      textUthmani: data.textUthmani.present
          ? data.textUthmani.value
          : this.textUthmani,
      textImlaei: data.textImlaei.present
          ? data.textImlaei.value
          : this.textImlaei,
      searchTextAr: data.searchTextAr.present
          ? data.searchTextAr.value
          : this.searchTextAr,
      juzNumber: data.juzNumber.present ? data.juzNumber.value : this.juzNumber,
      hizbNumber: data.hizbNumber.present
          ? data.hizbNumber.value
          : this.hizbNumber,
      pageNumber: data.pageNumber.present
          ? data.pageNumber.value
          : this.pageNumber,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranVerse(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahNumber: $ayahNumber, ')
          ..write('textUthmani: $textUthmani, ')
          ..write('textImlaei: $textImlaei, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('juzNumber: $juzNumber, ')
          ..write('hizbNumber: $hizbNumber, ')
          ..write('pageNumber: $pageNumber, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    surahId,
    ayahNumber,
    textUthmani,
    textImlaei,
    searchTextAr,
    juzNumber,
    hizbNumber,
    pageNumber,
    sourceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranVerse &&
          other.id == this.id &&
          other.surahId == this.surahId &&
          other.ayahNumber == this.ayahNumber &&
          other.textUthmani == this.textUthmani &&
          other.textImlaei == this.textImlaei &&
          other.searchTextAr == this.searchTextAr &&
          other.juzNumber == this.juzNumber &&
          other.hizbNumber == this.hizbNumber &&
          other.pageNumber == this.pageNumber &&
          other.sourceId == this.sourceId);
}

class QuranVersesCompanion extends UpdateCompanion<QuranVerse> {
  final Value<int> id;
  final Value<int> surahId;
  final Value<int> ayahNumber;
  final Value<String> textUthmani;
  final Value<String?> textImlaei;
  final Value<String> searchTextAr;
  final Value<int?> juzNumber;
  final Value<int?> hizbNumber;
  final Value<int?> pageNumber;
  final Value<int> sourceId;
  const QuranVersesCompanion({
    this.id = const Value.absent(),
    this.surahId = const Value.absent(),
    this.ayahNumber = const Value.absent(),
    this.textUthmani = const Value.absent(),
    this.textImlaei = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.juzNumber = const Value.absent(),
    this.hizbNumber = const Value.absent(),
    this.pageNumber = const Value.absent(),
    this.sourceId = const Value.absent(),
  });
  QuranVersesCompanion.insert({
    this.id = const Value.absent(),
    required int surahId,
    required int ayahNumber,
    required String textUthmani,
    this.textImlaei = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.juzNumber = const Value.absent(),
    this.hizbNumber = const Value.absent(),
    this.pageNumber = const Value.absent(),
    required int sourceId,
  }) : surahId = Value(surahId),
       ayahNumber = Value(ayahNumber),
       textUthmani = Value(textUthmani),
       sourceId = Value(sourceId);
  static Insertable<QuranVerse> custom({
    Expression<int>? id,
    Expression<int>? surahId,
    Expression<int>? ayahNumber,
    Expression<String>? textUthmani,
    Expression<String>? textImlaei,
    Expression<String>? searchTextAr,
    Expression<int>? juzNumber,
    Expression<int>? hizbNumber,
    Expression<int>? pageNumber,
    Expression<int>? sourceId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (surahId != null) 'surah_id': surahId,
      if (ayahNumber != null) 'ayah_number': ayahNumber,
      if (textUthmani != null) 'text_uthmani': textUthmani,
      if (textImlaei != null) 'text_imlaei': textImlaei,
      if (searchTextAr != null) 'search_text_ar': searchTextAr,
      if (juzNumber != null) 'juz_number': juzNumber,
      if (hizbNumber != null) 'hizb_number': hizbNumber,
      if (pageNumber != null) 'page_number': pageNumber,
      if (sourceId != null) 'source_id': sourceId,
    });
  }

  QuranVersesCompanion copyWith({
    Value<int>? id,
    Value<int>? surahId,
    Value<int>? ayahNumber,
    Value<String>? textUthmani,
    Value<String?>? textImlaei,
    Value<String>? searchTextAr,
    Value<int?>? juzNumber,
    Value<int?>? hizbNumber,
    Value<int?>? pageNumber,
    Value<int>? sourceId,
  }) {
    return QuranVersesCompanion(
      id: id ?? this.id,
      surahId: surahId ?? this.surahId,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      textUthmani: textUthmani ?? this.textUthmani,
      textImlaei: textImlaei ?? this.textImlaei,
      searchTextAr: searchTextAr ?? this.searchTextAr,
      juzNumber: juzNumber ?? this.juzNumber,
      hizbNumber: hizbNumber ?? this.hizbNumber,
      pageNumber: pageNumber ?? this.pageNumber,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (surahId.present) {
      map['surah_id'] = Variable<int>(surahId.value);
    }
    if (ayahNumber.present) {
      map['ayah_number'] = Variable<int>(ayahNumber.value);
    }
    if (textUthmani.present) {
      map['text_uthmani'] = Variable<String>(textUthmani.value);
    }
    if (textImlaei.present) {
      map['text_imlaei'] = Variable<String>(textImlaei.value);
    }
    if (searchTextAr.present) {
      map['search_text_ar'] = Variable<String>(searchTextAr.value);
    }
    if (juzNumber.present) {
      map['juz_number'] = Variable<int>(juzNumber.value);
    }
    if (hizbNumber.present) {
      map['hizb_number'] = Variable<int>(hizbNumber.value);
    }
    if (pageNumber.present) {
      map['page_number'] = Variable<int>(pageNumber.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranVersesCompanion(')
          ..write('id: $id, ')
          ..write('surahId: $surahId, ')
          ..write('ayahNumber: $ayahNumber, ')
          ..write('textUthmani: $textUthmani, ')
          ..write('textImlaei: $textImlaei, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('juzNumber: $juzNumber, ')
          ..write('hizbNumber: $hizbNumber, ')
          ..write('pageNumber: $pageNumber, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }
}

class $QuranTranslationSourcesTable extends QuranTranslationSources
    with TableInfo<$QuranTranslationSourcesTable, QuranTranslationSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranTranslationSourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translatorArMeta = const VerificationMeta(
    'translatorAr',
  );
  @override
  late final GeneratedColumn<String> translatorAr = GeneratedColumn<String>(
    'translator_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translatorEnMeta = const VerificationMeta(
    'translatorEn',
  );
  @override
  late final GeneratedColumn<String> translatorEn = GeneratedColumn<String>(
    'translator_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _languageCodeMeta = const VerificationMeta(
    'languageCode',
  );
  @override
  late final GeneratedColumn<String> languageCode = GeneratedColumn<String>(
    'language_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    nameAr,
    nameEn,
    translatorAr,
    translatorEn,
    languageCode,
    version,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_translation_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranTranslationSource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('translator_ar')) {
      context.handle(
        _translatorArMeta,
        translatorAr.isAcceptableOrUnknown(
          data['translator_ar']!,
          _translatorArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translatorArMeta);
    }
    if (data.containsKey('translator_en')) {
      context.handle(
        _translatorEnMeta,
        translatorEn.isAcceptableOrUnknown(
          data['translator_en']!,
          _translatorEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translatorEnMeta);
    }
    if (data.containsKey('language_code')) {
      context.handle(
        _languageCodeMeta,
        languageCode.isAcceptableOrUnknown(
          data['language_code']!,
          _languageCodeMeta,
        ),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuranTranslationSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranTranslationSource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      translatorAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translator_ar'],
      )!,
      translatorEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translator_en'],
      )!,
      languageCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language_code'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  $QuranTranslationSourcesTable createAlias(String alias) {
    return $QuranTranslationSourcesTable(attachedDatabase, alias);
  }
}

class QuranTranslationSource extends DataClass
    implements Insertable<QuranTranslationSource> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String translatorAr;
  final String translatorEn;
  final String languageCode;
  final String? version;
  final int sourceId;
  const QuranTranslationSource({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.translatorAr,
    required this.translatorEn,
    required this.languageCode,
    this.version,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['translator_ar'] = Variable<String>(translatorAr);
    map['translator_en'] = Variable<String>(translatorEn);
    map['language_code'] = Variable<String>(languageCode);
    if (!nullToAbsent || version != null) {
      map['version'] = Variable<String>(version);
    }
    map['source_id'] = Variable<int>(sourceId);
    return map;
  }

  QuranTranslationSourcesCompanion toCompanion(bool nullToAbsent) {
    return QuranTranslationSourcesCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      translatorAr: Value(translatorAr),
      translatorEn: Value(translatorEn),
      languageCode: Value(languageCode),
      version: version == null && nullToAbsent
          ? const Value.absent()
          : Value(version),
      sourceId: Value(sourceId),
    );
  }

  factory QuranTranslationSource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranTranslationSource(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      translatorAr: serializer.fromJson<String>(json['translatorAr']),
      translatorEn: serializer.fromJson<String>(json['translatorEn']),
      languageCode: serializer.fromJson<String>(json['languageCode']),
      version: serializer.fromJson<String?>(json['version']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'translatorAr': serializer.toJson<String>(translatorAr),
      'translatorEn': serializer.toJson<String>(translatorEn),
      'languageCode': serializer.toJson<String>(languageCode),
      'version': serializer.toJson<String?>(version),
      'sourceId': serializer.toJson<int>(sourceId),
    };
  }

  QuranTranslationSource copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    String? translatorAr,
    String? translatorEn,
    String? languageCode,
    Value<String?> version = const Value.absent(),
    int? sourceId,
  }) => QuranTranslationSource(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    translatorAr: translatorAr ?? this.translatorAr,
    translatorEn: translatorEn ?? this.translatorEn,
    languageCode: languageCode ?? this.languageCode,
    version: version.present ? version.value : this.version,
    sourceId: sourceId ?? this.sourceId,
  );
  QuranTranslationSource copyWithCompanion(
    QuranTranslationSourcesCompanion data,
  ) {
    return QuranTranslationSource(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      translatorAr: data.translatorAr.present
          ? data.translatorAr.value
          : this.translatorAr,
      translatorEn: data.translatorEn.present
          ? data.translatorEn.value
          : this.translatorEn,
      languageCode: data.languageCode.present
          ? data.languageCode.value
          : this.languageCode,
      version: data.version.present ? data.version.value : this.version,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranTranslationSource(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('translatorAr: $translatorAr, ')
          ..write('translatorEn: $translatorEn, ')
          ..write('languageCode: $languageCode, ')
          ..write('version: $version, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    nameAr,
    nameEn,
    translatorAr,
    translatorEn,
    languageCode,
    version,
    sourceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranTranslationSource &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.translatorAr == this.translatorAr &&
          other.translatorEn == this.translatorEn &&
          other.languageCode == this.languageCode &&
          other.version == this.version &&
          other.sourceId == this.sourceId);
}

class QuranTranslationSourcesCompanion
    extends UpdateCompanion<QuranTranslationSource> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> translatorAr;
  final Value<String> translatorEn;
  final Value<String> languageCode;
  final Value<String?> version;
  final Value<int> sourceId;
  const QuranTranslationSourcesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.translatorAr = const Value.absent(),
    this.translatorEn = const Value.absent(),
    this.languageCode = const Value.absent(),
    this.version = const Value.absent(),
    this.sourceId = const Value.absent(),
  });
  QuranTranslationSourcesCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    required String translatorAr,
    required String translatorEn,
    this.languageCode = const Value.absent(),
    this.version = const Value.absent(),
    required int sourceId,
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       translatorAr = Value(translatorAr),
       translatorEn = Value(translatorEn),
       sourceId = Value(sourceId);
  static Insertable<QuranTranslationSource> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? translatorAr,
    Expression<String>? translatorEn,
    Expression<String>? languageCode,
    Expression<String>? version,
    Expression<int>? sourceId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (translatorAr != null) 'translator_ar': translatorAr,
      if (translatorEn != null) 'translator_en': translatorEn,
      if (languageCode != null) 'language_code': languageCode,
      if (version != null) 'version': version,
      if (sourceId != null) 'source_id': sourceId,
    });
  }

  QuranTranslationSourcesCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? translatorAr,
    Value<String>? translatorEn,
    Value<String>? languageCode,
    Value<String?>? version,
    Value<int>? sourceId,
  }) {
    return QuranTranslationSourcesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      translatorAr: translatorAr ?? this.translatorAr,
      translatorEn: translatorEn ?? this.translatorEn,
      languageCode: languageCode ?? this.languageCode,
      version: version ?? this.version,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (translatorAr.present) {
      map['translator_ar'] = Variable<String>(translatorAr.value);
    }
    if (translatorEn.present) {
      map['translator_en'] = Variable<String>(translatorEn.value);
    }
    if (languageCode.present) {
      map['language_code'] = Variable<String>(languageCode.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranTranslationSourcesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('translatorAr: $translatorAr, ')
          ..write('translatorEn: $translatorEn, ')
          ..write('languageCode: $languageCode, ')
          ..write('version: $version, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }
}

class $QuranTranslationsTable extends QuranTranslations
    with TableInfo<$QuranTranslationsTable, QuranTranslation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranTranslationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _translationSourceIdMeta =
      const VerificationMeta('translationSourceId');
  @override
  late final GeneratedColumn<int> translationSourceId = GeneratedColumn<int>(
    'translation_source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_translation_sources (id)',
    ),
  );
  static const VerificationMeta _surahIdMeta = const VerificationMeta(
    'surahId',
  );
  @override
  late final GeneratedColumn<int> surahId = GeneratedColumn<int>(
    'surah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_surahs (id)',
    ),
  );
  static const VerificationMeta _ayahNumberMeta = const VerificationMeta(
    'ayahNumber',
  );
  @override
  late final GeneratedColumn<int> ayahNumber = GeneratedColumn<int>(
    'ayah_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _translationTextMeta = const VerificationMeta(
    'translationText',
  );
  @override
  late final GeneratedColumn<String> translationText = GeneratedColumn<String>(
    'translation_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _footnotesMeta = const VerificationMeta(
    'footnotes',
  );
  @override
  late final GeneratedColumn<String> footnotes = GeneratedColumn<String>(
    'footnotes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _searchTextEnMeta = const VerificationMeta(
    'searchTextEn',
  );
  @override
  late final GeneratedColumn<String> searchTextEn = GeneratedColumn<String>(
    'search_text_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    translationSourceId,
    surahId,
    ayahNumber,
    translationText,
    footnotes,
    searchTextEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_translations';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranTranslation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('translation_source_id')) {
      context.handle(
        _translationSourceIdMeta,
        translationSourceId.isAcceptableOrUnknown(
          data['translation_source_id']!,
          _translationSourceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translationSourceIdMeta);
    }
    if (data.containsKey('surah_id')) {
      context.handle(
        _surahIdMeta,
        surahId.isAcceptableOrUnknown(data['surah_id']!, _surahIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surahIdMeta);
    }
    if (data.containsKey('ayah_number')) {
      context.handle(
        _ayahNumberMeta,
        ayahNumber.isAcceptableOrUnknown(data['ayah_number']!, _ayahNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahNumberMeta);
    }
    if (data.containsKey('translation_text')) {
      context.handle(
        _translationTextMeta,
        translationText.isAcceptableOrUnknown(
          data['translation_text']!,
          _translationTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_translationTextMeta);
    }
    if (data.containsKey('footnotes')) {
      context.handle(
        _footnotesMeta,
        footnotes.isAcceptableOrUnknown(data['footnotes']!, _footnotesMeta),
      );
    }
    if (data.containsKey('search_text_en')) {
      context.handle(
        _searchTextEnMeta,
        searchTextEn.isAcceptableOrUnknown(
          data['search_text_en']!,
          _searchTextEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {translationSourceId, surahId, ayahNumber},
  ];
  @override
  QuranTranslation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranTranslation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      translationSourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}translation_source_id'],
      )!,
      surahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah_id'],
      )!,
      ayahNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_number'],
      )!,
      translationText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_text'],
      )!,
      footnotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}footnotes'],
      ),
      searchTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_en'],
      )!,
    );
  }

  @override
  $QuranTranslationsTable createAlias(String alias) {
    return $QuranTranslationsTable(attachedDatabase, alias);
  }
}

class QuranTranslation extends DataClass
    implements Insertable<QuranTranslation> {
  final int id;
  final int translationSourceId;
  final int surahId;
  final int ayahNumber;
  final String translationText;
  final String? footnotes;
  final String searchTextEn;
  const QuranTranslation({
    required this.id,
    required this.translationSourceId,
    required this.surahId,
    required this.ayahNumber,
    required this.translationText,
    this.footnotes,
    required this.searchTextEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['translation_source_id'] = Variable<int>(translationSourceId);
    map['surah_id'] = Variable<int>(surahId);
    map['ayah_number'] = Variable<int>(ayahNumber);
    map['translation_text'] = Variable<String>(translationText);
    if (!nullToAbsent || footnotes != null) {
      map['footnotes'] = Variable<String>(footnotes);
    }
    map['search_text_en'] = Variable<String>(searchTextEn);
    return map;
  }

  QuranTranslationsCompanion toCompanion(bool nullToAbsent) {
    return QuranTranslationsCompanion(
      id: Value(id),
      translationSourceId: Value(translationSourceId),
      surahId: Value(surahId),
      ayahNumber: Value(ayahNumber),
      translationText: Value(translationText),
      footnotes: footnotes == null && nullToAbsent
          ? const Value.absent()
          : Value(footnotes),
      searchTextEn: Value(searchTextEn),
    );
  }

  factory QuranTranslation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranTranslation(
      id: serializer.fromJson<int>(json['id']),
      translationSourceId: serializer.fromJson<int>(
        json['translationSourceId'],
      ),
      surahId: serializer.fromJson<int>(json['surahId']),
      ayahNumber: serializer.fromJson<int>(json['ayahNumber']),
      translationText: serializer.fromJson<String>(json['translationText']),
      footnotes: serializer.fromJson<String?>(json['footnotes']),
      searchTextEn: serializer.fromJson<String>(json['searchTextEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'translationSourceId': serializer.toJson<int>(translationSourceId),
      'surahId': serializer.toJson<int>(surahId),
      'ayahNumber': serializer.toJson<int>(ayahNumber),
      'translationText': serializer.toJson<String>(translationText),
      'footnotes': serializer.toJson<String?>(footnotes),
      'searchTextEn': serializer.toJson<String>(searchTextEn),
    };
  }

  QuranTranslation copyWith({
    int? id,
    int? translationSourceId,
    int? surahId,
    int? ayahNumber,
    String? translationText,
    Value<String?> footnotes = const Value.absent(),
    String? searchTextEn,
  }) => QuranTranslation(
    id: id ?? this.id,
    translationSourceId: translationSourceId ?? this.translationSourceId,
    surahId: surahId ?? this.surahId,
    ayahNumber: ayahNumber ?? this.ayahNumber,
    translationText: translationText ?? this.translationText,
    footnotes: footnotes.present ? footnotes.value : this.footnotes,
    searchTextEn: searchTextEn ?? this.searchTextEn,
  );
  QuranTranslation copyWithCompanion(QuranTranslationsCompanion data) {
    return QuranTranslation(
      id: data.id.present ? data.id.value : this.id,
      translationSourceId: data.translationSourceId.present
          ? data.translationSourceId.value
          : this.translationSourceId,
      surahId: data.surahId.present ? data.surahId.value : this.surahId,
      ayahNumber: data.ayahNumber.present
          ? data.ayahNumber.value
          : this.ayahNumber,
      translationText: data.translationText.present
          ? data.translationText.value
          : this.translationText,
      footnotes: data.footnotes.present ? data.footnotes.value : this.footnotes,
      searchTextEn: data.searchTextEn.present
          ? data.searchTextEn.value
          : this.searchTextEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranTranslation(')
          ..write('id: $id, ')
          ..write('translationSourceId: $translationSourceId, ')
          ..write('surahId: $surahId, ')
          ..write('ayahNumber: $ayahNumber, ')
          ..write('translationText: $translationText, ')
          ..write('footnotes: $footnotes, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    translationSourceId,
    surahId,
    ayahNumber,
    translationText,
    footnotes,
    searchTextEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranTranslation &&
          other.id == this.id &&
          other.translationSourceId == this.translationSourceId &&
          other.surahId == this.surahId &&
          other.ayahNumber == this.ayahNumber &&
          other.translationText == this.translationText &&
          other.footnotes == this.footnotes &&
          other.searchTextEn == this.searchTextEn);
}

class QuranTranslationsCompanion extends UpdateCompanion<QuranTranslation> {
  final Value<int> id;
  final Value<int> translationSourceId;
  final Value<int> surahId;
  final Value<int> ayahNumber;
  final Value<String> translationText;
  final Value<String?> footnotes;
  final Value<String> searchTextEn;
  const QuranTranslationsCompanion({
    this.id = const Value.absent(),
    this.translationSourceId = const Value.absent(),
    this.surahId = const Value.absent(),
    this.ayahNumber = const Value.absent(),
    this.translationText = const Value.absent(),
    this.footnotes = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  });
  QuranTranslationsCompanion.insert({
    this.id = const Value.absent(),
    required int translationSourceId,
    required int surahId,
    required int ayahNumber,
    required String translationText,
    this.footnotes = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  }) : translationSourceId = Value(translationSourceId),
       surahId = Value(surahId),
       ayahNumber = Value(ayahNumber),
       translationText = Value(translationText);
  static Insertable<QuranTranslation> custom({
    Expression<int>? id,
    Expression<int>? translationSourceId,
    Expression<int>? surahId,
    Expression<int>? ayahNumber,
    Expression<String>? translationText,
    Expression<String>? footnotes,
    Expression<String>? searchTextEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (translationSourceId != null)
        'translation_source_id': translationSourceId,
      if (surahId != null) 'surah_id': surahId,
      if (ayahNumber != null) 'ayah_number': ayahNumber,
      if (translationText != null) 'translation_text': translationText,
      if (footnotes != null) 'footnotes': footnotes,
      if (searchTextEn != null) 'search_text_en': searchTextEn,
    });
  }

  QuranTranslationsCompanion copyWith({
    Value<int>? id,
    Value<int>? translationSourceId,
    Value<int>? surahId,
    Value<int>? ayahNumber,
    Value<String>? translationText,
    Value<String?>? footnotes,
    Value<String>? searchTextEn,
  }) {
    return QuranTranslationsCompanion(
      id: id ?? this.id,
      translationSourceId: translationSourceId ?? this.translationSourceId,
      surahId: surahId ?? this.surahId,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      translationText: translationText ?? this.translationText,
      footnotes: footnotes ?? this.footnotes,
      searchTextEn: searchTextEn ?? this.searchTextEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (translationSourceId.present) {
      map['translation_source_id'] = Variable<int>(translationSourceId.value);
    }
    if (surahId.present) {
      map['surah_id'] = Variable<int>(surahId.value);
    }
    if (ayahNumber.present) {
      map['ayah_number'] = Variable<int>(ayahNumber.value);
    }
    if (translationText.present) {
      map['translation_text'] = Variable<String>(translationText.value);
    }
    if (footnotes.present) {
      map['footnotes'] = Variable<String>(footnotes.value);
    }
    if (searchTextEn.present) {
      map['search_text_en'] = Variable<String>(searchTextEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranTranslationsCompanion(')
          ..write('id: $id, ')
          ..write('translationSourceId: $translationSourceId, ')
          ..write('surahId: $surahId, ')
          ..write('ayahNumber: $ayahNumber, ')
          ..write('translationText: $translationText, ')
          ..write('footnotes: $footnotes, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }
}

class $TafsirSourcesTable extends TafsirSources
    with TableInfo<$TafsirSourcesTable, TafsirSource> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TafsirSourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scholarArMeta = const VerificationMeta(
    'scholarAr',
  );
  @override
  late final GeneratedColumn<String> scholarAr = GeneratedColumn<String>(
    'scholar_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _scholarEnMeta = const VerificationMeta(
    'scholarEn',
  );
  @override
  late final GeneratedColumn<String> scholarEn = GeneratedColumn<String>(
    'scholar_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookTitleArMeta = const VerificationMeta(
    'bookTitleAr',
  );
  @override
  late final GeneratedColumn<String> bookTitleAr = GeneratedColumn<String>(
    'book_title_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSummaryMeta = const VerificationMeta(
    'isSummary',
  );
  @override
  late final GeneratedColumn<bool> isSummary = GeneratedColumn<bool>(
    'is_summary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_summary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    nameAr,
    nameEn,
    scholarAr,
    scholarEn,
    bookTitleAr,
    isSummary,
    version,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tafsir_sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<TafsirSource> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('scholar_ar')) {
      context.handle(
        _scholarArMeta,
        scholarAr.isAcceptableOrUnknown(data['scholar_ar']!, _scholarArMeta),
      );
    } else if (isInserting) {
      context.missing(_scholarArMeta);
    }
    if (data.containsKey('scholar_en')) {
      context.handle(
        _scholarEnMeta,
        scholarEn.isAcceptableOrUnknown(data['scholar_en']!, _scholarEnMeta),
      );
    } else if (isInserting) {
      context.missing(_scholarEnMeta);
    }
    if (data.containsKey('book_title_ar')) {
      context.handle(
        _bookTitleArMeta,
        bookTitleAr.isAcceptableOrUnknown(
          data['book_title_ar']!,
          _bookTitleArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bookTitleArMeta);
    }
    if (data.containsKey('is_summary')) {
      context.handle(
        _isSummaryMeta,
        isSummary.isAcceptableOrUnknown(data['is_summary']!, _isSummaryMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TafsirSource map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TafsirSource(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      scholarAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scholar_ar'],
      )!,
      scholarEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scholar_en'],
      )!,
      bookTitleAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_title_ar'],
      )!,
      isSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_summary'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  $TafsirSourcesTable createAlias(String alias) {
    return $TafsirSourcesTable(attachedDatabase, alias);
  }
}

class TafsirSource extends DataClass implements Insertable<TafsirSource> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String scholarAr;
  final String scholarEn;
  final String bookTitleAr;
  final bool isSummary;
  final String? version;
  final int sourceId;
  const TafsirSource({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.scholarAr,
    required this.scholarEn,
    required this.bookTitleAr,
    required this.isSummary,
    this.version,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['scholar_ar'] = Variable<String>(scholarAr);
    map['scholar_en'] = Variable<String>(scholarEn);
    map['book_title_ar'] = Variable<String>(bookTitleAr);
    map['is_summary'] = Variable<bool>(isSummary);
    if (!nullToAbsent || version != null) {
      map['version'] = Variable<String>(version);
    }
    map['source_id'] = Variable<int>(sourceId);
    return map;
  }

  TafsirSourcesCompanion toCompanion(bool nullToAbsent) {
    return TafsirSourcesCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      scholarAr: Value(scholarAr),
      scholarEn: Value(scholarEn),
      bookTitleAr: Value(bookTitleAr),
      isSummary: Value(isSummary),
      version: version == null && nullToAbsent
          ? const Value.absent()
          : Value(version),
      sourceId: Value(sourceId),
    );
  }

  factory TafsirSource.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TafsirSource(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      scholarAr: serializer.fromJson<String>(json['scholarAr']),
      scholarEn: serializer.fromJson<String>(json['scholarEn']),
      bookTitleAr: serializer.fromJson<String>(json['bookTitleAr']),
      isSummary: serializer.fromJson<bool>(json['isSummary']),
      version: serializer.fromJson<String?>(json['version']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'scholarAr': serializer.toJson<String>(scholarAr),
      'scholarEn': serializer.toJson<String>(scholarEn),
      'bookTitleAr': serializer.toJson<String>(bookTitleAr),
      'isSummary': serializer.toJson<bool>(isSummary),
      'version': serializer.toJson<String?>(version),
      'sourceId': serializer.toJson<int>(sourceId),
    };
  }

  TafsirSource copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    String? scholarAr,
    String? scholarEn,
    String? bookTitleAr,
    bool? isSummary,
    Value<String?> version = const Value.absent(),
    int? sourceId,
  }) => TafsirSource(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    scholarAr: scholarAr ?? this.scholarAr,
    scholarEn: scholarEn ?? this.scholarEn,
    bookTitleAr: bookTitleAr ?? this.bookTitleAr,
    isSummary: isSummary ?? this.isSummary,
    version: version.present ? version.value : this.version,
    sourceId: sourceId ?? this.sourceId,
  );
  TafsirSource copyWithCompanion(TafsirSourcesCompanion data) {
    return TafsirSource(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      scholarAr: data.scholarAr.present ? data.scholarAr.value : this.scholarAr,
      scholarEn: data.scholarEn.present ? data.scholarEn.value : this.scholarEn,
      bookTitleAr: data.bookTitleAr.present
          ? data.bookTitleAr.value
          : this.bookTitleAr,
      isSummary: data.isSummary.present ? data.isSummary.value : this.isSummary,
      version: data.version.present ? data.version.value : this.version,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TafsirSource(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('scholarAr: $scholarAr, ')
          ..write('scholarEn: $scholarEn, ')
          ..write('bookTitleAr: $bookTitleAr, ')
          ..write('isSummary: $isSummary, ')
          ..write('version: $version, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    nameAr,
    nameEn,
    scholarAr,
    scholarEn,
    bookTitleAr,
    isSummary,
    version,
    sourceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TafsirSource &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.scholarAr == this.scholarAr &&
          other.scholarEn == this.scholarEn &&
          other.bookTitleAr == this.bookTitleAr &&
          other.isSummary == this.isSummary &&
          other.version == this.version &&
          other.sourceId == this.sourceId);
}

class TafsirSourcesCompanion extends UpdateCompanion<TafsirSource> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> scholarAr;
  final Value<String> scholarEn;
  final Value<String> bookTitleAr;
  final Value<bool> isSummary;
  final Value<String?> version;
  final Value<int> sourceId;
  const TafsirSourcesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.scholarAr = const Value.absent(),
    this.scholarEn = const Value.absent(),
    this.bookTitleAr = const Value.absent(),
    this.isSummary = const Value.absent(),
    this.version = const Value.absent(),
    this.sourceId = const Value.absent(),
  });
  TafsirSourcesCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    required String scholarAr,
    required String scholarEn,
    required String bookTitleAr,
    this.isSummary = const Value.absent(),
    this.version = const Value.absent(),
    required int sourceId,
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       scholarAr = Value(scholarAr),
       scholarEn = Value(scholarEn),
       bookTitleAr = Value(bookTitleAr),
       sourceId = Value(sourceId);
  static Insertable<TafsirSource> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? scholarAr,
    Expression<String>? scholarEn,
    Expression<String>? bookTitleAr,
    Expression<bool>? isSummary,
    Expression<String>? version,
    Expression<int>? sourceId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (scholarAr != null) 'scholar_ar': scholarAr,
      if (scholarEn != null) 'scholar_en': scholarEn,
      if (bookTitleAr != null) 'book_title_ar': bookTitleAr,
      if (isSummary != null) 'is_summary': isSummary,
      if (version != null) 'version': version,
      if (sourceId != null) 'source_id': sourceId,
    });
  }

  TafsirSourcesCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? scholarAr,
    Value<String>? scholarEn,
    Value<String>? bookTitleAr,
    Value<bool>? isSummary,
    Value<String?>? version,
    Value<int>? sourceId,
  }) {
    return TafsirSourcesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      scholarAr: scholarAr ?? this.scholarAr,
      scholarEn: scholarEn ?? this.scholarEn,
      bookTitleAr: bookTitleAr ?? this.bookTitleAr,
      isSummary: isSummary ?? this.isSummary,
      version: version ?? this.version,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (scholarAr.present) {
      map['scholar_ar'] = Variable<String>(scholarAr.value);
    }
    if (scholarEn.present) {
      map['scholar_en'] = Variable<String>(scholarEn.value);
    }
    if (bookTitleAr.present) {
      map['book_title_ar'] = Variable<String>(bookTitleAr.value);
    }
    if (isSummary.present) {
      map['is_summary'] = Variable<bool>(isSummary.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TafsirSourcesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('scholarAr: $scholarAr, ')
          ..write('scholarEn: $scholarEn, ')
          ..write('bookTitleAr: $bookTitleAr, ')
          ..write('isSummary: $isSummary, ')
          ..write('version: $version, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }
}

class $QuranTafsirTable extends QuranTafsir
    with TableInfo<$QuranTafsirTable, QuranTafsirData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuranTafsirTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _tafsirSourceIdMeta = const VerificationMeta(
    'tafsirSourceId',
  );
  @override
  late final GeneratedColumn<int> tafsirSourceId = GeneratedColumn<int>(
    'tafsir_source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES tafsir_sources (id)',
    ),
  );
  static const VerificationMeta _surahIdMeta = const VerificationMeta(
    'surahId',
  );
  @override
  late final GeneratedColumn<int> surahId = GeneratedColumn<int>(
    'surah_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_surahs (id)',
    ),
  );
  static const VerificationMeta _ayahNumberMeta = const VerificationMeta(
    'ayahNumber',
  );
  @override
  late final GeneratedColumn<int> ayahNumber = GeneratedColumn<int>(
    'ayah_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tafsirTextMeta = const VerificationMeta(
    'tafsirText',
  );
  @override
  late final GeneratedColumn<String> tafsirText = GeneratedColumn<String>(
    'tafsir_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumeMeta = const VerificationMeta('volume');
  @override
  late final GeneratedColumn<String> volume = GeneratedColumn<String>(
    'volume',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pageNumberMeta = const VerificationMeta(
    'pageNumber',
  );
  @override
  late final GeneratedColumn<String> pageNumber = GeneratedColumn<String>(
    'page_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _searchTextArMeta = const VerificationMeta(
    'searchTextAr',
  );
  @override
  late final GeneratedColumn<String> searchTextAr = GeneratedColumn<String>(
    'search_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    tafsirSourceId,
    surahId,
    ayahNumber,
    tafsirText,
    volume,
    pageNumber,
    searchTextAr,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quran_tafsir';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuranTafsirData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('tafsir_source_id')) {
      context.handle(
        _tafsirSourceIdMeta,
        tafsirSourceId.isAcceptableOrUnknown(
          data['tafsir_source_id']!,
          _tafsirSourceIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tafsirSourceIdMeta);
    }
    if (data.containsKey('surah_id')) {
      context.handle(
        _surahIdMeta,
        surahId.isAcceptableOrUnknown(data['surah_id']!, _surahIdMeta),
      );
    } else if (isInserting) {
      context.missing(_surahIdMeta);
    }
    if (data.containsKey('ayah_number')) {
      context.handle(
        _ayahNumberMeta,
        ayahNumber.isAcceptableOrUnknown(data['ayah_number']!, _ayahNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_ayahNumberMeta);
    }
    if (data.containsKey('tafsir_text')) {
      context.handle(
        _tafsirTextMeta,
        tafsirText.isAcceptableOrUnknown(data['tafsir_text']!, _tafsirTextMeta),
      );
    } else if (isInserting) {
      context.missing(_tafsirTextMeta);
    }
    if (data.containsKey('volume')) {
      context.handle(
        _volumeMeta,
        volume.isAcceptableOrUnknown(data['volume']!, _volumeMeta),
      );
    }
    if (data.containsKey('page_number')) {
      context.handle(
        _pageNumberMeta,
        pageNumber.isAcceptableOrUnknown(data['page_number']!, _pageNumberMeta),
      );
    }
    if (data.containsKey('search_text_ar')) {
      context.handle(
        _searchTextArMeta,
        searchTextAr.isAcceptableOrUnknown(
          data['search_text_ar']!,
          _searchTextArMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {tafsirSourceId, surahId, ayahNumber},
  ];
  @override
  QuranTafsirData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuranTafsirData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      tafsirSourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}tafsir_source_id'],
      )!,
      surahId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}surah_id'],
      )!,
      ayahNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ayah_number'],
      )!,
      tafsirText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tafsir_text'],
      )!,
      volume: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}volume'],
      ),
      pageNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}page_number'],
      ),
      searchTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_ar'],
      )!,
    );
  }

  @override
  $QuranTafsirTable createAlias(String alias) {
    return $QuranTafsirTable(attachedDatabase, alias);
  }
}

class QuranTafsirData extends DataClass implements Insertable<QuranTafsirData> {
  final int id;
  final int tafsirSourceId;
  final int surahId;
  final int ayahNumber;
  final String tafsirText;
  final String? volume;
  final String? pageNumber;
  final String searchTextAr;
  const QuranTafsirData({
    required this.id,
    required this.tafsirSourceId,
    required this.surahId,
    required this.ayahNumber,
    required this.tafsirText,
    this.volume,
    this.pageNumber,
    required this.searchTextAr,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['tafsir_source_id'] = Variable<int>(tafsirSourceId);
    map['surah_id'] = Variable<int>(surahId);
    map['ayah_number'] = Variable<int>(ayahNumber);
    map['tafsir_text'] = Variable<String>(tafsirText);
    if (!nullToAbsent || volume != null) {
      map['volume'] = Variable<String>(volume);
    }
    if (!nullToAbsent || pageNumber != null) {
      map['page_number'] = Variable<String>(pageNumber);
    }
    map['search_text_ar'] = Variable<String>(searchTextAr);
    return map;
  }

  QuranTafsirCompanion toCompanion(bool nullToAbsent) {
    return QuranTafsirCompanion(
      id: Value(id),
      tafsirSourceId: Value(tafsirSourceId),
      surahId: Value(surahId),
      ayahNumber: Value(ayahNumber),
      tafsirText: Value(tafsirText),
      volume: volume == null && nullToAbsent
          ? const Value.absent()
          : Value(volume),
      pageNumber: pageNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(pageNumber),
      searchTextAr: Value(searchTextAr),
    );
  }

  factory QuranTafsirData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuranTafsirData(
      id: serializer.fromJson<int>(json['id']),
      tafsirSourceId: serializer.fromJson<int>(json['tafsirSourceId']),
      surahId: serializer.fromJson<int>(json['surahId']),
      ayahNumber: serializer.fromJson<int>(json['ayahNumber']),
      tafsirText: serializer.fromJson<String>(json['tafsirText']),
      volume: serializer.fromJson<String?>(json['volume']),
      pageNumber: serializer.fromJson<String?>(json['pageNumber']),
      searchTextAr: serializer.fromJson<String>(json['searchTextAr']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'tafsirSourceId': serializer.toJson<int>(tafsirSourceId),
      'surahId': serializer.toJson<int>(surahId),
      'ayahNumber': serializer.toJson<int>(ayahNumber),
      'tafsirText': serializer.toJson<String>(tafsirText),
      'volume': serializer.toJson<String?>(volume),
      'pageNumber': serializer.toJson<String?>(pageNumber),
      'searchTextAr': serializer.toJson<String>(searchTextAr),
    };
  }

  QuranTafsirData copyWith({
    int? id,
    int? tafsirSourceId,
    int? surahId,
    int? ayahNumber,
    String? tafsirText,
    Value<String?> volume = const Value.absent(),
    Value<String?> pageNumber = const Value.absent(),
    String? searchTextAr,
  }) => QuranTafsirData(
    id: id ?? this.id,
    tafsirSourceId: tafsirSourceId ?? this.tafsirSourceId,
    surahId: surahId ?? this.surahId,
    ayahNumber: ayahNumber ?? this.ayahNumber,
    tafsirText: tafsirText ?? this.tafsirText,
    volume: volume.present ? volume.value : this.volume,
    pageNumber: pageNumber.present ? pageNumber.value : this.pageNumber,
    searchTextAr: searchTextAr ?? this.searchTextAr,
  );
  QuranTafsirData copyWithCompanion(QuranTafsirCompanion data) {
    return QuranTafsirData(
      id: data.id.present ? data.id.value : this.id,
      tafsirSourceId: data.tafsirSourceId.present
          ? data.tafsirSourceId.value
          : this.tafsirSourceId,
      surahId: data.surahId.present ? data.surahId.value : this.surahId,
      ayahNumber: data.ayahNumber.present
          ? data.ayahNumber.value
          : this.ayahNumber,
      tafsirText: data.tafsirText.present
          ? data.tafsirText.value
          : this.tafsirText,
      volume: data.volume.present ? data.volume.value : this.volume,
      pageNumber: data.pageNumber.present
          ? data.pageNumber.value
          : this.pageNumber,
      searchTextAr: data.searchTextAr.present
          ? data.searchTextAr.value
          : this.searchTextAr,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuranTafsirData(')
          ..write('id: $id, ')
          ..write('tafsirSourceId: $tafsirSourceId, ')
          ..write('surahId: $surahId, ')
          ..write('ayahNumber: $ayahNumber, ')
          ..write('tafsirText: $tafsirText, ')
          ..write('volume: $volume, ')
          ..write('pageNumber: $pageNumber, ')
          ..write('searchTextAr: $searchTextAr')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    tafsirSourceId,
    surahId,
    ayahNumber,
    tafsirText,
    volume,
    pageNumber,
    searchTextAr,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuranTafsirData &&
          other.id == this.id &&
          other.tafsirSourceId == this.tafsirSourceId &&
          other.surahId == this.surahId &&
          other.ayahNumber == this.ayahNumber &&
          other.tafsirText == this.tafsirText &&
          other.volume == this.volume &&
          other.pageNumber == this.pageNumber &&
          other.searchTextAr == this.searchTextAr);
}

class QuranTafsirCompanion extends UpdateCompanion<QuranTafsirData> {
  final Value<int> id;
  final Value<int> tafsirSourceId;
  final Value<int> surahId;
  final Value<int> ayahNumber;
  final Value<String> tafsirText;
  final Value<String?> volume;
  final Value<String?> pageNumber;
  final Value<String> searchTextAr;
  const QuranTafsirCompanion({
    this.id = const Value.absent(),
    this.tafsirSourceId = const Value.absent(),
    this.surahId = const Value.absent(),
    this.ayahNumber = const Value.absent(),
    this.tafsirText = const Value.absent(),
    this.volume = const Value.absent(),
    this.pageNumber = const Value.absent(),
    this.searchTextAr = const Value.absent(),
  });
  QuranTafsirCompanion.insert({
    this.id = const Value.absent(),
    required int tafsirSourceId,
    required int surahId,
    required int ayahNumber,
    required String tafsirText,
    this.volume = const Value.absent(),
    this.pageNumber = const Value.absent(),
    this.searchTextAr = const Value.absent(),
  }) : tafsirSourceId = Value(tafsirSourceId),
       surahId = Value(surahId),
       ayahNumber = Value(ayahNumber),
       tafsirText = Value(tafsirText);
  static Insertable<QuranTafsirData> custom({
    Expression<int>? id,
    Expression<int>? tafsirSourceId,
    Expression<int>? surahId,
    Expression<int>? ayahNumber,
    Expression<String>? tafsirText,
    Expression<String>? volume,
    Expression<String>? pageNumber,
    Expression<String>? searchTextAr,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tafsirSourceId != null) 'tafsir_source_id': tafsirSourceId,
      if (surahId != null) 'surah_id': surahId,
      if (ayahNumber != null) 'ayah_number': ayahNumber,
      if (tafsirText != null) 'tafsir_text': tafsirText,
      if (volume != null) 'volume': volume,
      if (pageNumber != null) 'page_number': pageNumber,
      if (searchTextAr != null) 'search_text_ar': searchTextAr,
    });
  }

  QuranTafsirCompanion copyWith({
    Value<int>? id,
    Value<int>? tafsirSourceId,
    Value<int>? surahId,
    Value<int>? ayahNumber,
    Value<String>? tafsirText,
    Value<String?>? volume,
    Value<String?>? pageNumber,
    Value<String>? searchTextAr,
  }) {
    return QuranTafsirCompanion(
      id: id ?? this.id,
      tafsirSourceId: tafsirSourceId ?? this.tafsirSourceId,
      surahId: surahId ?? this.surahId,
      ayahNumber: ayahNumber ?? this.ayahNumber,
      tafsirText: tafsirText ?? this.tafsirText,
      volume: volume ?? this.volume,
      pageNumber: pageNumber ?? this.pageNumber,
      searchTextAr: searchTextAr ?? this.searchTextAr,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (tafsirSourceId.present) {
      map['tafsir_source_id'] = Variable<int>(tafsirSourceId.value);
    }
    if (surahId.present) {
      map['surah_id'] = Variable<int>(surahId.value);
    }
    if (ayahNumber.present) {
      map['ayah_number'] = Variable<int>(ayahNumber.value);
    }
    if (tafsirText.present) {
      map['tafsir_text'] = Variable<String>(tafsirText.value);
    }
    if (volume.present) {
      map['volume'] = Variable<String>(volume.value);
    }
    if (pageNumber.present) {
      map['page_number'] = Variable<String>(pageNumber.value);
    }
    if (searchTextAr.present) {
      map['search_text_ar'] = Variable<String>(searchTextAr.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuranTafsirCompanion(')
          ..write('id: $id, ')
          ..write('tafsirSourceId: $tafsirSourceId, ')
          ..write('surahId: $surahId, ')
          ..write('ayahNumber: $ayahNumber, ')
          ..write('tafsirText: $tafsirText, ')
          ..write('volume: $volume, ')
          ..write('pageNumber: $pageNumber, ')
          ..write('searchTextAr: $searchTextAr')
          ..write(')'))
        .toString();
  }
}

class $HadithBooksTable extends HadithBooks
    with TableInfo<$HadithBooksTable, HadithBook> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithBooksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorArMeta = const VerificationMeta(
    'authorAr',
  );
  @override
  late final GeneratedColumn<String> authorAr = GeneratedColumn<String>(
    'author_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _authorEnMeta = const VerificationMeta(
    'authorEn',
  );
  @override
  late final GeneratedColumn<String> authorEn = GeneratedColumn<String>(
    'author_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    nameAr,
    nameEn,
    authorAr,
    authorEn,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_books';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithBook> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('author_ar')) {
      context.handle(
        _authorArMeta,
        authorAr.isAcceptableOrUnknown(data['author_ar']!, _authorArMeta),
      );
    } else if (isInserting) {
      context.missing(_authorArMeta);
    }
    if (data.containsKey('author_en')) {
      context.handle(
        _authorEnMeta,
        authorEn.isAcceptableOrUnknown(data['author_en']!, _authorEnMeta),
      );
    } else if (isInserting) {
      context.missing(_authorEnMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HadithBook map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithBook(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      authorAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_ar'],
      )!,
      authorEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}author_en'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  $HadithBooksTable createAlias(String alias) {
    return $HadithBooksTable(attachedDatabase, alias);
  }
}

class HadithBook extends DataClass implements Insertable<HadithBook> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String authorAr;
  final String authorEn;
  final int sourceId;
  const HadithBook({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.authorAr,
    required this.authorEn,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['author_ar'] = Variable<String>(authorAr);
    map['author_en'] = Variable<String>(authorEn);
    map['source_id'] = Variable<int>(sourceId);
    return map;
  }

  HadithBooksCompanion toCompanion(bool nullToAbsent) {
    return HadithBooksCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      authorAr: Value(authorAr),
      authorEn: Value(authorEn),
      sourceId: Value(sourceId),
    );
  }

  factory HadithBook.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithBook(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      authorAr: serializer.fromJson<String>(json['authorAr']),
      authorEn: serializer.fromJson<String>(json['authorEn']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'authorAr': serializer.toJson<String>(authorAr),
      'authorEn': serializer.toJson<String>(authorEn),
      'sourceId': serializer.toJson<int>(sourceId),
    };
  }

  HadithBook copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    String? authorAr,
    String? authorEn,
    int? sourceId,
  }) => HadithBook(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    authorAr: authorAr ?? this.authorAr,
    authorEn: authorEn ?? this.authorEn,
    sourceId: sourceId ?? this.sourceId,
  );
  HadithBook copyWithCompanion(HadithBooksCompanion data) {
    return HadithBook(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      authorAr: data.authorAr.present ? data.authorAr.value : this.authorAr,
      authorEn: data.authorEn.present ? data.authorEn.value : this.authorEn,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithBook(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('authorAr: $authorAr, ')
          ..write('authorEn: $authorEn, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, slug, nameAr, nameEn, authorAr, authorEn, sourceId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithBook &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.authorAr == this.authorAr &&
          other.authorEn == this.authorEn &&
          other.sourceId == this.sourceId);
}

class HadithBooksCompanion extends UpdateCompanion<HadithBook> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> authorAr;
  final Value<String> authorEn;
  final Value<int> sourceId;
  const HadithBooksCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.authorAr = const Value.absent(),
    this.authorEn = const Value.absent(),
    this.sourceId = const Value.absent(),
  });
  HadithBooksCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    required String authorAr,
    required String authorEn,
    required int sourceId,
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       authorAr = Value(authorAr),
       authorEn = Value(authorEn),
       sourceId = Value(sourceId);
  static Insertable<HadithBook> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? authorAr,
    Expression<String>? authorEn,
    Expression<int>? sourceId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (authorAr != null) 'author_ar': authorAr,
      if (authorEn != null) 'author_en': authorEn,
      if (sourceId != null) 'source_id': sourceId,
    });
  }

  HadithBooksCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? authorAr,
    Value<String>? authorEn,
    Value<int>? sourceId,
  }) {
    return HadithBooksCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      authorAr: authorAr ?? this.authorAr,
      authorEn: authorEn ?? this.authorEn,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (authorAr.present) {
      map['author_ar'] = Variable<String>(authorAr.value);
    }
    if (authorEn.present) {
      map['author_en'] = Variable<String>(authorEn.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithBooksCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('authorAr: $authorAr, ')
          ..write('authorEn: $authorEn, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }
}

class $HadithEntriesTable extends HadithEntries
    with TableInfo<$HadithEntriesTable, HadithEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithEntriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bookIdMeta = const VerificationMeta('bookId');
  @override
  late final GeneratedColumn<int> bookId = GeneratedColumn<int>(
    'book_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES hadith_books (id)',
    ),
  );
  static const VerificationMeta _hadithNumberMeta = const VerificationMeta(
    'hadithNumber',
  );
  @override
  late final GeneratedColumn<String> hadithNumber = GeneratedColumn<String>(
    'hadith_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _chapterArMeta = const VerificationMeta(
    'chapterAr',
  );
  @override
  late final GeneratedColumn<String> chapterAr = GeneratedColumn<String>(
    'chapter_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chapterEnMeta = const VerificationMeta(
    'chapterEn',
  );
  @override
  late final GeneratedColumn<String> chapterEn = GeneratedColumn<String>(
    'chapter_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _narratorArMeta = const VerificationMeta(
    'narratorAr',
  );
  @override
  late final GeneratedColumn<String> narratorAr = GeneratedColumn<String>(
    'narrator_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _narratorEnMeta = const VerificationMeta(
    'narratorEn',
  );
  @override
  late final GeneratedColumn<String> narratorEn = GeneratedColumn<String>(
    'narrator_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hadithTextArMeta = const VerificationMeta(
    'hadithTextAr',
  );
  @override
  late final GeneratedColumn<String> hadithTextAr = GeneratedColumn<String>(
    'hadith_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hadithTextEnMeta = const VerificationMeta(
    'hadithTextEn',
  );
  @override
  late final GeneratedColumn<String> hadithTextEn = GeneratedColumn<String>(
    'hadith_text_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleArMeta = const VerificationMeta(
    'titleAr',
  );
  @override
  late final GeneratedColumn<String> titleAr = GeneratedColumn<String>(
    'title_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleEnMeta = const VerificationMeta(
    'titleEn',
  );
  @override
  late final GeneratedColumn<String> titleEn = GeneratedColumn<String>(
    'title_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _explanationArMeta = const VerificationMeta(
    'explanationAr',
  );
  @override
  late final GeneratedColumn<String> explanationAr = GeneratedColumn<String>(
    'explanation_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _explanationEnMeta = const VerificationMeta(
    'explanationEn',
  );
  @override
  late final GeneratedColumn<String> explanationEn = GeneratedColumn<String>(
    'explanation_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceArMeta = const VerificationMeta(
    'referenceAr',
  );
  @override
  late final GeneratedColumn<String> referenceAr = GeneratedColumn<String>(
    'reference_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takhrijArMeta = const VerificationMeta(
    'takhrijAr',
  );
  @override
  late final GeneratedColumn<String> takhrijAr = GeneratedColumn<String>(
    'takhrij_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationStatusMeta = const VerificationMeta(
    'translationStatus',
  );
  @override
  late final GeneratedColumn<String> translationStatus =
      GeneratedColumn<String>(
        'translation_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('untranslated'),
      );
  static const VerificationMeta _searchTextArMeta = const VerificationMeta(
    'searchTextAr',
  );
  @override
  late final GeneratedColumn<String> searchTextAr = GeneratedColumn<String>(
    'search_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _searchTextEnMeta = const VerificationMeta(
    'searchTextEn',
  );
  @override
  late final GeneratedColumn<String> searchTextEn = GeneratedColumn<String>(
    'search_text_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bookId,
    hadithNumber,
    chapterAr,
    chapterEn,
    narratorAr,
    narratorEn,
    hadithTextAr,
    hadithTextEn,
    titleAr,
    titleEn,
    explanationAr,
    explanationEn,
    referenceAr,
    takhrijAr,
    translationStatus,
    searchTextAr,
    searchTextEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('book_id')) {
      context.handle(
        _bookIdMeta,
        bookId.isAcceptableOrUnknown(data['book_id']!, _bookIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bookIdMeta);
    }
    if (data.containsKey('hadith_number')) {
      context.handle(
        _hadithNumberMeta,
        hadithNumber.isAcceptableOrUnknown(
          data['hadith_number']!,
          _hadithNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hadithNumberMeta);
    }
    if (data.containsKey('chapter_ar')) {
      context.handle(
        _chapterArMeta,
        chapterAr.isAcceptableOrUnknown(data['chapter_ar']!, _chapterArMeta),
      );
    }
    if (data.containsKey('chapter_en')) {
      context.handle(
        _chapterEnMeta,
        chapterEn.isAcceptableOrUnknown(data['chapter_en']!, _chapterEnMeta),
      );
    }
    if (data.containsKey('narrator_ar')) {
      context.handle(
        _narratorArMeta,
        narratorAr.isAcceptableOrUnknown(data['narrator_ar']!, _narratorArMeta),
      );
    }
    if (data.containsKey('narrator_en')) {
      context.handle(
        _narratorEnMeta,
        narratorEn.isAcceptableOrUnknown(data['narrator_en']!, _narratorEnMeta),
      );
    }
    if (data.containsKey('hadith_text_ar')) {
      context.handle(
        _hadithTextArMeta,
        hadithTextAr.isAcceptableOrUnknown(
          data['hadith_text_ar']!,
          _hadithTextArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hadithTextArMeta);
    }
    if (data.containsKey('hadith_text_en')) {
      context.handle(
        _hadithTextEnMeta,
        hadithTextEn.isAcceptableOrUnknown(
          data['hadith_text_en']!,
          _hadithTextEnMeta,
        ),
      );
    }
    if (data.containsKey('title_ar')) {
      context.handle(
        _titleArMeta,
        titleAr.isAcceptableOrUnknown(data['title_ar']!, _titleArMeta),
      );
    }
    if (data.containsKey('title_en')) {
      context.handle(
        _titleEnMeta,
        titleEn.isAcceptableOrUnknown(data['title_en']!, _titleEnMeta),
      );
    }
    if (data.containsKey('explanation_ar')) {
      context.handle(
        _explanationArMeta,
        explanationAr.isAcceptableOrUnknown(
          data['explanation_ar']!,
          _explanationArMeta,
        ),
      );
    }
    if (data.containsKey('explanation_en')) {
      context.handle(
        _explanationEnMeta,
        explanationEn.isAcceptableOrUnknown(
          data['explanation_en']!,
          _explanationEnMeta,
        ),
      );
    }
    if (data.containsKey('reference_ar')) {
      context.handle(
        _referenceArMeta,
        referenceAr.isAcceptableOrUnknown(
          data['reference_ar']!,
          _referenceArMeta,
        ),
      );
    }
    if (data.containsKey('takhrij_ar')) {
      context.handle(
        _takhrijArMeta,
        takhrijAr.isAcceptableOrUnknown(data['takhrij_ar']!, _takhrijArMeta),
      );
    }
    if (data.containsKey('translation_status')) {
      context.handle(
        _translationStatusMeta,
        translationStatus.isAcceptableOrUnknown(
          data['translation_status']!,
          _translationStatusMeta,
        ),
      );
    }
    if (data.containsKey('search_text_ar')) {
      context.handle(
        _searchTextArMeta,
        searchTextAr.isAcceptableOrUnknown(
          data['search_text_ar']!,
          _searchTextArMeta,
        ),
      );
    }
    if (data.containsKey('search_text_en')) {
      context.handle(
        _searchTextEnMeta,
        searchTextEn.isAcceptableOrUnknown(
          data['search_text_en']!,
          _searchTextEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {bookId, hadithNumber},
  ];
  @override
  HadithEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bookId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}book_id'],
      )!,
      hadithNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hadith_number'],
      )!,
      chapterAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_ar'],
      ),
      chapterEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chapter_en'],
      ),
      narratorAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}narrator_ar'],
      ),
      narratorEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}narrator_en'],
      ),
      hadithTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hadith_text_ar'],
      )!,
      hadithTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hadith_text_en'],
      ),
      titleAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_ar'],
      ),
      titleEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_en'],
      ),
      explanationAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_ar'],
      ),
      explanationEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_en'],
      ),
      referenceAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference_ar'],
      ),
      takhrijAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}takhrij_ar'],
      ),
      translationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_status'],
      )!,
      searchTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_ar'],
      )!,
      searchTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_en'],
      )!,
    );
  }

  @override
  $HadithEntriesTable createAlias(String alias) {
    return $HadithEntriesTable(attachedDatabase, alias);
  }
}

class HadithEntry extends DataClass implements Insertable<HadithEntry> {
  final int id;
  final int bookId;
  final String hadithNumber;
  final String? chapterAr;
  final String? chapterEn;
  final String? narratorAr;
  final String? narratorEn;
  final String hadithTextAr;
  final String? hadithTextEn;
  final String? titleAr;
  final String? titleEn;
  final String? explanationAr;
  final String? explanationEn;
  final String? referenceAr;
  final String? takhrijAr;
  final String translationStatus;
  final String searchTextAr;
  final String searchTextEn;
  const HadithEntry({
    required this.id,
    required this.bookId,
    required this.hadithNumber,
    this.chapterAr,
    this.chapterEn,
    this.narratorAr,
    this.narratorEn,
    required this.hadithTextAr,
    this.hadithTextEn,
    this.titleAr,
    this.titleEn,
    this.explanationAr,
    this.explanationEn,
    this.referenceAr,
    this.takhrijAr,
    required this.translationStatus,
    required this.searchTextAr,
    required this.searchTextEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['book_id'] = Variable<int>(bookId);
    map['hadith_number'] = Variable<String>(hadithNumber);
    if (!nullToAbsent || chapterAr != null) {
      map['chapter_ar'] = Variable<String>(chapterAr);
    }
    if (!nullToAbsent || chapterEn != null) {
      map['chapter_en'] = Variable<String>(chapterEn);
    }
    if (!nullToAbsent || narratorAr != null) {
      map['narrator_ar'] = Variable<String>(narratorAr);
    }
    if (!nullToAbsent || narratorEn != null) {
      map['narrator_en'] = Variable<String>(narratorEn);
    }
    map['hadith_text_ar'] = Variable<String>(hadithTextAr);
    if (!nullToAbsent || hadithTextEn != null) {
      map['hadith_text_en'] = Variable<String>(hadithTextEn);
    }
    if (!nullToAbsent || titleAr != null) {
      map['title_ar'] = Variable<String>(titleAr);
    }
    if (!nullToAbsent || titleEn != null) {
      map['title_en'] = Variable<String>(titleEn);
    }
    if (!nullToAbsent || explanationAr != null) {
      map['explanation_ar'] = Variable<String>(explanationAr);
    }
    if (!nullToAbsent || explanationEn != null) {
      map['explanation_en'] = Variable<String>(explanationEn);
    }
    if (!nullToAbsent || referenceAr != null) {
      map['reference_ar'] = Variable<String>(referenceAr);
    }
    if (!nullToAbsent || takhrijAr != null) {
      map['takhrij_ar'] = Variable<String>(takhrijAr);
    }
    map['translation_status'] = Variable<String>(translationStatus);
    map['search_text_ar'] = Variable<String>(searchTextAr);
    map['search_text_en'] = Variable<String>(searchTextEn);
    return map;
  }

  HadithEntriesCompanion toCompanion(bool nullToAbsent) {
    return HadithEntriesCompanion(
      id: Value(id),
      bookId: Value(bookId),
      hadithNumber: Value(hadithNumber),
      chapterAr: chapterAr == null && nullToAbsent
          ? const Value.absent()
          : Value(chapterAr),
      chapterEn: chapterEn == null && nullToAbsent
          ? const Value.absent()
          : Value(chapterEn),
      narratorAr: narratorAr == null && nullToAbsent
          ? const Value.absent()
          : Value(narratorAr),
      narratorEn: narratorEn == null && nullToAbsent
          ? const Value.absent()
          : Value(narratorEn),
      hadithTextAr: Value(hadithTextAr),
      hadithTextEn: hadithTextEn == null && nullToAbsent
          ? const Value.absent()
          : Value(hadithTextEn),
      titleAr: titleAr == null && nullToAbsent
          ? const Value.absent()
          : Value(titleAr),
      titleEn: titleEn == null && nullToAbsent
          ? const Value.absent()
          : Value(titleEn),
      explanationAr: explanationAr == null && nullToAbsent
          ? const Value.absent()
          : Value(explanationAr),
      explanationEn: explanationEn == null && nullToAbsent
          ? const Value.absent()
          : Value(explanationEn),
      referenceAr: referenceAr == null && nullToAbsent
          ? const Value.absent()
          : Value(referenceAr),
      takhrijAr: takhrijAr == null && nullToAbsent
          ? const Value.absent()
          : Value(takhrijAr),
      translationStatus: Value(translationStatus),
      searchTextAr: Value(searchTextAr),
      searchTextEn: Value(searchTextEn),
    );
  }

  factory HadithEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithEntry(
      id: serializer.fromJson<int>(json['id']),
      bookId: serializer.fromJson<int>(json['bookId']),
      hadithNumber: serializer.fromJson<String>(json['hadithNumber']),
      chapterAr: serializer.fromJson<String?>(json['chapterAr']),
      chapterEn: serializer.fromJson<String?>(json['chapterEn']),
      narratorAr: serializer.fromJson<String?>(json['narratorAr']),
      narratorEn: serializer.fromJson<String?>(json['narratorEn']),
      hadithTextAr: serializer.fromJson<String>(json['hadithTextAr']),
      hadithTextEn: serializer.fromJson<String?>(json['hadithTextEn']),
      titleAr: serializer.fromJson<String?>(json['titleAr']),
      titleEn: serializer.fromJson<String?>(json['titleEn']),
      explanationAr: serializer.fromJson<String?>(json['explanationAr']),
      explanationEn: serializer.fromJson<String?>(json['explanationEn']),
      referenceAr: serializer.fromJson<String?>(json['referenceAr']),
      takhrijAr: serializer.fromJson<String?>(json['takhrijAr']),
      translationStatus: serializer.fromJson<String>(json['translationStatus']),
      searchTextAr: serializer.fromJson<String>(json['searchTextAr']),
      searchTextEn: serializer.fromJson<String>(json['searchTextEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bookId': serializer.toJson<int>(bookId),
      'hadithNumber': serializer.toJson<String>(hadithNumber),
      'chapterAr': serializer.toJson<String?>(chapterAr),
      'chapterEn': serializer.toJson<String?>(chapterEn),
      'narratorAr': serializer.toJson<String?>(narratorAr),
      'narratorEn': serializer.toJson<String?>(narratorEn),
      'hadithTextAr': serializer.toJson<String>(hadithTextAr),
      'hadithTextEn': serializer.toJson<String?>(hadithTextEn),
      'titleAr': serializer.toJson<String?>(titleAr),
      'titleEn': serializer.toJson<String?>(titleEn),
      'explanationAr': serializer.toJson<String?>(explanationAr),
      'explanationEn': serializer.toJson<String?>(explanationEn),
      'referenceAr': serializer.toJson<String?>(referenceAr),
      'takhrijAr': serializer.toJson<String?>(takhrijAr),
      'translationStatus': serializer.toJson<String>(translationStatus),
      'searchTextAr': serializer.toJson<String>(searchTextAr),
      'searchTextEn': serializer.toJson<String>(searchTextEn),
    };
  }

  HadithEntry copyWith({
    int? id,
    int? bookId,
    String? hadithNumber,
    Value<String?> chapterAr = const Value.absent(),
    Value<String?> chapterEn = const Value.absent(),
    Value<String?> narratorAr = const Value.absent(),
    Value<String?> narratorEn = const Value.absent(),
    String? hadithTextAr,
    Value<String?> hadithTextEn = const Value.absent(),
    Value<String?> titleAr = const Value.absent(),
    Value<String?> titleEn = const Value.absent(),
    Value<String?> explanationAr = const Value.absent(),
    Value<String?> explanationEn = const Value.absent(),
    Value<String?> referenceAr = const Value.absent(),
    Value<String?> takhrijAr = const Value.absent(),
    String? translationStatus,
    String? searchTextAr,
    String? searchTextEn,
  }) => HadithEntry(
    id: id ?? this.id,
    bookId: bookId ?? this.bookId,
    hadithNumber: hadithNumber ?? this.hadithNumber,
    chapterAr: chapterAr.present ? chapterAr.value : this.chapterAr,
    chapterEn: chapterEn.present ? chapterEn.value : this.chapterEn,
    narratorAr: narratorAr.present ? narratorAr.value : this.narratorAr,
    narratorEn: narratorEn.present ? narratorEn.value : this.narratorEn,
    hadithTextAr: hadithTextAr ?? this.hadithTextAr,
    hadithTextEn: hadithTextEn.present ? hadithTextEn.value : this.hadithTextEn,
    titleAr: titleAr.present ? titleAr.value : this.titleAr,
    titleEn: titleEn.present ? titleEn.value : this.titleEn,
    explanationAr: explanationAr.present
        ? explanationAr.value
        : this.explanationAr,
    explanationEn: explanationEn.present
        ? explanationEn.value
        : this.explanationEn,
    referenceAr: referenceAr.present ? referenceAr.value : this.referenceAr,
    takhrijAr: takhrijAr.present ? takhrijAr.value : this.takhrijAr,
    translationStatus: translationStatus ?? this.translationStatus,
    searchTextAr: searchTextAr ?? this.searchTextAr,
    searchTextEn: searchTextEn ?? this.searchTextEn,
  );
  HadithEntry copyWithCompanion(HadithEntriesCompanion data) {
    return HadithEntry(
      id: data.id.present ? data.id.value : this.id,
      bookId: data.bookId.present ? data.bookId.value : this.bookId,
      hadithNumber: data.hadithNumber.present
          ? data.hadithNumber.value
          : this.hadithNumber,
      chapterAr: data.chapterAr.present ? data.chapterAr.value : this.chapterAr,
      chapterEn: data.chapterEn.present ? data.chapterEn.value : this.chapterEn,
      narratorAr: data.narratorAr.present
          ? data.narratorAr.value
          : this.narratorAr,
      narratorEn: data.narratorEn.present
          ? data.narratorEn.value
          : this.narratorEn,
      hadithTextAr: data.hadithTextAr.present
          ? data.hadithTextAr.value
          : this.hadithTextAr,
      hadithTextEn: data.hadithTextEn.present
          ? data.hadithTextEn.value
          : this.hadithTextEn,
      titleAr: data.titleAr.present ? data.titleAr.value : this.titleAr,
      titleEn: data.titleEn.present ? data.titleEn.value : this.titleEn,
      explanationAr: data.explanationAr.present
          ? data.explanationAr.value
          : this.explanationAr,
      explanationEn: data.explanationEn.present
          ? data.explanationEn.value
          : this.explanationEn,
      referenceAr: data.referenceAr.present
          ? data.referenceAr.value
          : this.referenceAr,
      takhrijAr: data.takhrijAr.present ? data.takhrijAr.value : this.takhrijAr,
      translationStatus: data.translationStatus.present
          ? data.translationStatus.value
          : this.translationStatus,
      searchTextAr: data.searchTextAr.present
          ? data.searchTextAr.value
          : this.searchTextAr,
      searchTextEn: data.searchTextEn.present
          ? data.searchTextEn.value
          : this.searchTextEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithEntry(')
          ..write('id: $id, ')
          ..write('bookId: $bookId, ')
          ..write('hadithNumber: $hadithNumber, ')
          ..write('chapterAr: $chapterAr, ')
          ..write('chapterEn: $chapterEn, ')
          ..write('narratorAr: $narratorAr, ')
          ..write('narratorEn: $narratorEn, ')
          ..write('hadithTextAr: $hadithTextAr, ')
          ..write('hadithTextEn: $hadithTextEn, ')
          ..write('titleAr: $titleAr, ')
          ..write('titleEn: $titleEn, ')
          ..write('explanationAr: $explanationAr, ')
          ..write('explanationEn: $explanationEn, ')
          ..write('referenceAr: $referenceAr, ')
          ..write('takhrijAr: $takhrijAr, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bookId,
    hadithNumber,
    chapterAr,
    chapterEn,
    narratorAr,
    narratorEn,
    hadithTextAr,
    hadithTextEn,
    titleAr,
    titleEn,
    explanationAr,
    explanationEn,
    referenceAr,
    takhrijAr,
    translationStatus,
    searchTextAr,
    searchTextEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithEntry &&
          other.id == this.id &&
          other.bookId == this.bookId &&
          other.hadithNumber == this.hadithNumber &&
          other.chapterAr == this.chapterAr &&
          other.chapterEn == this.chapterEn &&
          other.narratorAr == this.narratorAr &&
          other.narratorEn == this.narratorEn &&
          other.hadithTextAr == this.hadithTextAr &&
          other.hadithTextEn == this.hadithTextEn &&
          other.titleAr == this.titleAr &&
          other.titleEn == this.titleEn &&
          other.explanationAr == this.explanationAr &&
          other.explanationEn == this.explanationEn &&
          other.referenceAr == this.referenceAr &&
          other.takhrijAr == this.takhrijAr &&
          other.translationStatus == this.translationStatus &&
          other.searchTextAr == this.searchTextAr &&
          other.searchTextEn == this.searchTextEn);
}

class HadithEntriesCompanion extends UpdateCompanion<HadithEntry> {
  final Value<int> id;
  final Value<int> bookId;
  final Value<String> hadithNumber;
  final Value<String?> chapterAr;
  final Value<String?> chapterEn;
  final Value<String?> narratorAr;
  final Value<String?> narratorEn;
  final Value<String> hadithTextAr;
  final Value<String?> hadithTextEn;
  final Value<String?> titleAr;
  final Value<String?> titleEn;
  final Value<String?> explanationAr;
  final Value<String?> explanationEn;
  final Value<String?> referenceAr;
  final Value<String?> takhrijAr;
  final Value<String> translationStatus;
  final Value<String> searchTextAr;
  final Value<String> searchTextEn;
  const HadithEntriesCompanion({
    this.id = const Value.absent(),
    this.bookId = const Value.absent(),
    this.hadithNumber = const Value.absent(),
    this.chapterAr = const Value.absent(),
    this.chapterEn = const Value.absent(),
    this.narratorAr = const Value.absent(),
    this.narratorEn = const Value.absent(),
    this.hadithTextAr = const Value.absent(),
    this.hadithTextEn = const Value.absent(),
    this.titleAr = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.explanationAr = const Value.absent(),
    this.explanationEn = const Value.absent(),
    this.referenceAr = const Value.absent(),
    this.takhrijAr = const Value.absent(),
    this.translationStatus = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  });
  HadithEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int bookId,
    required String hadithNumber,
    this.chapterAr = const Value.absent(),
    this.chapterEn = const Value.absent(),
    this.narratorAr = const Value.absent(),
    this.narratorEn = const Value.absent(),
    required String hadithTextAr,
    this.hadithTextEn = const Value.absent(),
    this.titleAr = const Value.absent(),
    this.titleEn = const Value.absent(),
    this.explanationAr = const Value.absent(),
    this.explanationEn = const Value.absent(),
    this.referenceAr = const Value.absent(),
    this.takhrijAr = const Value.absent(),
    this.translationStatus = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  }) : bookId = Value(bookId),
       hadithNumber = Value(hadithNumber),
       hadithTextAr = Value(hadithTextAr);
  static Insertable<HadithEntry> custom({
    Expression<int>? id,
    Expression<int>? bookId,
    Expression<String>? hadithNumber,
    Expression<String>? chapterAr,
    Expression<String>? chapterEn,
    Expression<String>? narratorAr,
    Expression<String>? narratorEn,
    Expression<String>? hadithTextAr,
    Expression<String>? hadithTextEn,
    Expression<String>? titleAr,
    Expression<String>? titleEn,
    Expression<String>? explanationAr,
    Expression<String>? explanationEn,
    Expression<String>? referenceAr,
    Expression<String>? takhrijAr,
    Expression<String>? translationStatus,
    Expression<String>? searchTextAr,
    Expression<String>? searchTextEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bookId != null) 'book_id': bookId,
      if (hadithNumber != null) 'hadith_number': hadithNumber,
      if (chapterAr != null) 'chapter_ar': chapterAr,
      if (chapterEn != null) 'chapter_en': chapterEn,
      if (narratorAr != null) 'narrator_ar': narratorAr,
      if (narratorEn != null) 'narrator_en': narratorEn,
      if (hadithTextAr != null) 'hadith_text_ar': hadithTextAr,
      if (hadithTextEn != null) 'hadith_text_en': hadithTextEn,
      if (titleAr != null) 'title_ar': titleAr,
      if (titleEn != null) 'title_en': titleEn,
      if (explanationAr != null) 'explanation_ar': explanationAr,
      if (explanationEn != null) 'explanation_en': explanationEn,
      if (referenceAr != null) 'reference_ar': referenceAr,
      if (takhrijAr != null) 'takhrij_ar': takhrijAr,
      if (translationStatus != null) 'translation_status': translationStatus,
      if (searchTextAr != null) 'search_text_ar': searchTextAr,
      if (searchTextEn != null) 'search_text_en': searchTextEn,
    });
  }

  HadithEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? bookId,
    Value<String>? hadithNumber,
    Value<String?>? chapterAr,
    Value<String?>? chapterEn,
    Value<String?>? narratorAr,
    Value<String?>? narratorEn,
    Value<String>? hadithTextAr,
    Value<String?>? hadithTextEn,
    Value<String?>? titleAr,
    Value<String?>? titleEn,
    Value<String?>? explanationAr,
    Value<String?>? explanationEn,
    Value<String?>? referenceAr,
    Value<String?>? takhrijAr,
    Value<String>? translationStatus,
    Value<String>? searchTextAr,
    Value<String>? searchTextEn,
  }) {
    return HadithEntriesCompanion(
      id: id ?? this.id,
      bookId: bookId ?? this.bookId,
      hadithNumber: hadithNumber ?? this.hadithNumber,
      chapterAr: chapterAr ?? this.chapterAr,
      chapterEn: chapterEn ?? this.chapterEn,
      narratorAr: narratorAr ?? this.narratorAr,
      narratorEn: narratorEn ?? this.narratorEn,
      hadithTextAr: hadithTextAr ?? this.hadithTextAr,
      hadithTextEn: hadithTextEn ?? this.hadithTextEn,
      titleAr: titleAr ?? this.titleAr,
      titleEn: titleEn ?? this.titleEn,
      explanationAr: explanationAr ?? this.explanationAr,
      explanationEn: explanationEn ?? this.explanationEn,
      referenceAr: referenceAr ?? this.referenceAr,
      takhrijAr: takhrijAr ?? this.takhrijAr,
      translationStatus: translationStatus ?? this.translationStatus,
      searchTextAr: searchTextAr ?? this.searchTextAr,
      searchTextEn: searchTextEn ?? this.searchTextEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bookId.present) {
      map['book_id'] = Variable<int>(bookId.value);
    }
    if (hadithNumber.present) {
      map['hadith_number'] = Variable<String>(hadithNumber.value);
    }
    if (chapterAr.present) {
      map['chapter_ar'] = Variable<String>(chapterAr.value);
    }
    if (chapterEn.present) {
      map['chapter_en'] = Variable<String>(chapterEn.value);
    }
    if (narratorAr.present) {
      map['narrator_ar'] = Variable<String>(narratorAr.value);
    }
    if (narratorEn.present) {
      map['narrator_en'] = Variable<String>(narratorEn.value);
    }
    if (hadithTextAr.present) {
      map['hadith_text_ar'] = Variable<String>(hadithTextAr.value);
    }
    if (hadithTextEn.present) {
      map['hadith_text_en'] = Variable<String>(hadithTextEn.value);
    }
    if (titleAr.present) {
      map['title_ar'] = Variable<String>(titleAr.value);
    }
    if (titleEn.present) {
      map['title_en'] = Variable<String>(titleEn.value);
    }
    if (explanationAr.present) {
      map['explanation_ar'] = Variable<String>(explanationAr.value);
    }
    if (explanationEn.present) {
      map['explanation_en'] = Variable<String>(explanationEn.value);
    }
    if (referenceAr.present) {
      map['reference_ar'] = Variable<String>(referenceAr.value);
    }
    if (takhrijAr.present) {
      map['takhrij_ar'] = Variable<String>(takhrijAr.value);
    }
    if (translationStatus.present) {
      map['translation_status'] = Variable<String>(translationStatus.value);
    }
    if (searchTextAr.present) {
      map['search_text_ar'] = Variable<String>(searchTextAr.value);
    }
    if (searchTextEn.present) {
      map['search_text_en'] = Variable<String>(searchTextEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithEntriesCompanion(')
          ..write('id: $id, ')
          ..write('bookId: $bookId, ')
          ..write('hadithNumber: $hadithNumber, ')
          ..write('chapterAr: $chapterAr, ')
          ..write('chapterEn: $chapterEn, ')
          ..write('narratorAr: $narratorAr, ')
          ..write('narratorEn: $narratorEn, ')
          ..write('hadithTextAr: $hadithTextAr, ')
          ..write('hadithTextEn: $hadithTextEn, ')
          ..write('titleAr: $titleAr, ')
          ..write('titleEn: $titleEn, ')
          ..write('explanationAr: $explanationAr, ')
          ..write('explanationEn: $explanationEn, ')
          ..write('referenceAr: $referenceAr, ')
          ..write('takhrijAr: $takhrijAr, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }
}

class $HadithGradingsTable extends HadithGradings
    with TableInfo<$HadithGradingsTable, HadithGrading> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithGradingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hadithIdMeta = const VerificationMeta(
    'hadithId',
  );
  @override
  late final GeneratedColumn<int> hadithId = GeneratedColumn<int>(
    'hadith_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES hadith (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _gradeArMeta = const VerificationMeta(
    'gradeAr',
  );
  @override
  late final GeneratedColumn<String> gradeAr = GeneratedColumn<String>(
    'grade_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeEnMeta = const VerificationMeta(
    'gradeEn',
  );
  @override
  late final GeneratedColumn<String> gradeEn = GeneratedColumn<String>(
    'grade_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gradedByArMeta = const VerificationMeta(
    'gradedByAr',
  );
  @override
  late final GeneratedColumn<String> gradedByAr = GeneratedColumn<String>(
    'graded_by_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradedByEnMeta = const VerificationMeta(
    'gradedByEn',
  );
  @override
  late final GeneratedColumn<String> gradedByEn = GeneratedColumn<String>(
    'graded_by_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _gradingSourceRefMeta = const VerificationMeta(
    'gradingSourceRef',
  );
  @override
  late final GeneratedColumn<String> gradingSourceRef = GeneratedColumn<String>(
    'grading_source_ref',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isVerifiedMeta = const VerificationMeta(
    'isVerified',
  );
  @override
  late final GeneratedColumn<bool> isVerified = GeneratedColumn<bool>(
    'is_verified',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_verified" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    hadithId,
    gradeAr,
    gradeEn,
    gradedByAr,
    gradedByEn,
    gradingSourceRef,
    isVerified,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_gradings';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithGrading> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hadith_id')) {
      context.handle(
        _hadithIdMeta,
        hadithId.isAcceptableOrUnknown(data['hadith_id']!, _hadithIdMeta),
      );
    } else if (isInserting) {
      context.missing(_hadithIdMeta);
    }
    if (data.containsKey('grade_ar')) {
      context.handle(
        _gradeArMeta,
        gradeAr.isAcceptableOrUnknown(data['grade_ar']!, _gradeArMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeArMeta);
    }
    if (data.containsKey('grade_en')) {
      context.handle(
        _gradeEnMeta,
        gradeEn.isAcceptableOrUnknown(data['grade_en']!, _gradeEnMeta),
      );
    }
    if (data.containsKey('graded_by_ar')) {
      context.handle(
        _gradedByArMeta,
        gradedByAr.isAcceptableOrUnknown(
          data['graded_by_ar']!,
          _gradedByArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gradedByArMeta);
    }
    if (data.containsKey('graded_by_en')) {
      context.handle(
        _gradedByEnMeta,
        gradedByEn.isAcceptableOrUnknown(
          data['graded_by_en']!,
          _gradedByEnMeta,
        ),
      );
    }
    if (data.containsKey('grading_source_ref')) {
      context.handle(
        _gradingSourceRefMeta,
        gradingSourceRef.isAcceptableOrUnknown(
          data['grading_source_ref']!,
          _gradingSourceRefMeta,
        ),
      );
    }
    if (data.containsKey('is_verified')) {
      context.handle(
        _isVerifiedMeta,
        isVerified.isAcceptableOrUnknown(data['is_verified']!, _isVerifiedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HadithGrading map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithGrading(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hadithId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hadith_id'],
      )!,
      gradeAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade_ar'],
      )!,
      gradeEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade_en'],
      ),
      gradedByAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}graded_by_ar'],
      )!,
      gradedByEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}graded_by_en'],
      ),
      gradingSourceRef: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grading_source_ref'],
      ),
      isVerified: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_verified'],
      )!,
    );
  }

  @override
  $HadithGradingsTable createAlias(String alias) {
    return $HadithGradingsTable(attachedDatabase, alias);
  }
}

class HadithGrading extends DataClass implements Insertable<HadithGrading> {
  final int id;
  final int hadithId;
  final String gradeAr;
  final String? gradeEn;
  final String gradedByAr;
  final String? gradedByEn;
  final String? gradingSourceRef;
  final bool isVerified;
  const HadithGrading({
    required this.id,
    required this.hadithId,
    required this.gradeAr,
    this.gradeEn,
    required this.gradedByAr,
    this.gradedByEn,
    this.gradingSourceRef,
    required this.isVerified,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hadith_id'] = Variable<int>(hadithId);
    map['grade_ar'] = Variable<String>(gradeAr);
    if (!nullToAbsent || gradeEn != null) {
      map['grade_en'] = Variable<String>(gradeEn);
    }
    map['graded_by_ar'] = Variable<String>(gradedByAr);
    if (!nullToAbsent || gradedByEn != null) {
      map['graded_by_en'] = Variable<String>(gradedByEn);
    }
    if (!nullToAbsent || gradingSourceRef != null) {
      map['grading_source_ref'] = Variable<String>(gradingSourceRef);
    }
    map['is_verified'] = Variable<bool>(isVerified);
    return map;
  }

  HadithGradingsCompanion toCompanion(bool nullToAbsent) {
    return HadithGradingsCompanion(
      id: Value(id),
      hadithId: Value(hadithId),
      gradeAr: Value(gradeAr),
      gradeEn: gradeEn == null && nullToAbsent
          ? const Value.absent()
          : Value(gradeEn),
      gradedByAr: Value(gradedByAr),
      gradedByEn: gradedByEn == null && nullToAbsent
          ? const Value.absent()
          : Value(gradedByEn),
      gradingSourceRef: gradingSourceRef == null && nullToAbsent
          ? const Value.absent()
          : Value(gradingSourceRef),
      isVerified: Value(isVerified),
    );
  }

  factory HadithGrading.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithGrading(
      id: serializer.fromJson<int>(json['id']),
      hadithId: serializer.fromJson<int>(json['hadithId']),
      gradeAr: serializer.fromJson<String>(json['gradeAr']),
      gradeEn: serializer.fromJson<String?>(json['gradeEn']),
      gradedByAr: serializer.fromJson<String>(json['gradedByAr']),
      gradedByEn: serializer.fromJson<String?>(json['gradedByEn']),
      gradingSourceRef: serializer.fromJson<String?>(json['gradingSourceRef']),
      isVerified: serializer.fromJson<bool>(json['isVerified']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hadithId': serializer.toJson<int>(hadithId),
      'gradeAr': serializer.toJson<String>(gradeAr),
      'gradeEn': serializer.toJson<String?>(gradeEn),
      'gradedByAr': serializer.toJson<String>(gradedByAr),
      'gradedByEn': serializer.toJson<String?>(gradedByEn),
      'gradingSourceRef': serializer.toJson<String?>(gradingSourceRef),
      'isVerified': serializer.toJson<bool>(isVerified),
    };
  }

  HadithGrading copyWith({
    int? id,
    int? hadithId,
    String? gradeAr,
    Value<String?> gradeEn = const Value.absent(),
    String? gradedByAr,
    Value<String?> gradedByEn = const Value.absent(),
    Value<String?> gradingSourceRef = const Value.absent(),
    bool? isVerified,
  }) => HadithGrading(
    id: id ?? this.id,
    hadithId: hadithId ?? this.hadithId,
    gradeAr: gradeAr ?? this.gradeAr,
    gradeEn: gradeEn.present ? gradeEn.value : this.gradeEn,
    gradedByAr: gradedByAr ?? this.gradedByAr,
    gradedByEn: gradedByEn.present ? gradedByEn.value : this.gradedByEn,
    gradingSourceRef: gradingSourceRef.present
        ? gradingSourceRef.value
        : this.gradingSourceRef,
    isVerified: isVerified ?? this.isVerified,
  );
  HadithGrading copyWithCompanion(HadithGradingsCompanion data) {
    return HadithGrading(
      id: data.id.present ? data.id.value : this.id,
      hadithId: data.hadithId.present ? data.hadithId.value : this.hadithId,
      gradeAr: data.gradeAr.present ? data.gradeAr.value : this.gradeAr,
      gradeEn: data.gradeEn.present ? data.gradeEn.value : this.gradeEn,
      gradedByAr: data.gradedByAr.present
          ? data.gradedByAr.value
          : this.gradedByAr,
      gradedByEn: data.gradedByEn.present
          ? data.gradedByEn.value
          : this.gradedByEn,
      gradingSourceRef: data.gradingSourceRef.present
          ? data.gradingSourceRef.value
          : this.gradingSourceRef,
      isVerified: data.isVerified.present
          ? data.isVerified.value
          : this.isVerified,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithGrading(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('gradeAr: $gradeAr, ')
          ..write('gradeEn: $gradeEn, ')
          ..write('gradedByAr: $gradedByAr, ')
          ..write('gradedByEn: $gradedByEn, ')
          ..write('gradingSourceRef: $gradingSourceRef, ')
          ..write('isVerified: $isVerified')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    hadithId,
    gradeAr,
    gradeEn,
    gradedByAr,
    gradedByEn,
    gradingSourceRef,
    isVerified,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithGrading &&
          other.id == this.id &&
          other.hadithId == this.hadithId &&
          other.gradeAr == this.gradeAr &&
          other.gradeEn == this.gradeEn &&
          other.gradedByAr == this.gradedByAr &&
          other.gradedByEn == this.gradedByEn &&
          other.gradingSourceRef == this.gradingSourceRef &&
          other.isVerified == this.isVerified);
}

class HadithGradingsCompanion extends UpdateCompanion<HadithGrading> {
  final Value<int> id;
  final Value<int> hadithId;
  final Value<String> gradeAr;
  final Value<String?> gradeEn;
  final Value<String> gradedByAr;
  final Value<String?> gradedByEn;
  final Value<String?> gradingSourceRef;
  final Value<bool> isVerified;
  const HadithGradingsCompanion({
    this.id = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.gradeAr = const Value.absent(),
    this.gradeEn = const Value.absent(),
    this.gradedByAr = const Value.absent(),
    this.gradedByEn = const Value.absent(),
    this.gradingSourceRef = const Value.absent(),
    this.isVerified = const Value.absent(),
  });
  HadithGradingsCompanion.insert({
    this.id = const Value.absent(),
    required int hadithId,
    required String gradeAr,
    this.gradeEn = const Value.absent(),
    required String gradedByAr,
    this.gradedByEn = const Value.absent(),
    this.gradingSourceRef = const Value.absent(),
    this.isVerified = const Value.absent(),
  }) : hadithId = Value(hadithId),
       gradeAr = Value(gradeAr),
       gradedByAr = Value(gradedByAr);
  static Insertable<HadithGrading> custom({
    Expression<int>? id,
    Expression<int>? hadithId,
    Expression<String>? gradeAr,
    Expression<String>? gradeEn,
    Expression<String>? gradedByAr,
    Expression<String>? gradedByEn,
    Expression<String>? gradingSourceRef,
    Expression<bool>? isVerified,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hadithId != null) 'hadith_id': hadithId,
      if (gradeAr != null) 'grade_ar': gradeAr,
      if (gradeEn != null) 'grade_en': gradeEn,
      if (gradedByAr != null) 'graded_by_ar': gradedByAr,
      if (gradedByEn != null) 'graded_by_en': gradedByEn,
      if (gradingSourceRef != null) 'grading_source_ref': gradingSourceRef,
      if (isVerified != null) 'is_verified': isVerified,
    });
  }

  HadithGradingsCompanion copyWith({
    Value<int>? id,
    Value<int>? hadithId,
    Value<String>? gradeAr,
    Value<String?>? gradeEn,
    Value<String>? gradedByAr,
    Value<String?>? gradedByEn,
    Value<String?>? gradingSourceRef,
    Value<bool>? isVerified,
  }) {
    return HadithGradingsCompanion(
      id: id ?? this.id,
      hadithId: hadithId ?? this.hadithId,
      gradeAr: gradeAr ?? this.gradeAr,
      gradeEn: gradeEn ?? this.gradeEn,
      gradedByAr: gradedByAr ?? this.gradedByAr,
      gradedByEn: gradedByEn ?? this.gradedByEn,
      gradingSourceRef: gradingSourceRef ?? this.gradingSourceRef,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (hadithId.present) {
      map['hadith_id'] = Variable<int>(hadithId.value);
    }
    if (gradeAr.present) {
      map['grade_ar'] = Variable<String>(gradeAr.value);
    }
    if (gradeEn.present) {
      map['grade_en'] = Variable<String>(gradeEn.value);
    }
    if (gradedByAr.present) {
      map['graded_by_ar'] = Variable<String>(gradedByAr.value);
    }
    if (gradedByEn.present) {
      map['graded_by_en'] = Variable<String>(gradedByEn.value);
    }
    if (gradingSourceRef.present) {
      map['grading_source_ref'] = Variable<String>(gradingSourceRef.value);
    }
    if (isVerified.present) {
      map['is_verified'] = Variable<bool>(isVerified.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithGradingsCompanion(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('gradeAr: $gradeAr, ')
          ..write('gradeEn: $gradeEn, ')
          ..write('gradedByAr: $gradedByAr, ')
          ..write('gradedByEn: $gradedByEn, ')
          ..write('gradingSourceRef: $gradingSourceRef, ')
          ..write('isVerified: $isVerified')
          ..write(')'))
        .toString();
  }
}

class $HadithExplanationsTable extends HadithExplanations
    with TableInfo<$HadithExplanationsTable, HadithExplanation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HadithExplanationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _hadithIdMeta = const VerificationMeta(
    'hadithId',
  );
  @override
  late final GeneratedColumn<int> hadithId = GeneratedColumn<int>(
    'hadith_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES hadith (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _explanationTextArMeta = const VerificationMeta(
    'explanationTextAr',
  );
  @override
  late final GeneratedColumn<String> explanationTextAr =
      GeneratedColumn<String>(
        'explanation_text_ar',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _scholarArMeta = const VerificationMeta(
    'scholarAr',
  );
  @override
  late final GeneratedColumn<String> scholarAr = GeneratedColumn<String>(
    'scholar_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bookTitleArMeta = const VerificationMeta(
    'bookTitleAr',
  );
  @override
  late final GeneratedColumn<String> bookTitleAr = GeneratedColumn<String>(
    'book_title_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _volumePageMeta = const VerificationMeta(
    'volumePage',
  );
  @override
  late final GeneratedColumn<String> volumePage = GeneratedColumn<String>(
    'volume_page',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    hadithId,
    explanationTextAr,
    scholarAr,
    bookTitleAr,
    volumePage,
    sourceId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hadith_explanations';
  @override
  VerificationContext validateIntegrity(
    Insertable<HadithExplanation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('hadith_id')) {
      context.handle(
        _hadithIdMeta,
        hadithId.isAcceptableOrUnknown(data['hadith_id']!, _hadithIdMeta),
      );
    } else if (isInserting) {
      context.missing(_hadithIdMeta);
    }
    if (data.containsKey('explanation_text_ar')) {
      context.handle(
        _explanationTextArMeta,
        explanationTextAr.isAcceptableOrUnknown(
          data['explanation_text_ar']!,
          _explanationTextArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_explanationTextArMeta);
    }
    if (data.containsKey('scholar_ar')) {
      context.handle(
        _scholarArMeta,
        scholarAr.isAcceptableOrUnknown(data['scholar_ar']!, _scholarArMeta),
      );
    } else if (isInserting) {
      context.missing(_scholarArMeta);
    }
    if (data.containsKey('book_title_ar')) {
      context.handle(
        _bookTitleArMeta,
        bookTitleAr.isAcceptableOrUnknown(
          data['book_title_ar']!,
          _bookTitleArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_bookTitleArMeta);
    }
    if (data.containsKey('volume_page')) {
      context.handle(
        _volumePageMeta,
        volumePage.isAcceptableOrUnknown(data['volume_page']!, _volumePageMeta),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HadithExplanation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HadithExplanation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hadithId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hadith_id'],
      )!,
      explanationTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}explanation_text_ar'],
      )!,
      scholarAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}scholar_ar'],
      )!,
      bookTitleAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_title_ar'],
      )!,
      volumePage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}volume_page'],
      ),
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
    );
  }

  @override
  $HadithExplanationsTable createAlias(String alias) {
    return $HadithExplanationsTable(attachedDatabase, alias);
  }
}

class HadithExplanation extends DataClass
    implements Insertable<HadithExplanation> {
  final int id;
  final int hadithId;
  final String explanationTextAr;
  final String scholarAr;
  final String bookTitleAr;
  final String? volumePage;
  final int sourceId;
  const HadithExplanation({
    required this.id,
    required this.hadithId,
    required this.explanationTextAr,
    required this.scholarAr,
    required this.bookTitleAr,
    this.volumePage,
    required this.sourceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['hadith_id'] = Variable<int>(hadithId);
    map['explanation_text_ar'] = Variable<String>(explanationTextAr);
    map['scholar_ar'] = Variable<String>(scholarAr);
    map['book_title_ar'] = Variable<String>(bookTitleAr);
    if (!nullToAbsent || volumePage != null) {
      map['volume_page'] = Variable<String>(volumePage);
    }
    map['source_id'] = Variable<int>(sourceId);
    return map;
  }

  HadithExplanationsCompanion toCompanion(bool nullToAbsent) {
    return HadithExplanationsCompanion(
      id: Value(id),
      hadithId: Value(hadithId),
      explanationTextAr: Value(explanationTextAr),
      scholarAr: Value(scholarAr),
      bookTitleAr: Value(bookTitleAr),
      volumePage: volumePage == null && nullToAbsent
          ? const Value.absent()
          : Value(volumePage),
      sourceId: Value(sourceId),
    );
  }

  factory HadithExplanation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HadithExplanation(
      id: serializer.fromJson<int>(json['id']),
      hadithId: serializer.fromJson<int>(json['hadithId']),
      explanationTextAr: serializer.fromJson<String>(json['explanationTextAr']),
      scholarAr: serializer.fromJson<String>(json['scholarAr']),
      bookTitleAr: serializer.fromJson<String>(json['bookTitleAr']),
      volumePage: serializer.fromJson<String?>(json['volumePage']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hadithId': serializer.toJson<int>(hadithId),
      'explanationTextAr': serializer.toJson<String>(explanationTextAr),
      'scholarAr': serializer.toJson<String>(scholarAr),
      'bookTitleAr': serializer.toJson<String>(bookTitleAr),
      'volumePage': serializer.toJson<String?>(volumePage),
      'sourceId': serializer.toJson<int>(sourceId),
    };
  }

  HadithExplanation copyWith({
    int? id,
    int? hadithId,
    String? explanationTextAr,
    String? scholarAr,
    String? bookTitleAr,
    Value<String?> volumePage = const Value.absent(),
    int? sourceId,
  }) => HadithExplanation(
    id: id ?? this.id,
    hadithId: hadithId ?? this.hadithId,
    explanationTextAr: explanationTextAr ?? this.explanationTextAr,
    scholarAr: scholarAr ?? this.scholarAr,
    bookTitleAr: bookTitleAr ?? this.bookTitleAr,
    volumePage: volumePage.present ? volumePage.value : this.volumePage,
    sourceId: sourceId ?? this.sourceId,
  );
  HadithExplanation copyWithCompanion(HadithExplanationsCompanion data) {
    return HadithExplanation(
      id: data.id.present ? data.id.value : this.id,
      hadithId: data.hadithId.present ? data.hadithId.value : this.hadithId,
      explanationTextAr: data.explanationTextAr.present
          ? data.explanationTextAr.value
          : this.explanationTextAr,
      scholarAr: data.scholarAr.present ? data.scholarAr.value : this.scholarAr,
      bookTitleAr: data.bookTitleAr.present
          ? data.bookTitleAr.value
          : this.bookTitleAr,
      volumePage: data.volumePage.present
          ? data.volumePage.value
          : this.volumePage,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HadithExplanation(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('explanationTextAr: $explanationTextAr, ')
          ..write('scholarAr: $scholarAr, ')
          ..write('bookTitleAr: $bookTitleAr, ')
          ..write('volumePage: $volumePage, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    hadithId,
    explanationTextAr,
    scholarAr,
    bookTitleAr,
    volumePage,
    sourceId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HadithExplanation &&
          other.id == this.id &&
          other.hadithId == this.hadithId &&
          other.explanationTextAr == this.explanationTextAr &&
          other.scholarAr == this.scholarAr &&
          other.bookTitleAr == this.bookTitleAr &&
          other.volumePage == this.volumePage &&
          other.sourceId == this.sourceId);
}

class HadithExplanationsCompanion extends UpdateCompanion<HadithExplanation> {
  final Value<int> id;
  final Value<int> hadithId;
  final Value<String> explanationTextAr;
  final Value<String> scholarAr;
  final Value<String> bookTitleAr;
  final Value<String?> volumePage;
  final Value<int> sourceId;
  const HadithExplanationsCompanion({
    this.id = const Value.absent(),
    this.hadithId = const Value.absent(),
    this.explanationTextAr = const Value.absent(),
    this.scholarAr = const Value.absent(),
    this.bookTitleAr = const Value.absent(),
    this.volumePage = const Value.absent(),
    this.sourceId = const Value.absent(),
  });
  HadithExplanationsCompanion.insert({
    this.id = const Value.absent(),
    required int hadithId,
    required String explanationTextAr,
    required String scholarAr,
    required String bookTitleAr,
    this.volumePage = const Value.absent(),
    required int sourceId,
  }) : hadithId = Value(hadithId),
       explanationTextAr = Value(explanationTextAr),
       scholarAr = Value(scholarAr),
       bookTitleAr = Value(bookTitleAr),
       sourceId = Value(sourceId);
  static Insertable<HadithExplanation> custom({
    Expression<int>? id,
    Expression<int>? hadithId,
    Expression<String>? explanationTextAr,
    Expression<String>? scholarAr,
    Expression<String>? bookTitleAr,
    Expression<String>? volumePage,
    Expression<int>? sourceId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hadithId != null) 'hadith_id': hadithId,
      if (explanationTextAr != null) 'explanation_text_ar': explanationTextAr,
      if (scholarAr != null) 'scholar_ar': scholarAr,
      if (bookTitleAr != null) 'book_title_ar': bookTitleAr,
      if (volumePage != null) 'volume_page': volumePage,
      if (sourceId != null) 'source_id': sourceId,
    });
  }

  HadithExplanationsCompanion copyWith({
    Value<int>? id,
    Value<int>? hadithId,
    Value<String>? explanationTextAr,
    Value<String>? scholarAr,
    Value<String>? bookTitleAr,
    Value<String?>? volumePage,
    Value<int>? sourceId,
  }) {
    return HadithExplanationsCompanion(
      id: id ?? this.id,
      hadithId: hadithId ?? this.hadithId,
      explanationTextAr: explanationTextAr ?? this.explanationTextAr,
      scholarAr: scholarAr ?? this.scholarAr,
      bookTitleAr: bookTitleAr ?? this.bookTitleAr,
      volumePage: volumePage ?? this.volumePage,
      sourceId: sourceId ?? this.sourceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (hadithId.present) {
      map['hadith_id'] = Variable<int>(hadithId.value);
    }
    if (explanationTextAr.present) {
      map['explanation_text_ar'] = Variable<String>(explanationTextAr.value);
    }
    if (scholarAr.present) {
      map['scholar_ar'] = Variable<String>(scholarAr.value);
    }
    if (bookTitleAr.present) {
      map['book_title_ar'] = Variable<String>(bookTitleAr.value);
    }
    if (volumePage.present) {
      map['volume_page'] = Variable<String>(volumePage.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HadithExplanationsCompanion(')
          ..write('id: $id, ')
          ..write('hadithId: $hadithId, ')
          ..write('explanationTextAr: $explanationTextAr, ')
          ..write('scholarAr: $scholarAr, ')
          ..write('bookTitleAr: $bookTitleAr, ')
          ..write('volumePage: $volumePage, ')
          ..write('sourceId: $sourceId')
          ..write(')'))
        .toString();
  }
}

class $IslamicWisdomCategoriesTable extends IslamicWisdomCategories
    with TableInfo<$IslamicWisdomCategoriesTable, IslamicWisdomCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IslamicWisdomCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    nameAr,
    nameEn,
    icon,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'islamic_wisdom_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<IslamicWisdomCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IslamicWisdomCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IslamicWisdomCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $IslamicWisdomCategoriesTable createAlias(String alias) {
    return $IslamicWisdomCategoriesTable(attachedDatabase, alias);
  }
}

class IslamicWisdomCategory extends DataClass
    implements Insertable<IslamicWisdomCategory> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String icon;
  final int sortOrder;
  const IslamicWisdomCategory({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.icon,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['icon'] = Variable<String>(icon);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  IslamicWisdomCategoriesCompanion toCompanion(bool nullToAbsent) {
    return IslamicWisdomCategoriesCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      icon: Value(icon),
      sortOrder: Value(sortOrder),
    );
  }

  factory IslamicWisdomCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IslamicWisdomCategory(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      icon: serializer.fromJson<String>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'icon': serializer.toJson<String>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  IslamicWisdomCategory copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    String? icon,
    int? sortOrder,
  }) => IslamicWisdomCategory(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    icon: icon ?? this.icon,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  IslamicWisdomCategory copyWithCompanion(
    IslamicWisdomCategoriesCompanion data,
  ) {
    return IslamicWisdomCategory(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IslamicWisdomCategory(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, slug, nameAr, nameEn, icon, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IslamicWisdomCategory &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder);
}

class IslamicWisdomCategoriesCompanion
    extends UpdateCompanion<IslamicWisdomCategory> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> icon;
  final Value<int> sortOrder;
  const IslamicWisdomCategoriesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  IslamicWisdomCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    required String icon,
    this.sortOrder = const Value.absent(),
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       icon = Value(icon);
  static Insertable<IslamicWisdomCategory> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? icon,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  IslamicWisdomCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? icon,
    Value<int>? sortOrder,
  }) {
    return IslamicWisdomCategoriesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IslamicWisdomCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $IslamicSayingsTable extends IslamicSayings
    with TableInfo<$IslamicSayingsTable, IslamicSaying> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IslamicSayingsTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_wisdom_categories (id)',
    ),
  );
  static const VerificationMeta _sayingTextArMeta = const VerificationMeta(
    'sayingTextAr',
  );
  @override
  late final GeneratedColumn<String> sayingTextAr = GeneratedColumn<String>(
    'saying_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sayingTextEnMeta = const VerificationMeta(
    'sayingTextEn',
  );
  @override
  late final GeneratedColumn<String> sayingTextEn = GeneratedColumn<String>(
    'saying_text_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _speakerArMeta = const VerificationMeta(
    'speakerAr',
  );
  @override
  late final GeneratedColumn<String> speakerAr = GeneratedColumn<String>(
    'speaker_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _speakerEnMeta = const VerificationMeta(
    'speakerEn',
  );
  @override
  late final GeneratedColumn<String> speakerEn = GeneratedColumn<String>(
    'speaker_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bookTitleArMeta = const VerificationMeta(
    'bookTitleAr',
  );
  @override
  late final GeneratedColumn<String> bookTitleAr = GeneratedColumn<String>(
    'book_title_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _volumePageMeta = const VerificationMeta(
    'volumePage',
  );
  @override
  late final GeneratedColumn<String> volumePage = GeneratedColumn<String>(
    'volume_page',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _attributionStatusMeta = const VerificationMeta(
    'attributionStatus',
  );
  @override
  late final GeneratedColumn<String> attributionStatus =
      GeneratedColumn<String>(
        'attribution_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('verified'),
      );
  static const VerificationMeta _translationStatusMeta = const VerificationMeta(
    'translationStatus',
  );
  @override
  late final GeneratedColumn<String> translationStatus =
      GeneratedColumn<String>(
        'translation_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('untranslated'),
      );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  static const VerificationMeta _searchTextArMeta = const VerificationMeta(
    'searchTextAr',
  );
  @override
  late final GeneratedColumn<String> searchTextAr = GeneratedColumn<String>(
    'search_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _searchTextEnMeta = const VerificationMeta(
    'searchTextEn',
  );
  @override
  late final GeneratedColumn<String> searchTextEn = GeneratedColumn<String>(
    'search_text_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    sayingTextAr,
    sayingTextEn,
    speakerAr,
    speakerEn,
    bookTitleAr,
    volumePage,
    attributionStatus,
    translationStatus,
    sourceId,
    searchTextAr,
    searchTextEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'islamic_sayings';
  @override
  VerificationContext validateIntegrity(
    Insertable<IslamicSaying> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('saying_text_ar')) {
      context.handle(
        _sayingTextArMeta,
        sayingTextAr.isAcceptableOrUnknown(
          data['saying_text_ar']!,
          _sayingTextArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sayingTextArMeta);
    }
    if (data.containsKey('saying_text_en')) {
      context.handle(
        _sayingTextEnMeta,
        sayingTextEn.isAcceptableOrUnknown(
          data['saying_text_en']!,
          _sayingTextEnMeta,
        ),
      );
    }
    if (data.containsKey('speaker_ar')) {
      context.handle(
        _speakerArMeta,
        speakerAr.isAcceptableOrUnknown(data['speaker_ar']!, _speakerArMeta),
      );
    }
    if (data.containsKey('speaker_en')) {
      context.handle(
        _speakerEnMeta,
        speakerEn.isAcceptableOrUnknown(data['speaker_en']!, _speakerEnMeta),
      );
    }
    if (data.containsKey('book_title_ar')) {
      context.handle(
        _bookTitleArMeta,
        bookTitleAr.isAcceptableOrUnknown(
          data['book_title_ar']!,
          _bookTitleArMeta,
        ),
      );
    }
    if (data.containsKey('volume_page')) {
      context.handle(
        _volumePageMeta,
        volumePage.isAcceptableOrUnknown(data['volume_page']!, _volumePageMeta),
      );
    }
    if (data.containsKey('attribution_status')) {
      context.handle(
        _attributionStatusMeta,
        attributionStatus.isAcceptableOrUnknown(
          data['attribution_status']!,
          _attributionStatusMeta,
        ),
      );
    }
    if (data.containsKey('translation_status')) {
      context.handle(
        _translationStatusMeta,
        translationStatus.isAcceptableOrUnknown(
          data['translation_status']!,
          _translationStatusMeta,
        ),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('search_text_ar')) {
      context.handle(
        _searchTextArMeta,
        searchTextAr.isAcceptableOrUnknown(
          data['search_text_ar']!,
          _searchTextArMeta,
        ),
      );
    }
    if (data.containsKey('search_text_en')) {
      context.handle(
        _searchTextEnMeta,
        searchTextEn.isAcceptableOrUnknown(
          data['search_text_en']!,
          _searchTextEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IslamicSaying map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IslamicSaying(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      sayingTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}saying_text_ar'],
      )!,
      sayingTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}saying_text_en'],
      ),
      speakerAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}speaker_ar'],
      ),
      speakerEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}speaker_en'],
      ),
      bookTitleAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}book_title_ar'],
      ),
      volumePage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}volume_page'],
      ),
      attributionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_status'],
      )!,
      translationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_status'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      searchTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_ar'],
      )!,
      searchTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_en'],
      )!,
    );
  }

  @override
  $IslamicSayingsTable createAlias(String alias) {
    return $IslamicSayingsTable(attachedDatabase, alias);
  }
}

class IslamicSaying extends DataClass implements Insertable<IslamicSaying> {
  final int id;
  final int categoryId;
  final String sayingTextAr;
  final String? sayingTextEn;
  final String? speakerAr;
  final String? speakerEn;
  final String? bookTitleAr;
  final String? volumePage;
  final String attributionStatus;
  final String translationStatus;
  final int sourceId;
  final String searchTextAr;
  final String searchTextEn;
  const IslamicSaying({
    required this.id,
    required this.categoryId,
    required this.sayingTextAr,
    this.sayingTextEn,
    this.speakerAr,
    this.speakerEn,
    this.bookTitleAr,
    this.volumePage,
    required this.attributionStatus,
    required this.translationStatus,
    required this.sourceId,
    required this.searchTextAr,
    required this.searchTextEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    map['saying_text_ar'] = Variable<String>(sayingTextAr);
    if (!nullToAbsent || sayingTextEn != null) {
      map['saying_text_en'] = Variable<String>(sayingTextEn);
    }
    if (!nullToAbsent || speakerAr != null) {
      map['speaker_ar'] = Variable<String>(speakerAr);
    }
    if (!nullToAbsent || speakerEn != null) {
      map['speaker_en'] = Variable<String>(speakerEn);
    }
    if (!nullToAbsent || bookTitleAr != null) {
      map['book_title_ar'] = Variable<String>(bookTitleAr);
    }
    if (!nullToAbsent || volumePage != null) {
      map['volume_page'] = Variable<String>(volumePage);
    }
    map['attribution_status'] = Variable<String>(attributionStatus);
    map['translation_status'] = Variable<String>(translationStatus);
    map['source_id'] = Variable<int>(sourceId);
    map['search_text_ar'] = Variable<String>(searchTextAr);
    map['search_text_en'] = Variable<String>(searchTextEn);
    return map;
  }

  IslamicSayingsCompanion toCompanion(bool nullToAbsent) {
    return IslamicSayingsCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      sayingTextAr: Value(sayingTextAr),
      sayingTextEn: sayingTextEn == null && nullToAbsent
          ? const Value.absent()
          : Value(sayingTextEn),
      speakerAr: speakerAr == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerAr),
      speakerEn: speakerEn == null && nullToAbsent
          ? const Value.absent()
          : Value(speakerEn),
      bookTitleAr: bookTitleAr == null && nullToAbsent
          ? const Value.absent()
          : Value(bookTitleAr),
      volumePage: volumePage == null && nullToAbsent
          ? const Value.absent()
          : Value(volumePage),
      attributionStatus: Value(attributionStatus),
      translationStatus: Value(translationStatus),
      sourceId: Value(sourceId),
      searchTextAr: Value(searchTextAr),
      searchTextEn: Value(searchTextEn),
    );
  }

  factory IslamicSaying.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IslamicSaying(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      sayingTextAr: serializer.fromJson<String>(json['sayingTextAr']),
      sayingTextEn: serializer.fromJson<String?>(json['sayingTextEn']),
      speakerAr: serializer.fromJson<String?>(json['speakerAr']),
      speakerEn: serializer.fromJson<String?>(json['speakerEn']),
      bookTitleAr: serializer.fromJson<String?>(json['bookTitleAr']),
      volumePage: serializer.fromJson<String?>(json['volumePage']),
      attributionStatus: serializer.fromJson<String>(json['attributionStatus']),
      translationStatus: serializer.fromJson<String>(json['translationStatus']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      searchTextAr: serializer.fromJson<String>(json['searchTextAr']),
      searchTextEn: serializer.fromJson<String>(json['searchTextEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'sayingTextAr': serializer.toJson<String>(sayingTextAr),
      'sayingTextEn': serializer.toJson<String?>(sayingTextEn),
      'speakerAr': serializer.toJson<String?>(speakerAr),
      'speakerEn': serializer.toJson<String?>(speakerEn),
      'bookTitleAr': serializer.toJson<String?>(bookTitleAr),
      'volumePage': serializer.toJson<String?>(volumePage),
      'attributionStatus': serializer.toJson<String>(attributionStatus),
      'translationStatus': serializer.toJson<String>(translationStatus),
      'sourceId': serializer.toJson<int>(sourceId),
      'searchTextAr': serializer.toJson<String>(searchTextAr),
      'searchTextEn': serializer.toJson<String>(searchTextEn),
    };
  }

  IslamicSaying copyWith({
    int? id,
    int? categoryId,
    String? sayingTextAr,
    Value<String?> sayingTextEn = const Value.absent(),
    Value<String?> speakerAr = const Value.absent(),
    Value<String?> speakerEn = const Value.absent(),
    Value<String?> bookTitleAr = const Value.absent(),
    Value<String?> volumePage = const Value.absent(),
    String? attributionStatus,
    String? translationStatus,
    int? sourceId,
    String? searchTextAr,
    String? searchTextEn,
  }) => IslamicSaying(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    sayingTextAr: sayingTextAr ?? this.sayingTextAr,
    sayingTextEn: sayingTextEn.present ? sayingTextEn.value : this.sayingTextEn,
    speakerAr: speakerAr.present ? speakerAr.value : this.speakerAr,
    speakerEn: speakerEn.present ? speakerEn.value : this.speakerEn,
    bookTitleAr: bookTitleAr.present ? bookTitleAr.value : this.bookTitleAr,
    volumePage: volumePage.present ? volumePage.value : this.volumePage,
    attributionStatus: attributionStatus ?? this.attributionStatus,
    translationStatus: translationStatus ?? this.translationStatus,
    sourceId: sourceId ?? this.sourceId,
    searchTextAr: searchTextAr ?? this.searchTextAr,
    searchTextEn: searchTextEn ?? this.searchTextEn,
  );
  IslamicSaying copyWithCompanion(IslamicSayingsCompanion data) {
    return IslamicSaying(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      sayingTextAr: data.sayingTextAr.present
          ? data.sayingTextAr.value
          : this.sayingTextAr,
      sayingTextEn: data.sayingTextEn.present
          ? data.sayingTextEn.value
          : this.sayingTextEn,
      speakerAr: data.speakerAr.present ? data.speakerAr.value : this.speakerAr,
      speakerEn: data.speakerEn.present ? data.speakerEn.value : this.speakerEn,
      bookTitleAr: data.bookTitleAr.present
          ? data.bookTitleAr.value
          : this.bookTitleAr,
      volumePage: data.volumePage.present
          ? data.volumePage.value
          : this.volumePage,
      attributionStatus: data.attributionStatus.present
          ? data.attributionStatus.value
          : this.attributionStatus,
      translationStatus: data.translationStatus.present
          ? data.translationStatus.value
          : this.translationStatus,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      searchTextAr: data.searchTextAr.present
          ? data.searchTextAr.value
          : this.searchTextAr,
      searchTextEn: data.searchTextEn.present
          ? data.searchTextEn.value
          : this.searchTextEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IslamicSaying(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('sayingTextAr: $sayingTextAr, ')
          ..write('sayingTextEn: $sayingTextEn, ')
          ..write('speakerAr: $speakerAr, ')
          ..write('speakerEn: $speakerEn, ')
          ..write('bookTitleAr: $bookTitleAr, ')
          ..write('volumePage: $volumePage, ')
          ..write('attributionStatus: $attributionStatus, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('sourceId: $sourceId, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    sayingTextAr,
    sayingTextEn,
    speakerAr,
    speakerEn,
    bookTitleAr,
    volumePage,
    attributionStatus,
    translationStatus,
    sourceId,
    searchTextAr,
    searchTextEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IslamicSaying &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.sayingTextAr == this.sayingTextAr &&
          other.sayingTextEn == this.sayingTextEn &&
          other.speakerAr == this.speakerAr &&
          other.speakerEn == this.speakerEn &&
          other.bookTitleAr == this.bookTitleAr &&
          other.volumePage == this.volumePage &&
          other.attributionStatus == this.attributionStatus &&
          other.translationStatus == this.translationStatus &&
          other.sourceId == this.sourceId &&
          other.searchTextAr == this.searchTextAr &&
          other.searchTextEn == this.searchTextEn);
}

class IslamicSayingsCompanion extends UpdateCompanion<IslamicSaying> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<String> sayingTextAr;
  final Value<String?> sayingTextEn;
  final Value<String?> speakerAr;
  final Value<String?> speakerEn;
  final Value<String?> bookTitleAr;
  final Value<String?> volumePage;
  final Value<String> attributionStatus;
  final Value<String> translationStatus;
  final Value<int> sourceId;
  final Value<String> searchTextAr;
  final Value<String> searchTextEn;
  const IslamicSayingsCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.sayingTextAr = const Value.absent(),
    this.sayingTextEn = const Value.absent(),
    this.speakerAr = const Value.absent(),
    this.speakerEn = const Value.absent(),
    this.bookTitleAr = const Value.absent(),
    this.volumePage = const Value.absent(),
    this.attributionStatus = const Value.absent(),
    this.translationStatus = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  });
  IslamicSayingsCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    required String sayingTextAr,
    this.sayingTextEn = const Value.absent(),
    this.speakerAr = const Value.absent(),
    this.speakerEn = const Value.absent(),
    this.bookTitleAr = const Value.absent(),
    this.volumePage = const Value.absent(),
    this.attributionStatus = const Value.absent(),
    this.translationStatus = const Value.absent(),
    required int sourceId,
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  }) : categoryId = Value(categoryId),
       sayingTextAr = Value(sayingTextAr),
       sourceId = Value(sourceId);
  static Insertable<IslamicSaying> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<String>? sayingTextAr,
    Expression<String>? sayingTextEn,
    Expression<String>? speakerAr,
    Expression<String>? speakerEn,
    Expression<String>? bookTitleAr,
    Expression<String>? volumePage,
    Expression<String>? attributionStatus,
    Expression<String>? translationStatus,
    Expression<int>? sourceId,
    Expression<String>? searchTextAr,
    Expression<String>? searchTextEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (sayingTextAr != null) 'saying_text_ar': sayingTextAr,
      if (sayingTextEn != null) 'saying_text_en': sayingTextEn,
      if (speakerAr != null) 'speaker_ar': speakerAr,
      if (speakerEn != null) 'speaker_en': speakerEn,
      if (bookTitleAr != null) 'book_title_ar': bookTitleAr,
      if (volumePage != null) 'volume_page': volumePage,
      if (attributionStatus != null) 'attribution_status': attributionStatus,
      if (translationStatus != null) 'translation_status': translationStatus,
      if (sourceId != null) 'source_id': sourceId,
      if (searchTextAr != null) 'search_text_ar': searchTextAr,
      if (searchTextEn != null) 'search_text_en': searchTextEn,
    });
  }

  IslamicSayingsCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<String>? sayingTextAr,
    Value<String?>? sayingTextEn,
    Value<String?>? speakerAr,
    Value<String?>? speakerEn,
    Value<String?>? bookTitleAr,
    Value<String?>? volumePage,
    Value<String>? attributionStatus,
    Value<String>? translationStatus,
    Value<int>? sourceId,
    Value<String>? searchTextAr,
    Value<String>? searchTextEn,
  }) {
    return IslamicSayingsCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      sayingTextAr: sayingTextAr ?? this.sayingTextAr,
      sayingTextEn: sayingTextEn ?? this.sayingTextEn,
      speakerAr: speakerAr ?? this.speakerAr,
      speakerEn: speakerEn ?? this.speakerEn,
      bookTitleAr: bookTitleAr ?? this.bookTitleAr,
      volumePage: volumePage ?? this.volumePage,
      attributionStatus: attributionStatus ?? this.attributionStatus,
      translationStatus: translationStatus ?? this.translationStatus,
      sourceId: sourceId ?? this.sourceId,
      searchTextAr: searchTextAr ?? this.searchTextAr,
      searchTextEn: searchTextEn ?? this.searchTextEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (sayingTextAr.present) {
      map['saying_text_ar'] = Variable<String>(sayingTextAr.value);
    }
    if (sayingTextEn.present) {
      map['saying_text_en'] = Variable<String>(sayingTextEn.value);
    }
    if (speakerAr.present) {
      map['speaker_ar'] = Variable<String>(speakerAr.value);
    }
    if (speakerEn.present) {
      map['speaker_en'] = Variable<String>(speakerEn.value);
    }
    if (bookTitleAr.present) {
      map['book_title_ar'] = Variable<String>(bookTitleAr.value);
    }
    if (volumePage.present) {
      map['volume_page'] = Variable<String>(volumePage.value);
    }
    if (attributionStatus.present) {
      map['attribution_status'] = Variable<String>(attributionStatus.value);
    }
    if (translationStatus.present) {
      map['translation_status'] = Variable<String>(translationStatus.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (searchTextAr.present) {
      map['search_text_ar'] = Variable<String>(searchTextAr.value);
    }
    if (searchTextEn.present) {
      map['search_text_en'] = Variable<String>(searchTextEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IslamicSayingsCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('sayingTextAr: $sayingTextAr, ')
          ..write('sayingTextEn: $sayingTextEn, ')
          ..write('speakerAr: $speakerAr, ')
          ..write('speakerEn: $speakerEn, ')
          ..write('bookTitleAr: $bookTitleAr, ')
          ..write('volumePage: $volumePage, ')
          ..write('attributionStatus: $attributionStatus, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('sourceId: $sourceId, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }
}

class $AdhkarCategoriesTable extends AdhkarCategories
    with TableInfo<$AdhkarCategoriesTable, AdhkarCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdhkarCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    nameAr,
    nameEn,
    icon,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'adhkar_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdhkarCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdhkarCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdhkarCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $AdhkarCategoriesTable createAlias(String alias) {
    return $AdhkarCategoriesTable(attachedDatabase, alias);
  }
}

class AdhkarCategory extends DataClass implements Insertable<AdhkarCategory> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String icon;
  final int sortOrder;
  const AdhkarCategory({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.icon,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['icon'] = Variable<String>(icon);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  AdhkarCategoriesCompanion toCompanion(bool nullToAbsent) {
    return AdhkarCategoriesCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      icon: Value(icon),
      sortOrder: Value(sortOrder),
    );
  }

  factory AdhkarCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdhkarCategory(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      icon: serializer.fromJson<String>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'icon': serializer.toJson<String>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  AdhkarCategory copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    String? icon,
    int? sortOrder,
  }) => AdhkarCategory(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    icon: icon ?? this.icon,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  AdhkarCategory copyWithCompanion(AdhkarCategoriesCompanion data) {
    return AdhkarCategory(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdhkarCategory(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, slug, nameAr, nameEn, icon, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdhkarCategory &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder);
}

class AdhkarCategoriesCompanion extends UpdateCompanion<AdhkarCategory> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> icon;
  final Value<int> sortOrder;
  const AdhkarCategoriesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  AdhkarCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    required String icon,
    this.sortOrder = const Value.absent(),
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       icon = Value(icon);
  static Insertable<AdhkarCategory> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? icon,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  AdhkarCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? icon,
    Value<int>? sortOrder,
  }) {
    return AdhkarCategoriesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdhkarCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $AdhkarEntriesTable extends AdhkarEntries
    with TableInfo<$AdhkarEntriesTable, AdhkarEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdhkarEntriesTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES adhkar_categories (id)',
    ),
  );
  static const VerificationMeta _textArMeta = const VerificationMeta('textAr');
  @override
  late final GeneratedColumn<String> textAr = GeneratedColumn<String>(
    'text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textEnMeta = const VerificationMeta('textEn');
  @override
  late final GeneratedColumn<String> textEn = GeneratedColumn<String>(
    'text_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceArMeta = const VerificationMeta(
    'sourceAr',
  );
  @override
  late final GeneratedColumn<String> sourceAr = GeneratedColumn<String>(
    'source_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceEnMeta = const VerificationMeta(
    'sourceEn',
  );
  @override
  late final GeneratedColumn<String> sourceEn = GeneratedColumn<String>(
    'source_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _takhrijArMeta = const VerificationMeta(
    'takhrijAr',
  );
  @override
  late final GeneratedColumn<String> takhrijAr = GeneratedColumn<String>(
    'takhrij_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hadithGradeArMeta = const VerificationMeta(
    'hadithGradeAr',
  );
  @override
  late final GeneratedColumn<String> hadithGradeAr = GeneratedColumn<String>(
    'hadith_grade_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _repeatCountMeta = const VerificationMeta(
    'repeatCount',
  );
  @override
  late final GeneratedColumn<int> repeatCount = GeneratedColumn<int>(
    'repeat_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occasionArMeta = const VerificationMeta(
    'occasionAr',
  );
  @override
  late final GeneratedColumn<String> occasionAr = GeneratedColumn<String>(
    'occasion_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _briefNoteArMeta = const VerificationMeta(
    'briefNoteAr',
  );
  @override
  late final GeneratedColumn<String> briefNoteAr = GeneratedColumn<String>(
    'brief_note_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _translationStatusMeta = const VerificationMeta(
    'translationStatus',
  );
  @override
  late final GeneratedColumn<String> translationStatus =
      GeneratedColumn<String>(
        'translation_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('untranslated'),
      );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_sources (id)',
    ),
  );
  static const VerificationMeta _searchTextArMeta = const VerificationMeta(
    'searchTextAr',
  );
  @override
  late final GeneratedColumn<String> searchTextAr = GeneratedColumn<String>(
    'search_text_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _searchTextEnMeta = const VerificationMeta(
    'searchTextEn',
  );
  @override
  late final GeneratedColumn<String> searchTextEn = GeneratedColumn<String>(
    'search_text_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    categoryId,
    textAr,
    textEn,
    sourceAr,
    sourceEn,
    takhrijAr,
    hadithGradeAr,
    repeatCount,
    occasionAr,
    briefNoteAr,
    translationStatus,
    sourceId,
    searchTextAr,
    searchTextEn,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'adhkar';
  @override
  VerificationContext validateIntegrity(
    Insertable<AdhkarEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('text_ar')) {
      context.handle(
        _textArMeta,
        textAr.isAcceptableOrUnknown(data['text_ar']!, _textArMeta),
      );
    } else if (isInserting) {
      context.missing(_textArMeta);
    }
    if (data.containsKey('text_en')) {
      context.handle(
        _textEnMeta,
        textEn.isAcceptableOrUnknown(data['text_en']!, _textEnMeta),
      );
    }
    if (data.containsKey('source_ar')) {
      context.handle(
        _sourceArMeta,
        sourceAr.isAcceptableOrUnknown(data['source_ar']!, _sourceArMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceArMeta);
    }
    if (data.containsKey('source_en')) {
      context.handle(
        _sourceEnMeta,
        sourceEn.isAcceptableOrUnknown(data['source_en']!, _sourceEnMeta),
      );
    }
    if (data.containsKey('takhrij_ar')) {
      context.handle(
        _takhrijArMeta,
        takhrijAr.isAcceptableOrUnknown(data['takhrij_ar']!, _takhrijArMeta),
      );
    }
    if (data.containsKey('hadith_grade_ar')) {
      context.handle(
        _hadithGradeArMeta,
        hadithGradeAr.isAcceptableOrUnknown(
          data['hadith_grade_ar']!,
          _hadithGradeArMeta,
        ),
      );
    }
    if (data.containsKey('repeat_count')) {
      context.handle(
        _repeatCountMeta,
        repeatCount.isAcceptableOrUnknown(
          data['repeat_count']!,
          _repeatCountMeta,
        ),
      );
    }
    if (data.containsKey('occasion_ar')) {
      context.handle(
        _occasionArMeta,
        occasionAr.isAcceptableOrUnknown(data['occasion_ar']!, _occasionArMeta),
      );
    }
    if (data.containsKey('brief_note_ar')) {
      context.handle(
        _briefNoteArMeta,
        briefNoteAr.isAcceptableOrUnknown(
          data['brief_note_ar']!,
          _briefNoteArMeta,
        ),
      );
    }
    if (data.containsKey('translation_status')) {
      context.handle(
        _translationStatusMeta,
        translationStatus.isAcceptableOrUnknown(
          data['translation_status']!,
          _translationStatusMeta,
        ),
      );
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceIdMeta);
    }
    if (data.containsKey('search_text_ar')) {
      context.handle(
        _searchTextArMeta,
        searchTextAr.isAcceptableOrUnknown(
          data['search_text_ar']!,
          _searchTextArMeta,
        ),
      );
    }
    if (data.containsKey('search_text_en')) {
      context.handle(
        _searchTextEnMeta,
        searchTextEn.isAcceptableOrUnknown(
          data['search_text_en']!,
          _searchTextEnMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AdhkarEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AdhkarEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      textAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_ar'],
      )!,
      textEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}text_en'],
      ),
      sourceAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_ar'],
      )!,
      sourceEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_en'],
      ),
      takhrijAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}takhrij_ar'],
      ),
      hadithGradeAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hadith_grade_ar'],
      ),
      repeatCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repeat_count'],
      ),
      occasionAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occasion_ar'],
      ),
      briefNoteAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brief_note_ar'],
      ),
      translationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_status'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      )!,
      searchTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_ar'],
      )!,
      searchTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_en'],
      )!,
    );
  }

  @override
  $AdhkarEntriesTable createAlias(String alias) {
    return $AdhkarEntriesTable(attachedDatabase, alias);
  }
}

class AdhkarEntry extends DataClass implements Insertable<AdhkarEntry> {
  final int id;
  final int categoryId;
  final String textAr;
  final String? textEn;
  final String sourceAr;
  final String? sourceEn;
  final String? takhrijAr;
  final String? hadithGradeAr;
  final int? repeatCount;
  final String? occasionAr;
  final String? briefNoteAr;
  final String translationStatus;
  final int sourceId;
  final String searchTextAr;
  final String searchTextEn;
  const AdhkarEntry({
    required this.id,
    required this.categoryId,
    required this.textAr,
    this.textEn,
    required this.sourceAr,
    this.sourceEn,
    this.takhrijAr,
    this.hadithGradeAr,
    this.repeatCount,
    this.occasionAr,
    this.briefNoteAr,
    required this.translationStatus,
    required this.sourceId,
    required this.searchTextAr,
    required this.searchTextEn,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['category_id'] = Variable<int>(categoryId);
    map['text_ar'] = Variable<String>(textAr);
    if (!nullToAbsent || textEn != null) {
      map['text_en'] = Variable<String>(textEn);
    }
    map['source_ar'] = Variable<String>(sourceAr);
    if (!nullToAbsent || sourceEn != null) {
      map['source_en'] = Variable<String>(sourceEn);
    }
    if (!nullToAbsent || takhrijAr != null) {
      map['takhrij_ar'] = Variable<String>(takhrijAr);
    }
    if (!nullToAbsent || hadithGradeAr != null) {
      map['hadith_grade_ar'] = Variable<String>(hadithGradeAr);
    }
    if (!nullToAbsent || repeatCount != null) {
      map['repeat_count'] = Variable<int>(repeatCount);
    }
    if (!nullToAbsent || occasionAr != null) {
      map['occasion_ar'] = Variable<String>(occasionAr);
    }
    if (!nullToAbsent || briefNoteAr != null) {
      map['brief_note_ar'] = Variable<String>(briefNoteAr);
    }
    map['translation_status'] = Variable<String>(translationStatus);
    map['source_id'] = Variable<int>(sourceId);
    map['search_text_ar'] = Variable<String>(searchTextAr);
    map['search_text_en'] = Variable<String>(searchTextEn);
    return map;
  }

  AdhkarEntriesCompanion toCompanion(bool nullToAbsent) {
    return AdhkarEntriesCompanion(
      id: Value(id),
      categoryId: Value(categoryId),
      textAr: Value(textAr),
      textEn: textEn == null && nullToAbsent
          ? const Value.absent()
          : Value(textEn),
      sourceAr: Value(sourceAr),
      sourceEn: sourceEn == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceEn),
      takhrijAr: takhrijAr == null && nullToAbsent
          ? const Value.absent()
          : Value(takhrijAr),
      hadithGradeAr: hadithGradeAr == null && nullToAbsent
          ? const Value.absent()
          : Value(hadithGradeAr),
      repeatCount: repeatCount == null && nullToAbsent
          ? const Value.absent()
          : Value(repeatCount),
      occasionAr: occasionAr == null && nullToAbsent
          ? const Value.absent()
          : Value(occasionAr),
      briefNoteAr: briefNoteAr == null && nullToAbsent
          ? const Value.absent()
          : Value(briefNoteAr),
      translationStatus: Value(translationStatus),
      sourceId: Value(sourceId),
      searchTextAr: Value(searchTextAr),
      searchTextEn: Value(searchTextEn),
    );
  }

  factory AdhkarEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AdhkarEntry(
      id: serializer.fromJson<int>(json['id']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      textAr: serializer.fromJson<String>(json['textAr']),
      textEn: serializer.fromJson<String?>(json['textEn']),
      sourceAr: serializer.fromJson<String>(json['sourceAr']),
      sourceEn: serializer.fromJson<String?>(json['sourceEn']),
      takhrijAr: serializer.fromJson<String?>(json['takhrijAr']),
      hadithGradeAr: serializer.fromJson<String?>(json['hadithGradeAr']),
      repeatCount: serializer.fromJson<int?>(json['repeatCount']),
      occasionAr: serializer.fromJson<String?>(json['occasionAr']),
      briefNoteAr: serializer.fromJson<String?>(json['briefNoteAr']),
      translationStatus: serializer.fromJson<String>(json['translationStatus']),
      sourceId: serializer.fromJson<int>(json['sourceId']),
      searchTextAr: serializer.fromJson<String>(json['searchTextAr']),
      searchTextEn: serializer.fromJson<String>(json['searchTextEn']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'categoryId': serializer.toJson<int>(categoryId),
      'textAr': serializer.toJson<String>(textAr),
      'textEn': serializer.toJson<String?>(textEn),
      'sourceAr': serializer.toJson<String>(sourceAr),
      'sourceEn': serializer.toJson<String?>(sourceEn),
      'takhrijAr': serializer.toJson<String?>(takhrijAr),
      'hadithGradeAr': serializer.toJson<String?>(hadithGradeAr),
      'repeatCount': serializer.toJson<int?>(repeatCount),
      'occasionAr': serializer.toJson<String?>(occasionAr),
      'briefNoteAr': serializer.toJson<String?>(briefNoteAr),
      'translationStatus': serializer.toJson<String>(translationStatus),
      'sourceId': serializer.toJson<int>(sourceId),
      'searchTextAr': serializer.toJson<String>(searchTextAr),
      'searchTextEn': serializer.toJson<String>(searchTextEn),
    };
  }

  AdhkarEntry copyWith({
    int? id,
    int? categoryId,
    String? textAr,
    Value<String?> textEn = const Value.absent(),
    String? sourceAr,
    Value<String?> sourceEn = const Value.absent(),
    Value<String?> takhrijAr = const Value.absent(),
    Value<String?> hadithGradeAr = const Value.absent(),
    Value<int?> repeatCount = const Value.absent(),
    Value<String?> occasionAr = const Value.absent(),
    Value<String?> briefNoteAr = const Value.absent(),
    String? translationStatus,
    int? sourceId,
    String? searchTextAr,
    String? searchTextEn,
  }) => AdhkarEntry(
    id: id ?? this.id,
    categoryId: categoryId ?? this.categoryId,
    textAr: textAr ?? this.textAr,
    textEn: textEn.present ? textEn.value : this.textEn,
    sourceAr: sourceAr ?? this.sourceAr,
    sourceEn: sourceEn.present ? sourceEn.value : this.sourceEn,
    takhrijAr: takhrijAr.present ? takhrijAr.value : this.takhrijAr,
    hadithGradeAr: hadithGradeAr.present
        ? hadithGradeAr.value
        : this.hadithGradeAr,
    repeatCount: repeatCount.present ? repeatCount.value : this.repeatCount,
    occasionAr: occasionAr.present ? occasionAr.value : this.occasionAr,
    briefNoteAr: briefNoteAr.present ? briefNoteAr.value : this.briefNoteAr,
    translationStatus: translationStatus ?? this.translationStatus,
    sourceId: sourceId ?? this.sourceId,
    searchTextAr: searchTextAr ?? this.searchTextAr,
    searchTextEn: searchTextEn ?? this.searchTextEn,
  );
  AdhkarEntry copyWithCompanion(AdhkarEntriesCompanion data) {
    return AdhkarEntry(
      id: data.id.present ? data.id.value : this.id,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      textAr: data.textAr.present ? data.textAr.value : this.textAr,
      textEn: data.textEn.present ? data.textEn.value : this.textEn,
      sourceAr: data.sourceAr.present ? data.sourceAr.value : this.sourceAr,
      sourceEn: data.sourceEn.present ? data.sourceEn.value : this.sourceEn,
      takhrijAr: data.takhrijAr.present ? data.takhrijAr.value : this.takhrijAr,
      hadithGradeAr: data.hadithGradeAr.present
          ? data.hadithGradeAr.value
          : this.hadithGradeAr,
      repeatCount: data.repeatCount.present
          ? data.repeatCount.value
          : this.repeatCount,
      occasionAr: data.occasionAr.present
          ? data.occasionAr.value
          : this.occasionAr,
      briefNoteAr: data.briefNoteAr.present
          ? data.briefNoteAr.value
          : this.briefNoteAr,
      translationStatus: data.translationStatus.present
          ? data.translationStatus.value
          : this.translationStatus,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      searchTextAr: data.searchTextAr.present
          ? data.searchTextAr.value
          : this.searchTextAr,
      searchTextEn: data.searchTextEn.present
          ? data.searchTextEn.value
          : this.searchTextEn,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AdhkarEntry(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('textAr: $textAr, ')
          ..write('textEn: $textEn, ')
          ..write('sourceAr: $sourceAr, ')
          ..write('sourceEn: $sourceEn, ')
          ..write('takhrijAr: $takhrijAr, ')
          ..write('hadithGradeAr: $hadithGradeAr, ')
          ..write('repeatCount: $repeatCount, ')
          ..write('occasionAr: $occasionAr, ')
          ..write('briefNoteAr: $briefNoteAr, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('sourceId: $sourceId, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    categoryId,
    textAr,
    textEn,
    sourceAr,
    sourceEn,
    takhrijAr,
    hadithGradeAr,
    repeatCount,
    occasionAr,
    briefNoteAr,
    translationStatus,
    sourceId,
    searchTextAr,
    searchTextEn,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AdhkarEntry &&
          other.id == this.id &&
          other.categoryId == this.categoryId &&
          other.textAr == this.textAr &&
          other.textEn == this.textEn &&
          other.sourceAr == this.sourceAr &&
          other.sourceEn == this.sourceEn &&
          other.takhrijAr == this.takhrijAr &&
          other.hadithGradeAr == this.hadithGradeAr &&
          other.repeatCount == this.repeatCount &&
          other.occasionAr == this.occasionAr &&
          other.briefNoteAr == this.briefNoteAr &&
          other.translationStatus == this.translationStatus &&
          other.sourceId == this.sourceId &&
          other.searchTextAr == this.searchTextAr &&
          other.searchTextEn == this.searchTextEn);
}

class AdhkarEntriesCompanion extends UpdateCompanion<AdhkarEntry> {
  final Value<int> id;
  final Value<int> categoryId;
  final Value<String> textAr;
  final Value<String?> textEn;
  final Value<String> sourceAr;
  final Value<String?> sourceEn;
  final Value<String?> takhrijAr;
  final Value<String?> hadithGradeAr;
  final Value<int?> repeatCount;
  final Value<String?> occasionAr;
  final Value<String?> briefNoteAr;
  final Value<String> translationStatus;
  final Value<int> sourceId;
  final Value<String> searchTextAr;
  final Value<String> searchTextEn;
  const AdhkarEntriesCompanion({
    this.id = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.textAr = const Value.absent(),
    this.textEn = const Value.absent(),
    this.sourceAr = const Value.absent(),
    this.sourceEn = const Value.absent(),
    this.takhrijAr = const Value.absent(),
    this.hadithGradeAr = const Value.absent(),
    this.repeatCount = const Value.absent(),
    this.occasionAr = const Value.absent(),
    this.briefNoteAr = const Value.absent(),
    this.translationStatus = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  });
  AdhkarEntriesCompanion.insert({
    this.id = const Value.absent(),
    required int categoryId,
    required String textAr,
    this.textEn = const Value.absent(),
    required String sourceAr,
    this.sourceEn = const Value.absent(),
    this.takhrijAr = const Value.absent(),
    this.hadithGradeAr = const Value.absent(),
    this.repeatCount = const Value.absent(),
    this.occasionAr = const Value.absent(),
    this.briefNoteAr = const Value.absent(),
    this.translationStatus = const Value.absent(),
    required int sourceId,
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
  }) : categoryId = Value(categoryId),
       textAr = Value(textAr),
       sourceAr = Value(sourceAr),
       sourceId = Value(sourceId);
  static Insertable<AdhkarEntry> custom({
    Expression<int>? id,
    Expression<int>? categoryId,
    Expression<String>? textAr,
    Expression<String>? textEn,
    Expression<String>? sourceAr,
    Expression<String>? sourceEn,
    Expression<String>? takhrijAr,
    Expression<String>? hadithGradeAr,
    Expression<int>? repeatCount,
    Expression<String>? occasionAr,
    Expression<String>? briefNoteAr,
    Expression<String>? translationStatus,
    Expression<int>? sourceId,
    Expression<String>? searchTextAr,
    Expression<String>? searchTextEn,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (categoryId != null) 'category_id': categoryId,
      if (textAr != null) 'text_ar': textAr,
      if (textEn != null) 'text_en': textEn,
      if (sourceAr != null) 'source_ar': sourceAr,
      if (sourceEn != null) 'source_en': sourceEn,
      if (takhrijAr != null) 'takhrij_ar': takhrijAr,
      if (hadithGradeAr != null) 'hadith_grade_ar': hadithGradeAr,
      if (repeatCount != null) 'repeat_count': repeatCount,
      if (occasionAr != null) 'occasion_ar': occasionAr,
      if (briefNoteAr != null) 'brief_note_ar': briefNoteAr,
      if (translationStatus != null) 'translation_status': translationStatus,
      if (sourceId != null) 'source_id': sourceId,
      if (searchTextAr != null) 'search_text_ar': searchTextAr,
      if (searchTextEn != null) 'search_text_en': searchTextEn,
    });
  }

  AdhkarEntriesCompanion copyWith({
    Value<int>? id,
    Value<int>? categoryId,
    Value<String>? textAr,
    Value<String?>? textEn,
    Value<String>? sourceAr,
    Value<String?>? sourceEn,
    Value<String?>? takhrijAr,
    Value<String?>? hadithGradeAr,
    Value<int?>? repeatCount,
    Value<String?>? occasionAr,
    Value<String?>? briefNoteAr,
    Value<String>? translationStatus,
    Value<int>? sourceId,
    Value<String>? searchTextAr,
    Value<String>? searchTextEn,
  }) {
    return AdhkarEntriesCompanion(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      textAr: textAr ?? this.textAr,
      textEn: textEn ?? this.textEn,
      sourceAr: sourceAr ?? this.sourceAr,
      sourceEn: sourceEn ?? this.sourceEn,
      takhrijAr: takhrijAr ?? this.takhrijAr,
      hadithGradeAr: hadithGradeAr ?? this.hadithGradeAr,
      repeatCount: repeatCount ?? this.repeatCount,
      occasionAr: occasionAr ?? this.occasionAr,
      briefNoteAr: briefNoteAr ?? this.briefNoteAr,
      translationStatus: translationStatus ?? this.translationStatus,
      sourceId: sourceId ?? this.sourceId,
      searchTextAr: searchTextAr ?? this.searchTextAr,
      searchTextEn: searchTextEn ?? this.searchTextEn,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (textAr.present) {
      map['text_ar'] = Variable<String>(textAr.value);
    }
    if (textEn.present) {
      map['text_en'] = Variable<String>(textEn.value);
    }
    if (sourceAr.present) {
      map['source_ar'] = Variable<String>(sourceAr.value);
    }
    if (sourceEn.present) {
      map['source_en'] = Variable<String>(sourceEn.value);
    }
    if (takhrijAr.present) {
      map['takhrij_ar'] = Variable<String>(takhrijAr.value);
    }
    if (hadithGradeAr.present) {
      map['hadith_grade_ar'] = Variable<String>(hadithGradeAr.value);
    }
    if (repeatCount.present) {
      map['repeat_count'] = Variable<int>(repeatCount.value);
    }
    if (occasionAr.present) {
      map['occasion_ar'] = Variable<String>(occasionAr.value);
    }
    if (briefNoteAr.present) {
      map['brief_note_ar'] = Variable<String>(briefNoteAr.value);
    }
    if (translationStatus.present) {
      map['translation_status'] = Variable<String>(translationStatus.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (searchTextAr.present) {
      map['search_text_ar'] = Variable<String>(searchTextAr.value);
    }
    if (searchTextEn.present) {
      map['search_text_en'] = Variable<String>(searchTextEn.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdhkarEntriesCompanion(')
          ..write('id: $id, ')
          ..write('categoryId: $categoryId, ')
          ..write('textAr: $textAr, ')
          ..write('textEn: $textEn, ')
          ..write('sourceAr: $sourceAr, ')
          ..write('sourceEn: $sourceEn, ')
          ..write('takhrijAr: $takhrijAr, ')
          ..write('hadithGradeAr: $hadithGradeAr, ')
          ..write('repeatCount: $repeatCount, ')
          ..write('occasionAr: $occasionAr, ')
          ..write('briefNoteAr: $briefNoteAr, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('sourceId: $sourceId, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn')
          ..write(')'))
        .toString();
  }
}

class $IslamicTopicsTable extends IslamicTopics
    with TableInfo<$IslamicTopicsTable, IslamicTopic> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IslamicTopicsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
    'slug',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameArMeta = const VerificationMeta('nameAr');
  @override
  late final GeneratedColumn<String> nameAr = GeneratedColumn<String>(
    'name_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameEnMeta = const VerificationMeta('nameEn');
  @override
  late final GeneratedColumn<String> nameEn = GeneratedColumn<String>(
    'name_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconMeta = const VerificationMeta('icon');
  @override
  late final GeneratedColumn<String> icon = GeneratedColumn<String>(
    'icon',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slug,
    nameAr,
    nameEn,
    icon,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'islamic_topics';
  @override
  VerificationContext validateIntegrity(
    Insertable<IslamicTopic> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('slug')) {
      context.handle(
        _slugMeta,
        slug.isAcceptableOrUnknown(data['slug']!, _slugMeta),
      );
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('name_ar')) {
      context.handle(
        _nameArMeta,
        nameAr.isAcceptableOrUnknown(data['name_ar']!, _nameArMeta),
      );
    } else if (isInserting) {
      context.missing(_nameArMeta);
    }
    if (data.containsKey('name_en')) {
      context.handle(
        _nameEnMeta,
        nameEn.isAcceptableOrUnknown(data['name_en']!, _nameEnMeta),
      );
    } else if (isInserting) {
      context.missing(_nameEnMeta);
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IslamicTopic map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IslamicTopic(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      slug: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slug'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $IslamicTopicsTable createAlias(String alias) {
    return $IslamicTopicsTable(attachedDatabase, alias);
  }
}

class IslamicTopic extends DataClass implements Insertable<IslamicTopic> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String icon;
  final int sortOrder;
  const IslamicTopic({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    required this.icon,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    map['icon'] = Variable<String>(icon);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  IslamicTopicsCompanion toCompanion(bool nullToAbsent) {
    return IslamicTopicsCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      icon: Value(icon),
      sortOrder: Value(sortOrder),
    );
  }

  factory IslamicTopic.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IslamicTopic(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      icon: serializer.fromJson<String>(json['icon']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'slug': serializer.toJson<String>(slug),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'icon': serializer.toJson<String>(icon),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  IslamicTopic copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    String? icon,
    int? sortOrder,
  }) => IslamicTopic(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    icon: icon ?? this.icon,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  IslamicTopic copyWithCompanion(IslamicTopicsCompanion data) {
    return IslamicTopic(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      icon: data.icon.present ? data.icon.value : this.icon,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IslamicTopic(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, slug, nameAr, nameEn, icon, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IslamicTopic &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.icon == this.icon &&
          other.sortOrder == this.sortOrder);
}

class IslamicTopicsCompanion extends UpdateCompanion<IslamicTopic> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String> icon;
  final Value<int> sortOrder;
  const IslamicTopicsCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.icon = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  IslamicTopicsCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    required String icon,
    this.sortOrder = const Value.absent(),
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       icon = Value(icon);
  static Insertable<IslamicTopic> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? icon,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (icon != null) 'icon': icon,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  IslamicTopicsCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String>? icon,
    Value<int>? sortOrder,
  }) {
    return IslamicTopicsCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      icon: icon ?? this.icon,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IslamicTopicsCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('icon: $icon, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $ThematicLinksTable extends ThematicLinks
    with TableInfo<$ThematicLinksTable, ThematicLink> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ThematicLinksTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _topicIdMeta = const VerificationMeta(
    'topicId',
  );
  @override
  late final GeneratedColumn<int> topicId = GeneratedColumn<int>(
    'topic_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES islamic_topics (id)',
    ),
  );
  static const VerificationMeta _verseIdMeta = const VerificationMeta(
    'verseId',
  );
  @override
  late final GeneratedColumn<int> verseId = GeneratedColumn<int>(
    'verse_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quran_verses (id)',
    ),
  );
  static const VerificationMeta _targetTypeMeta = const VerificationMeta(
    'targetType',
  );
  @override
  late final GeneratedColumn<String> targetType = GeneratedColumn<String>(
    'target_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<int> targetId = GeneratedColumn<int>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relationReasonArMeta = const VerificationMeta(
    'relationReasonAr',
  );
  @override
  late final GeneratedColumn<String> relationReasonAr = GeneratedColumn<String>(
    'relation_reason_ar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _relationReasonEnMeta = const VerificationMeta(
    'relationReasonEn',
  );
  @override
  late final GeneratedColumn<String> relationReasonEn = GeneratedColumn<String>(
    'relation_reason_en',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reviewStatusMeta = const VerificationMeta(
    'reviewStatus',
  );
  @override
  late final GeneratedColumn<String> reviewStatus = GeneratedColumn<String>(
    'review_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('verified'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    topicId,
    verseId,
    targetType,
    targetId,
    relationReasonAr,
    relationReasonEn,
    reviewStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'thematic_links';
  @override
  VerificationContext validateIntegrity(
    Insertable<ThematicLink> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('topic_id')) {
      context.handle(
        _topicIdMeta,
        topicId.isAcceptableOrUnknown(data['topic_id']!, _topicIdMeta),
      );
    } else if (isInserting) {
      context.missing(_topicIdMeta);
    }
    if (data.containsKey('verse_id')) {
      context.handle(
        _verseIdMeta,
        verseId.isAcceptableOrUnknown(data['verse_id']!, _verseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_verseIdMeta);
    }
    if (data.containsKey('target_type')) {
      context.handle(
        _targetTypeMeta,
        targetType.isAcceptableOrUnknown(data['target_type']!, _targetTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_targetTypeMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('relation_reason_ar')) {
      context.handle(
        _relationReasonArMeta,
        relationReasonAr.isAcceptableOrUnknown(
          data['relation_reason_ar']!,
          _relationReasonArMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relationReasonArMeta);
    }
    if (data.containsKey('relation_reason_en')) {
      context.handle(
        _relationReasonEnMeta,
        relationReasonEn.isAcceptableOrUnknown(
          data['relation_reason_en']!,
          _relationReasonEnMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_relationReasonEnMeta);
    }
    if (data.containsKey('review_status')) {
      context.handle(
        _reviewStatusMeta,
        reviewStatus.isAcceptableOrUnknown(
          data['review_status']!,
          _reviewStatusMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {verseId, targetType, targetId},
  ];
  @override
  ThematicLink map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ThematicLink(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      topicId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}topic_id'],
      )!,
      verseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}verse_id'],
      )!,
      targetType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_type'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_id'],
      )!,
      relationReasonAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation_reason_ar'],
      )!,
      relationReasonEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}relation_reason_en'],
      )!,
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      )!,
    );
  }

  @override
  $ThematicLinksTable createAlias(String alias) {
    return $ThematicLinksTable(attachedDatabase, alias);
  }
}

class ThematicLink extends DataClass implements Insertable<ThematicLink> {
  final int id;
  final int topicId;
  final int verseId;
  final String targetType;
  final int targetId;
  final String relationReasonAr;
  final String relationReasonEn;
  final String reviewStatus;
  const ThematicLink({
    required this.id,
    required this.topicId,
    required this.verseId,
    required this.targetType,
    required this.targetId,
    required this.relationReasonAr,
    required this.relationReasonEn,
    required this.reviewStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['topic_id'] = Variable<int>(topicId);
    map['verse_id'] = Variable<int>(verseId);
    map['target_type'] = Variable<String>(targetType);
    map['target_id'] = Variable<int>(targetId);
    map['relation_reason_ar'] = Variable<String>(relationReasonAr);
    map['relation_reason_en'] = Variable<String>(relationReasonEn);
    map['review_status'] = Variable<String>(reviewStatus);
    return map;
  }

  ThematicLinksCompanion toCompanion(bool nullToAbsent) {
    return ThematicLinksCompanion(
      id: Value(id),
      topicId: Value(topicId),
      verseId: Value(verseId),
      targetType: Value(targetType),
      targetId: Value(targetId),
      relationReasonAr: Value(relationReasonAr),
      relationReasonEn: Value(relationReasonEn),
      reviewStatus: Value(reviewStatus),
    );
  }

  factory ThematicLink.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ThematicLink(
      id: serializer.fromJson<int>(json['id']),
      topicId: serializer.fromJson<int>(json['topicId']),
      verseId: serializer.fromJson<int>(json['verseId']),
      targetType: serializer.fromJson<String>(json['targetType']),
      targetId: serializer.fromJson<int>(json['targetId']),
      relationReasonAr: serializer.fromJson<String>(json['relationReasonAr']),
      relationReasonEn: serializer.fromJson<String>(json['relationReasonEn']),
      reviewStatus: serializer.fromJson<String>(json['reviewStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'topicId': serializer.toJson<int>(topicId),
      'verseId': serializer.toJson<int>(verseId),
      'targetType': serializer.toJson<String>(targetType),
      'targetId': serializer.toJson<int>(targetId),
      'relationReasonAr': serializer.toJson<String>(relationReasonAr),
      'relationReasonEn': serializer.toJson<String>(relationReasonEn),
      'reviewStatus': serializer.toJson<String>(reviewStatus),
    };
  }

  ThematicLink copyWith({
    int? id,
    int? topicId,
    int? verseId,
    String? targetType,
    int? targetId,
    String? relationReasonAr,
    String? relationReasonEn,
    String? reviewStatus,
  }) => ThematicLink(
    id: id ?? this.id,
    topicId: topicId ?? this.topicId,
    verseId: verseId ?? this.verseId,
    targetType: targetType ?? this.targetType,
    targetId: targetId ?? this.targetId,
    relationReasonAr: relationReasonAr ?? this.relationReasonAr,
    relationReasonEn: relationReasonEn ?? this.relationReasonEn,
    reviewStatus: reviewStatus ?? this.reviewStatus,
  );
  ThematicLink copyWithCompanion(ThematicLinksCompanion data) {
    return ThematicLink(
      id: data.id.present ? data.id.value : this.id,
      topicId: data.topicId.present ? data.topicId.value : this.topicId,
      verseId: data.verseId.present ? data.verseId.value : this.verseId,
      targetType: data.targetType.present
          ? data.targetType.value
          : this.targetType,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      relationReasonAr: data.relationReasonAr.present
          ? data.relationReasonAr.value
          : this.relationReasonAr,
      relationReasonEn: data.relationReasonEn.present
          ? data.relationReasonEn.value
          : this.relationReasonEn,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ThematicLink(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('verseId: $verseId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('relationReasonAr: $relationReasonAr, ')
          ..write('relationReasonEn: $relationReasonEn, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    topicId,
    verseId,
    targetType,
    targetId,
    relationReasonAr,
    relationReasonEn,
    reviewStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ThematicLink &&
          other.id == this.id &&
          other.topicId == this.topicId &&
          other.verseId == this.verseId &&
          other.targetType == this.targetType &&
          other.targetId == this.targetId &&
          other.relationReasonAr == this.relationReasonAr &&
          other.relationReasonEn == this.relationReasonEn &&
          other.reviewStatus == this.reviewStatus);
}

class ThematicLinksCompanion extends UpdateCompanion<ThematicLink> {
  final Value<int> id;
  final Value<int> topicId;
  final Value<int> verseId;
  final Value<String> targetType;
  final Value<int> targetId;
  final Value<String> relationReasonAr;
  final Value<String> relationReasonEn;
  final Value<String> reviewStatus;
  const ThematicLinksCompanion({
    this.id = const Value.absent(),
    this.topicId = const Value.absent(),
    this.verseId = const Value.absent(),
    this.targetType = const Value.absent(),
    this.targetId = const Value.absent(),
    this.relationReasonAr = const Value.absent(),
    this.relationReasonEn = const Value.absent(),
    this.reviewStatus = const Value.absent(),
  });
  ThematicLinksCompanion.insert({
    this.id = const Value.absent(),
    required int topicId,
    required int verseId,
    required String targetType,
    required int targetId,
    required String relationReasonAr,
    required String relationReasonEn,
    this.reviewStatus = const Value.absent(),
  }) : topicId = Value(topicId),
       verseId = Value(verseId),
       targetType = Value(targetType),
       targetId = Value(targetId),
       relationReasonAr = Value(relationReasonAr),
       relationReasonEn = Value(relationReasonEn);
  static Insertable<ThematicLink> custom({
    Expression<int>? id,
    Expression<int>? topicId,
    Expression<int>? verseId,
    Expression<String>? targetType,
    Expression<int>? targetId,
    Expression<String>? relationReasonAr,
    Expression<String>? relationReasonEn,
    Expression<String>? reviewStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (topicId != null) 'topic_id': topicId,
      if (verseId != null) 'verse_id': verseId,
      if (targetType != null) 'target_type': targetType,
      if (targetId != null) 'target_id': targetId,
      if (relationReasonAr != null) 'relation_reason_ar': relationReasonAr,
      if (relationReasonEn != null) 'relation_reason_en': relationReasonEn,
      if (reviewStatus != null) 'review_status': reviewStatus,
    });
  }

  ThematicLinksCompanion copyWith({
    Value<int>? id,
    Value<int>? topicId,
    Value<int>? verseId,
    Value<String>? targetType,
    Value<int>? targetId,
    Value<String>? relationReasonAr,
    Value<String>? relationReasonEn,
    Value<String>? reviewStatus,
  }) {
    return ThematicLinksCompanion(
      id: id ?? this.id,
      topicId: topicId ?? this.topicId,
      verseId: verseId ?? this.verseId,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      relationReasonAr: relationReasonAr ?? this.relationReasonAr,
      relationReasonEn: relationReasonEn ?? this.relationReasonEn,
      reviewStatus: reviewStatus ?? this.reviewStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (topicId.present) {
      map['topic_id'] = Variable<int>(topicId.value);
    }
    if (verseId.present) {
      map['verse_id'] = Variable<int>(verseId.value);
    }
    if (targetType.present) {
      map['target_type'] = Variable<String>(targetType.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<int>(targetId.value);
    }
    if (relationReasonAr.present) {
      map['relation_reason_ar'] = Variable<String>(relationReasonAr.value);
    }
    if (relationReasonEn.present) {
      map['relation_reason_en'] = Variable<String>(relationReasonEn.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ThematicLinksCompanion(')
          ..write('id: $id, ')
          ..write('topicId: $topicId, ')
          ..write('verseId: $verseId, ')
          ..write('targetType: $targetType, ')
          ..write('targetId: $targetId, ')
          ..write('relationReasonAr: $relationReasonAr, ')
          ..write('relationReasonEn: $relationReasonEn, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }
}

abstract class _$IslamicDatabase extends GeneratedDatabase {
  _$IslamicDatabase(QueryExecutor e) : super(e);
  $IslamicDatabaseManager get managers => $IslamicDatabaseManager(this);
  late final $IslamicLicensesTable islamicLicenses = $IslamicLicensesTable(
    this,
  );
  late final $IslamicSourcesTable islamicSources = $IslamicSourcesTable(this);
  late final $QuranSurahsTable quranSurahs = $QuranSurahsTable(this);
  late final $QuranVersesTable quranVerses = $QuranVersesTable(this);
  late final $QuranTranslationSourcesTable quranTranslationSources =
      $QuranTranslationSourcesTable(this);
  late final $QuranTranslationsTable quranTranslations =
      $QuranTranslationsTable(this);
  late final $TafsirSourcesTable tafsirSources = $TafsirSourcesTable(this);
  late final $QuranTafsirTable quranTafsir = $QuranTafsirTable(this);
  late final $HadithBooksTable hadithBooks = $HadithBooksTable(this);
  late final $HadithEntriesTable hadithEntries = $HadithEntriesTable(this);
  late final $HadithGradingsTable hadithGradings = $HadithGradingsTable(this);
  late final $HadithExplanationsTable hadithExplanations =
      $HadithExplanationsTable(this);
  late final $IslamicWisdomCategoriesTable islamicWisdomCategories =
      $IslamicWisdomCategoriesTable(this);
  late final $IslamicSayingsTable islamicSayings = $IslamicSayingsTable(this);
  late final $AdhkarCategoriesTable adhkarCategories = $AdhkarCategoriesTable(
    this,
  );
  late final $AdhkarEntriesTable adhkarEntries = $AdhkarEntriesTable(this);
  late final $IslamicTopicsTable islamicTopics = $IslamicTopicsTable(this);
  late final $ThematicLinksTable thematicLinks = $ThematicLinksTable(this);
  late final Index idxQuranSurahsRevelationType = Index(
    'idx_quran_surahs_revelation_type',
    'CREATE INDEX idx_quran_surahs_revelation_type ON quran_surahs (revelation_type)',
  );
  late final Index idxQuranVersesSurahId = Index(
    'idx_quran_verses_surah_id',
    'CREATE INDEX idx_quran_verses_surah_id ON quran_verses (surah_id)',
  );
  late final Index idxQuranVersesJuzNumber = Index(
    'idx_quran_verses_juz_number',
    'CREATE INDEX idx_quran_verses_juz_number ON quran_verses (juz_number)',
  );
  late final Index idxQuranVersesPageNumber = Index(
    'idx_quran_verses_page_number',
    'CREATE INDEX idx_quran_verses_page_number ON quran_verses (page_number)',
  );
  late final Index idxQuranTranslationsSurahAyah = Index(
    'idx_quran_translations_surah_ayah',
    'CREATE INDEX idx_quran_translations_surah_ayah ON quran_translations (surah_id, ayah_number)',
  );
  late final Index idxQuranTafsirSurahAyah = Index(
    'idx_quran_tafsir_surah_ayah',
    'CREATE INDEX idx_quran_tafsir_surah_ayah ON quran_tafsir (surah_id, ayah_number)',
  );
  late final Index idxQuranTafsirSourceId = Index(
    'idx_quran_tafsir_source_id',
    'CREATE INDEX idx_quran_tafsir_source_id ON quran_tafsir (tafsir_source_id)',
  );
  late final Index idxHadithBookId = Index(
    'idx_hadith_book_id',
    'CREATE INDEX idx_hadith_book_id ON hadith (book_id)',
  );
  late final Index idxHadithGradingsHadithId = Index(
    'idx_hadith_gradings_hadith_id',
    'CREATE INDEX idx_hadith_gradings_hadith_id ON hadith_gradings (hadith_id)',
  );
  late final Index idxHadithExplanationsHadithId = Index(
    'idx_hadith_explanations_hadith_id',
    'CREATE INDEX idx_hadith_explanations_hadith_id ON hadith_explanations (hadith_id)',
  );
  late final Index idxIslamicSayingsCategoryId = Index(
    'idx_islamic_sayings_category_id',
    'CREATE INDEX idx_islamic_sayings_category_id ON islamic_sayings (category_id)',
  );
  late final Index idxIslamicSayingsAttributionStatus = Index(
    'idx_islamic_sayings_attribution_status',
    'CREATE INDEX idx_islamic_sayings_attribution_status ON islamic_sayings (attribution_status)',
  );
  late final Index idxAdhkarCategoryId = Index(
    'idx_adhkar_category_id',
    'CREATE INDEX idx_adhkar_category_id ON adhkar (category_id)',
  );
  late final Index idxThematicLinksVerseId = Index(
    'idx_thematic_links_verse_id',
    'CREATE INDEX idx_thematic_links_verse_id ON thematic_links (verse_id)',
  );
  late final Index idxThematicLinksTopicId = Index(
    'idx_thematic_links_topic_id',
    'CREATE INDEX idx_thematic_links_topic_id ON thematic_links (topic_id)',
  );
  late final Index idxThematicLinksTarget = Index(
    'idx_thematic_links_target',
    'CREATE INDEX idx_thematic_links_target ON thematic_links (target_type, target_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    islamicLicenses,
    islamicSources,
    quranSurahs,
    quranVerses,
    quranTranslationSources,
    quranTranslations,
    tafsirSources,
    quranTafsir,
    hadithBooks,
    hadithEntries,
    hadithGradings,
    hadithExplanations,
    islamicWisdomCategories,
    islamicSayings,
    adhkarCategories,
    adhkarEntries,
    islamicTopics,
    thematicLinks,
    idxQuranSurahsRevelationType,
    idxQuranVersesSurahId,
    idxQuranVersesJuzNumber,
    idxQuranVersesPageNumber,
    idxQuranTranslationsSurahAyah,
    idxQuranTafsirSurahAyah,
    idxQuranTafsirSourceId,
    idxHadithBookId,
    idxHadithGradingsHadithId,
    idxHadithExplanationsHadithId,
    idxIslamicSayingsCategoryId,
    idxIslamicSayingsAttributionStatus,
    idxAdhkarCategoryId,
    idxThematicLinksVerseId,
    idxThematicLinksTopicId,
    idxThematicLinksTarget,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'hadith',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hadith_gradings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'hadith',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hadith_explanations', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$IslamicLicensesTableCreateCompanionBuilder =
    IslamicLicensesCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      Value<String?> url,
      Value<bool> allowsRedistribution,
      Value<bool> requiresAttribution,
      Value<String?> notes,
    });
typedef $$IslamicLicensesTableUpdateCompanionBuilder =
    IslamicLicensesCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<String?> url,
      Value<bool> allowsRedistribution,
      Value<bool> requiresAttribution,
      Value<String?> notes,
    });

final class $$IslamicLicensesTableReferences
    extends
        BaseReferences<
          _$IslamicDatabase,
          $IslamicLicensesTable,
          IslamicLicense
        > {
  $$IslamicLicensesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$IslamicSourcesTable, List<IslamicSource>>
  _islamicSourcesRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.islamicSources,
        aliasName: $_aliasNameGenerator(
          db.islamicLicenses.id,
          db.islamicSources.licenseId,
        ),
      );

  $$IslamicSourcesTableProcessedTableManager get islamicSourcesRefs {
    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.licenseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_islamicSourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IslamicLicensesTableFilterComposer
    extends Composer<_$IslamicDatabase, $IslamicLicensesTable> {
  $$IslamicLicensesTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowsRedistribution => $composableBuilder(
    column: $table.allowsRedistribution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get requiresAttribution => $composableBuilder(
    column: $table.requiresAttribution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> islamicSourcesRefs(
    Expression<bool> Function($$IslamicSourcesTableFilterComposer f) f,
  ) {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.licenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicLicensesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $IslamicLicensesTable> {
  $$IslamicLicensesTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowsRedistribution => $composableBuilder(
    column: $table.allowsRedistribution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get requiresAttribution => $composableBuilder(
    column: $table.requiresAttribution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IslamicLicensesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $IslamicLicensesTable> {
  $$IslamicLicensesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<bool> get allowsRedistribution => $composableBuilder(
    column: $table.allowsRedistribution,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get requiresAttribution => $composableBuilder(
    column: $table.requiresAttribution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> islamicSourcesRefs<T extends Object>(
    Expression<T> Function($$IslamicSourcesTableAnnotationComposer a) f,
  ) {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.licenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicLicensesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $IslamicLicensesTable,
          IslamicLicense,
          $$IslamicLicensesTableFilterComposer,
          $$IslamicLicensesTableOrderingComposer,
          $$IslamicLicensesTableAnnotationComposer,
          $$IslamicLicensesTableCreateCompanionBuilder,
          $$IslamicLicensesTableUpdateCompanionBuilder,
          (IslamicLicense, $$IslamicLicensesTableReferences),
          IslamicLicense,
          PrefetchHooks Function({bool islamicSourcesRefs})
        > {
  $$IslamicLicensesTableTableManager(
    _$IslamicDatabase db,
    $IslamicLicensesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IslamicLicensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IslamicLicensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IslamicLicensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<bool> allowsRedistribution = const Value.absent(),
                Value<bool> requiresAttribution = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => IslamicLicensesCompanion(
                id: id,
                code: code,
                name: name,
                url: url,
                allowsRedistribution: allowsRedistribution,
                requiresAttribution: requiresAttribution,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<String?> url = const Value.absent(),
                Value<bool> allowsRedistribution = const Value.absent(),
                Value<bool> requiresAttribution = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => IslamicLicensesCompanion.insert(
                id: id,
                code: code,
                name: name,
                url: url,
                allowsRedistribution: allowsRedistribution,
                requiresAttribution: requiresAttribution,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IslamicLicensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({islamicSourcesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (islamicSourcesRefs) db.islamicSources,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (islamicSourcesRefs)
                    await $_getPrefetchedData<
                      IslamicLicense,
                      $IslamicLicensesTable,
                      IslamicSource
                    >(
                      currentTable: table,
                      referencedTable: $$IslamicLicensesTableReferences
                          ._islamicSourcesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$IslamicLicensesTableReferences(
                            db,
                            table,
                            p0,
                          ).islamicSourcesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.licenseId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$IslamicLicensesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $IslamicLicensesTable,
      IslamicLicense,
      $$IslamicLicensesTableFilterComposer,
      $$IslamicLicensesTableOrderingComposer,
      $$IslamicLicensesTableAnnotationComposer,
      $$IslamicLicensesTableCreateCompanionBuilder,
      $$IslamicLicensesTableUpdateCompanionBuilder,
      (IslamicLicense, $$IslamicLicensesTableReferences),
      IslamicLicense,
      PrefetchHooks Function({bool islamicSourcesRefs})
    >;
typedef $$IslamicSourcesTableCreateCompanionBuilder =
    IslamicSourcesCompanion Function({
      Value<int> id,
      required String code,
      required String nameAr,
      required String nameEn,
      Value<String?> authorAr,
      Value<String?> authorEn,
      Value<String?> sourceUrl,
      Value<String?> bibliographicReference,
      required int licenseId,
      Value<String> datasetVersion,
      Value<String?> downloadDate,
      Value<String> verificationStatus,
    });
typedef $$IslamicSourcesTableUpdateCompanionBuilder =
    IslamicSourcesCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String?> authorAr,
      Value<String?> authorEn,
      Value<String?> sourceUrl,
      Value<String?> bibliographicReference,
      Value<int> licenseId,
      Value<String> datasetVersion,
      Value<String?> downloadDate,
      Value<String> verificationStatus,
    });

final class $$IslamicSourcesTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $IslamicSourcesTable, IslamicSource> {
  $$IslamicSourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IslamicLicensesTable _licenseIdTable(_$IslamicDatabase db) =>
      db.islamicLicenses.createAlias(
        $_aliasNameGenerator(
          db.islamicSources.licenseId,
          db.islamicLicenses.id,
        ),
      );

  $$IslamicLicensesTableProcessedTableManager get licenseId {
    final $_column = $_itemColumn<int>('license_id')!;

    final manager = $$IslamicLicensesTableTableManager(
      $_db,
      $_db.islamicLicenses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_licenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuranSurahsTable, List<QuranSurah>>
  _quranSurahsRefsTable(_$IslamicDatabase db) => MultiTypedResultKey.fromTable(
    db.quranSurahs,
    aliasName: $_aliasNameGenerator(
      db.islamicSources.id,
      db.quranSurahs.sourceId,
    ),
  );

  $$QuranSurahsTableProcessedTableManager get quranSurahsRefs {
    final manager = $$QuranSurahsTableTableManager(
      $_db,
      $_db.quranSurahs,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranSurahsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuranVersesTable, List<QuranVerse>>
  _quranVersesRefsTable(_$IslamicDatabase db) => MultiTypedResultKey.fromTable(
    db.quranVerses,
    aliasName: $_aliasNameGenerator(
      db.islamicSources.id,
      db.quranVerses.sourceId,
    ),
  );

  $$QuranVersesTableProcessedTableManager get quranVersesRefs {
    final manager = $$QuranVersesTableTableManager(
      $_db,
      $_db.quranVerses,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranVersesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $QuranTranslationSourcesTable,
    List<QuranTranslationSource>
  >
  _quranTranslationSourcesRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quranTranslationSources,
        aliasName: $_aliasNameGenerator(
          db.islamicSources.id,
          db.quranTranslationSources.sourceId,
        ),
      );

  $$QuranTranslationSourcesTableProcessedTableManager
  get quranTranslationSourcesRefs {
    final manager = $$QuranTranslationSourcesTableTableManager(
      $_db,
      $_db.quranTranslationSources,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quranTranslationSourcesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$TafsirSourcesTable, List<TafsirSource>>
  _tafsirSourcesRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.tafsirSources,
        aliasName: $_aliasNameGenerator(
          db.islamicSources.id,
          db.tafsirSources.sourceId,
        ),
      );

  $$TafsirSourcesTableProcessedTableManager get tafsirSourcesRefs {
    final manager = $$TafsirSourcesTableTableManager(
      $_db,
      $_db.tafsirSources,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_tafsirSourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HadithBooksTable, List<HadithBook>>
  _hadithBooksRefsTable(_$IslamicDatabase db) => MultiTypedResultKey.fromTable(
    db.hadithBooks,
    aliasName: $_aliasNameGenerator(
      db.islamicSources.id,
      db.hadithBooks.sourceId,
    ),
  );

  $$HadithBooksTableProcessedTableManager get hadithBooksRefs {
    final manager = $$HadithBooksTableTableManager(
      $_db,
      $_db.hadithBooks,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_hadithBooksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HadithExplanationsTable, List<HadithExplanation>>
  _hadithExplanationsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hadithExplanations,
        aliasName: $_aliasNameGenerator(
          db.islamicSources.id,
          db.hadithExplanations.sourceId,
        ),
      );

  $$HadithExplanationsTableProcessedTableManager get hadithExplanationsRefs {
    final manager = $$HadithExplanationsTableTableManager(
      $_db,
      $_db.hadithExplanations,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hadithExplanationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$IslamicSayingsTable, List<IslamicSaying>>
  _islamicSayingsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.islamicSayings,
        aliasName: $_aliasNameGenerator(
          db.islamicSources.id,
          db.islamicSayings.sourceId,
        ),
      );

  $$IslamicSayingsTableProcessedTableManager get islamicSayingsRefs {
    final manager = $$IslamicSayingsTableTableManager(
      $_db,
      $_db.islamicSayings,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_islamicSayingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AdhkarEntriesTable, List<AdhkarEntry>>
  _adhkarEntriesRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.adhkarEntries,
        aliasName: $_aliasNameGenerator(
          db.islamicSources.id,
          db.adhkarEntries.sourceId,
        ),
      );

  $$AdhkarEntriesTableProcessedTableManager get adhkarEntriesRefs {
    final manager = $$AdhkarEntriesTableTableManager(
      $_db,
      $_db.adhkarEntries,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_adhkarEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IslamicSourcesTableFilterComposer
    extends Composer<_$IslamicDatabase, $IslamicSourcesTable> {
  $$IslamicSourcesTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorAr => $composableBuilder(
    column: $table.authorAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorEn => $composableBuilder(
    column: $table.authorEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bibliographicReference => $composableBuilder(
    column: $table.bibliographicReference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get datasetVersion => $composableBuilder(
    column: $table.datasetVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get downloadDate => $composableBuilder(
    column: $table.downloadDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicLicensesTableFilterComposer get licenseId {
    final $$IslamicLicensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.islamicLicenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicLicensesTableFilterComposer(
            $db: $db,
            $table: $db.islamicLicenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> quranSurahsRefs(
    Expression<bool> Function($$QuranSurahsTableFilterComposer f) f,
  ) {
    final $$QuranSurahsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableFilterComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quranVersesRefs(
    Expression<bool> Function($$QuranVersesTableFilterComposer f) f,
  ) {
    final $$QuranVersesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableFilterComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quranTranslationSourcesRefs(
    Expression<bool> Function($$QuranTranslationSourcesTableFilterComposer f) f,
  ) {
    final $$QuranTranslationSourcesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quranTranslationSources,
          getReferencedColumn: (t) => t.sourceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationSourcesTableFilterComposer(
                $db: $db,
                $table: $db.quranTranslationSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> tafsirSourcesRefs(
    Expression<bool> Function($$TafsirSourcesTableFilterComposer f) f,
  ) {
    final $$TafsirSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tafsirSources,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TafsirSourcesTableFilterComposer(
            $db: $db,
            $table: $db.tafsirSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hadithBooksRefs(
    Expression<bool> Function($$HadithBooksTableFilterComposer f) f,
  ) {
    final $$HadithBooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithBooks,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBooksTableFilterComposer(
            $db: $db,
            $table: $db.hadithBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hadithExplanationsRefs(
    Expression<bool> Function($$HadithExplanationsTableFilterComposer f) f,
  ) {
    final $$HadithExplanationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithExplanations,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithExplanationsTableFilterComposer(
            $db: $db,
            $table: $db.hadithExplanations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> islamicSayingsRefs(
    Expression<bool> Function($$IslamicSayingsTableFilterComposer f) f,
  ) {
    final $$IslamicSayingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.islamicSayings,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSayingsTableFilterComposer(
            $db: $db,
            $table: $db.islamicSayings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> adhkarEntriesRefs(
    Expression<bool> Function($$AdhkarEntriesTableFilterComposer f) f,
  ) {
    final $$AdhkarEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.adhkarEntries,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarEntriesTableFilterComposer(
            $db: $db,
            $table: $db.adhkarEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicSourcesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $IslamicSourcesTable> {
  $$IslamicSourcesTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorAr => $composableBuilder(
    column: $table.authorAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorEn => $composableBuilder(
    column: $table.authorEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceUrl => $composableBuilder(
    column: $table.sourceUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bibliographicReference => $composableBuilder(
    column: $table.bibliographicReference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get datasetVersion => $composableBuilder(
    column: $table.datasetVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get downloadDate => $composableBuilder(
    column: $table.downloadDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicLicensesTableOrderingComposer get licenseId {
    final $$IslamicLicensesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.islamicLicenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicLicensesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicLicenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IslamicSourcesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $IslamicSourcesTable> {
  $$IslamicSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get authorAr =>
      $composableBuilder(column: $table.authorAr, builder: (column) => column);

  GeneratedColumn<String> get authorEn =>
      $composableBuilder(column: $table.authorEn, builder: (column) => column);

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get bibliographicReference => $composableBuilder(
    column: $table.bibliographicReference,
    builder: (column) => column,
  );

  GeneratedColumn<String> get datasetVersion => $composableBuilder(
    column: $table.datasetVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get downloadDate => $composableBuilder(
    column: $table.downloadDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  $$IslamicLicensesTableAnnotationComposer get licenseId {
    final $$IslamicLicensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.islamicLicenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicLicensesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicLicenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> quranSurahsRefs<T extends Object>(
    Expression<T> Function($$QuranSurahsTableAnnotationComposer a) f,
  ) {
    final $$QuranSurahsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableAnnotationComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> quranVersesRefs<T extends Object>(
    Expression<T> Function($$QuranVersesTableAnnotationComposer a) f,
  ) {
    final $$QuranVersesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableAnnotationComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> quranTranslationSourcesRefs<T extends Object>(
    Expression<T> Function($$QuranTranslationSourcesTableAnnotationComposer a)
    f,
  ) {
    final $$QuranTranslationSourcesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quranTranslationSources,
          getReferencedColumn: (t) => t.sourceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationSourcesTableAnnotationComposer(
                $db: $db,
                $table: $db.quranTranslationSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> tafsirSourcesRefs<T extends Object>(
    Expression<T> Function($$TafsirSourcesTableAnnotationComposer a) f,
  ) {
    final $$TafsirSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.tafsirSources,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TafsirSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.tafsirSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hadithBooksRefs<T extends Object>(
    Expression<T> Function($$HadithBooksTableAnnotationComposer a) f,
  ) {
    final $$HadithBooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithBooks,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBooksTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hadithExplanationsRefs<T extends Object>(
    Expression<T> Function($$HadithExplanationsTableAnnotationComposer a) f,
  ) {
    final $$HadithExplanationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hadithExplanations,
          getReferencedColumn: (t) => t.sourceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HadithExplanationsTableAnnotationComposer(
                $db: $db,
                $table: $db.hadithExplanations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> islamicSayingsRefs<T extends Object>(
    Expression<T> Function($$IslamicSayingsTableAnnotationComposer a) f,
  ) {
    final $$IslamicSayingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.islamicSayings,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSayingsTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSayings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> adhkarEntriesRefs<T extends Object>(
    Expression<T> Function($$AdhkarEntriesTableAnnotationComposer a) f,
  ) {
    final $$AdhkarEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.adhkarEntries,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.adhkarEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicSourcesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $IslamicSourcesTable,
          IslamicSource,
          $$IslamicSourcesTableFilterComposer,
          $$IslamicSourcesTableOrderingComposer,
          $$IslamicSourcesTableAnnotationComposer,
          $$IslamicSourcesTableCreateCompanionBuilder,
          $$IslamicSourcesTableUpdateCompanionBuilder,
          (IslamicSource, $$IslamicSourcesTableReferences),
          IslamicSource,
          PrefetchHooks Function({
            bool licenseId,
            bool quranSurahsRefs,
            bool quranVersesRefs,
            bool quranTranslationSourcesRefs,
            bool tafsirSourcesRefs,
            bool hadithBooksRefs,
            bool hadithExplanationsRefs,
            bool islamicSayingsRefs,
            bool adhkarEntriesRefs,
          })
        > {
  $$IslamicSourcesTableTableManager(
    _$IslamicDatabase db,
    $IslamicSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IslamicSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IslamicSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IslamicSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String?> authorAr = const Value.absent(),
                Value<String?> authorEn = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> bibliographicReference = const Value.absent(),
                Value<int> licenseId = const Value.absent(),
                Value<String> datasetVersion = const Value.absent(),
                Value<String?> downloadDate = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
              }) => IslamicSourcesCompanion(
                id: id,
                code: code,
                nameAr: nameAr,
                nameEn: nameEn,
                authorAr: authorAr,
                authorEn: authorEn,
                sourceUrl: sourceUrl,
                bibliographicReference: bibliographicReference,
                licenseId: licenseId,
                datasetVersion: datasetVersion,
                downloadDate: downloadDate,
                verificationStatus: verificationStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String nameAr,
                required String nameEn,
                Value<String?> authorAr = const Value.absent(),
                Value<String?> authorEn = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> bibliographicReference = const Value.absent(),
                required int licenseId,
                Value<String> datasetVersion = const Value.absent(),
                Value<String?> downloadDate = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
              }) => IslamicSourcesCompanion.insert(
                id: id,
                code: code,
                nameAr: nameAr,
                nameEn: nameEn,
                authorAr: authorAr,
                authorEn: authorEn,
                sourceUrl: sourceUrl,
                bibliographicReference: bibliographicReference,
                licenseId: licenseId,
                datasetVersion: datasetVersion,
                downloadDate: downloadDate,
                verificationStatus: verificationStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IslamicSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                licenseId = false,
                quranSurahsRefs = false,
                quranVersesRefs = false,
                quranTranslationSourcesRefs = false,
                tafsirSourcesRefs = false,
                hadithBooksRefs = false,
                hadithExplanationsRefs = false,
                islamicSayingsRefs = false,
                adhkarEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (quranSurahsRefs) db.quranSurahs,
                    if (quranVersesRefs) db.quranVerses,
                    if (quranTranslationSourcesRefs) db.quranTranslationSources,
                    if (tafsirSourcesRefs) db.tafsirSources,
                    if (hadithBooksRefs) db.hadithBooks,
                    if (hadithExplanationsRefs) db.hadithExplanations,
                    if (islamicSayingsRefs) db.islamicSayings,
                    if (adhkarEntriesRefs) db.adhkarEntries,
                  ],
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
                        if (licenseId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.licenseId,
                                    referencedTable:
                                        $$IslamicSourcesTableReferences
                                            ._licenseIdTable(db),
                                    referencedColumn:
                                        $$IslamicSourcesTableReferences
                                            ._licenseIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (quranSurahsRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          QuranSurah
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._quranSurahsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).quranSurahsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quranVersesRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          QuranVerse
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._quranVersesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).quranVersesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quranTranslationSourcesRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          QuranTranslationSource
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._quranTranslationSourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).quranTranslationSourcesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (tafsirSourcesRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          TafsirSource
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._tafsirSourcesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).tafsirSourcesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hadithBooksRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          HadithBook
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._hadithBooksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).hadithBooksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hadithExplanationsRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          HadithExplanation
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._hadithExplanationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).hadithExplanationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (islamicSayingsRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          IslamicSaying
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._islamicSayingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).islamicSayingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (adhkarEntriesRefs)
                        await $_getPrefetchedData<
                          IslamicSource,
                          $IslamicSourcesTable,
                          AdhkarEntry
                        >(
                          currentTable: table,
                          referencedTable: $$IslamicSourcesTableReferences
                              ._adhkarEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$IslamicSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).adhkarEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.sourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$IslamicSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $IslamicSourcesTable,
      IslamicSource,
      $$IslamicSourcesTableFilterComposer,
      $$IslamicSourcesTableOrderingComposer,
      $$IslamicSourcesTableAnnotationComposer,
      $$IslamicSourcesTableCreateCompanionBuilder,
      $$IslamicSourcesTableUpdateCompanionBuilder,
      (IslamicSource, $$IslamicSourcesTableReferences),
      IslamicSource,
      PrefetchHooks Function({
        bool licenseId,
        bool quranSurahsRefs,
        bool quranVersesRefs,
        bool quranTranslationSourcesRefs,
        bool tafsirSourcesRefs,
        bool hadithBooksRefs,
        bool hadithExplanationsRefs,
        bool islamicSayingsRefs,
        bool adhkarEntriesRefs,
      })
    >;
typedef $$QuranSurahsTableCreateCompanionBuilder =
    QuranSurahsCompanion Function({
      Value<int> id,
      required int surahNumber,
      required String nameAr,
      required String nameEn,
      required String transliterationEn,
      required int ayahCount,
      required String revelationType,
      Value<int?> revelationOrder,
      required int sourceId,
    });
typedef $$QuranSurahsTableUpdateCompanionBuilder =
    QuranSurahsCompanion Function({
      Value<int> id,
      Value<int> surahNumber,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> transliterationEn,
      Value<int> ayahCount,
      Value<String> revelationType,
      Value<int?> revelationOrder,
      Value<int> sourceId,
    });

final class $$QuranSurahsTableReferences
    extends BaseReferences<_$IslamicDatabase, $QuranSurahsTable, QuranSurah> {
  $$QuranSurahsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(db.quranSurahs.sourceId, db.islamicSources.id),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuranVersesTable, List<QuranVerse>>
  _quranVersesRefsTable(_$IslamicDatabase db) => MultiTypedResultKey.fromTable(
    db.quranVerses,
    aliasName: $_aliasNameGenerator(db.quranSurahs.id, db.quranVerses.surahId),
  );

  $$QuranVersesTableProcessedTableManager get quranVersesRefs {
    final manager = $$QuranVersesTableTableManager(
      $_db,
      $_db.quranVerses,
    ).filter((f) => f.surahId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranVersesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuranTranslationsTable, List<QuranTranslation>>
  _quranTranslationsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quranTranslations,
        aliasName: $_aliasNameGenerator(
          db.quranSurahs.id,
          db.quranTranslations.surahId,
        ),
      );

  $$QuranTranslationsTableProcessedTableManager get quranTranslationsRefs {
    final manager = $$QuranTranslationsTableTableManager(
      $_db,
      $_db.quranTranslations,
    ).filter((f) => f.surahId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quranTranslationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuranTafsirTable, List<QuranTafsirData>>
  _quranTafsirRefsTable(_$IslamicDatabase db) => MultiTypedResultKey.fromTable(
    db.quranTafsir,
    aliasName: $_aliasNameGenerator(db.quranSurahs.id, db.quranTafsir.surahId),
  );

  $$QuranTafsirTableProcessedTableManager get quranTafsirRefs {
    final manager = $$QuranTafsirTableTableManager(
      $_db,
      $_db.quranTafsir,
    ).filter((f) => f.surahId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranTafsirRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$QuranSurahsTableFilterComposer
    extends Composer<_$IslamicDatabase, $QuranSurahsTable> {
  $$QuranSurahsTableFilterComposer({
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

  ColumnFilters<int> get surahNumber => $composableBuilder(
    column: $table.surahNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get transliterationEn => $composableBuilder(
    column: $table.transliterationEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ayahCount => $composableBuilder(
    column: $table.ayahCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revelationType => $composableBuilder(
    column: $table.revelationType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get revelationOrder => $composableBuilder(
    column: $table.revelationOrder,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> quranVersesRefs(
    Expression<bool> Function($$QuranVersesTableFilterComposer f) f,
  ) {
    final $$QuranVersesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.surahId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableFilterComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quranTranslationsRefs(
    Expression<bool> Function($$QuranTranslationsTableFilterComposer f) f,
  ) {
    final $$QuranTranslationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranTranslations,
      getReferencedColumn: (t) => t.surahId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranTranslationsTableFilterComposer(
            $db: $db,
            $table: $db.quranTranslations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quranTafsirRefs(
    Expression<bool> Function($$QuranTafsirTableFilterComposer f) f,
  ) {
    final $$QuranTafsirTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranTafsir,
      getReferencedColumn: (t) => t.surahId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranTafsirTableFilterComposer(
            $db: $db,
            $table: $db.quranTafsir,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranSurahsTableOrderingComposer
    extends Composer<_$IslamicDatabase, $QuranSurahsTable> {
  $$QuranSurahsTableOrderingComposer({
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

  ColumnOrderings<int> get surahNumber => $composableBuilder(
    column: $table.surahNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get transliterationEn => $composableBuilder(
    column: $table.transliterationEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ayahCount => $composableBuilder(
    column: $table.ayahCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revelationType => $composableBuilder(
    column: $table.revelationType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get revelationOrder => $composableBuilder(
    column: $table.revelationOrder,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranSurahsTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $QuranSurahsTable> {
  $$QuranSurahsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get surahNumber => $composableBuilder(
    column: $table.surahNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get transliterationEn => $composableBuilder(
    column: $table.transliterationEn,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ayahCount =>
      $composableBuilder(column: $table.ayahCount, builder: (column) => column);

  GeneratedColumn<String> get revelationType => $composableBuilder(
    column: $table.revelationType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get revelationOrder => $composableBuilder(
    column: $table.revelationOrder,
    builder: (column) => column,
  );

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> quranVersesRefs<T extends Object>(
    Expression<T> Function($$QuranVersesTableAnnotationComposer a) f,
  ) {
    final $$QuranVersesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.surahId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableAnnotationComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> quranTranslationsRefs<T extends Object>(
    Expression<T> Function($$QuranTranslationsTableAnnotationComposer a) f,
  ) {
    final $$QuranTranslationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quranTranslations,
          getReferencedColumn: (t) => t.surahId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationsTableAnnotationComposer(
                $db: $db,
                $table: $db.quranTranslations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> quranTafsirRefs<T extends Object>(
    Expression<T> Function($$QuranTafsirTableAnnotationComposer a) f,
  ) {
    final $$QuranTafsirTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranTafsir,
      getReferencedColumn: (t) => t.surahId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranTafsirTableAnnotationComposer(
            $db: $db,
            $table: $db.quranTafsir,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranSurahsTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $QuranSurahsTable,
          QuranSurah,
          $$QuranSurahsTableFilterComposer,
          $$QuranSurahsTableOrderingComposer,
          $$QuranSurahsTableAnnotationComposer,
          $$QuranSurahsTableCreateCompanionBuilder,
          $$QuranSurahsTableUpdateCompanionBuilder,
          (QuranSurah, $$QuranSurahsTableReferences),
          QuranSurah,
          PrefetchHooks Function({
            bool sourceId,
            bool quranVersesRefs,
            bool quranTranslationsRefs,
            bool quranTafsirRefs,
          })
        > {
  $$QuranSurahsTableTableManager(_$IslamicDatabase db, $QuranSurahsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranSurahsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranSurahsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranSurahsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> surahNumber = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> transliterationEn = const Value.absent(),
                Value<int> ayahCount = const Value.absent(),
                Value<String> revelationType = const Value.absent(),
                Value<int?> revelationOrder = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
              }) => QuranSurahsCompanion(
                id: id,
                surahNumber: surahNumber,
                nameAr: nameAr,
                nameEn: nameEn,
                transliterationEn: transliterationEn,
                ayahCount: ayahCount,
                revelationType: revelationType,
                revelationOrder: revelationOrder,
                sourceId: sourceId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int surahNumber,
                required String nameAr,
                required String nameEn,
                required String transliterationEn,
                required int ayahCount,
                required String revelationType,
                Value<int?> revelationOrder = const Value.absent(),
                required int sourceId,
              }) => QuranSurahsCompanion.insert(
                id: id,
                surahNumber: surahNumber,
                nameAr: nameAr,
                nameEn: nameEn,
                transliterationEn: transliterationEn,
                ayahCount: ayahCount,
                revelationType: revelationType,
                revelationOrder: revelationOrder,
                sourceId: sourceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranSurahsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                sourceId = false,
                quranVersesRefs = false,
                quranTranslationsRefs = false,
                quranTafsirRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (quranVersesRefs) db.quranVerses,
                    if (quranTranslationsRefs) db.quranTranslations,
                    if (quranTafsirRefs) db.quranTafsir,
                  ],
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
                        if (sourceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sourceId,
                                    referencedTable:
                                        $$QuranSurahsTableReferences
                                            ._sourceIdTable(db),
                                    referencedColumn:
                                        $$QuranSurahsTableReferences
                                            ._sourceIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (quranVersesRefs)
                        await $_getPrefetchedData<
                          QuranSurah,
                          $QuranSurahsTable,
                          QuranVerse
                        >(
                          currentTable: table,
                          referencedTable: $$QuranSurahsTableReferences
                              ._quranVersesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuranSurahsTableReferences(
                                db,
                                table,
                                p0,
                              ).quranVersesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.surahId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quranTranslationsRefs)
                        await $_getPrefetchedData<
                          QuranSurah,
                          $QuranSurahsTable,
                          QuranTranslation
                        >(
                          currentTable: table,
                          referencedTable: $$QuranSurahsTableReferences
                              ._quranTranslationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuranSurahsTableReferences(
                                db,
                                table,
                                p0,
                              ).quranTranslationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.surahId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quranTafsirRefs)
                        await $_getPrefetchedData<
                          QuranSurah,
                          $QuranSurahsTable,
                          QuranTafsirData
                        >(
                          currentTable: table,
                          referencedTable: $$QuranSurahsTableReferences
                              ._quranTafsirRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuranSurahsTableReferences(
                                db,
                                table,
                                p0,
                              ).quranTafsirRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.surahId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$QuranSurahsTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $QuranSurahsTable,
      QuranSurah,
      $$QuranSurahsTableFilterComposer,
      $$QuranSurahsTableOrderingComposer,
      $$QuranSurahsTableAnnotationComposer,
      $$QuranSurahsTableCreateCompanionBuilder,
      $$QuranSurahsTableUpdateCompanionBuilder,
      (QuranSurah, $$QuranSurahsTableReferences),
      QuranSurah,
      PrefetchHooks Function({
        bool sourceId,
        bool quranVersesRefs,
        bool quranTranslationsRefs,
        bool quranTafsirRefs,
      })
    >;
typedef $$QuranVersesTableCreateCompanionBuilder =
    QuranVersesCompanion Function({
      Value<int> id,
      required int surahId,
      required int ayahNumber,
      required String textUthmani,
      Value<String?> textImlaei,
      Value<String> searchTextAr,
      Value<int?> juzNumber,
      Value<int?> hizbNumber,
      Value<int?> pageNumber,
      required int sourceId,
    });
typedef $$QuranVersesTableUpdateCompanionBuilder =
    QuranVersesCompanion Function({
      Value<int> id,
      Value<int> surahId,
      Value<int> ayahNumber,
      Value<String> textUthmani,
      Value<String?> textImlaei,
      Value<String> searchTextAr,
      Value<int?> juzNumber,
      Value<int?> hizbNumber,
      Value<int?> pageNumber,
      Value<int> sourceId,
    });

final class $$QuranVersesTableReferences
    extends BaseReferences<_$IslamicDatabase, $QuranVersesTable, QuranVerse> {
  $$QuranVersesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $QuranSurahsTable _surahIdTable(_$IslamicDatabase db) =>
      db.quranSurahs.createAlias(
        $_aliasNameGenerator(db.quranVerses.surahId, db.quranSurahs.id),
      );

  $$QuranSurahsTableProcessedTableManager get surahId {
    final $_column = $_itemColumn<int>('surah_id')!;

    final manager = $$QuranSurahsTableTableManager(
      $_db,
      $_db.quranSurahs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surahIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(db.quranVerses.sourceId, db.islamicSources.id),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ThematicLinksTable, List<ThematicLink>>
  _thematicLinksRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.thematicLinks,
        aliasName: $_aliasNameGenerator(
          db.quranVerses.id,
          db.thematicLinks.verseId,
        ),
      );

  $$ThematicLinksTableProcessedTableManager get thematicLinksRefs {
    final manager = $$ThematicLinksTableTableManager(
      $_db,
      $_db.thematicLinks,
    ).filter((f) => f.verseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_thematicLinksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$QuranVersesTableFilterComposer
    extends Composer<_$IslamicDatabase, $QuranVersesTable> {
  $$QuranVersesTableFilterComposer({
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

  ColumnFilters<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textUthmani => $composableBuilder(
    column: $table.textUthmani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textImlaei => $composableBuilder(
    column: $table.textImlaei,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get juzNumber => $composableBuilder(
    column: $table.juzNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hizbNumber => $composableBuilder(
    column: $table.hizbNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pageNumber => $composableBuilder(
    column: $table.pageNumber,
    builder: (column) => ColumnFilters(column),
  );

  $$QuranSurahsTableFilterComposer get surahId {
    final $$QuranSurahsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableFilterComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> thematicLinksRefs(
    Expression<bool> Function($$ThematicLinksTableFilterComposer f) f,
  ) {
    final $$ThematicLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.thematicLinks,
      getReferencedColumn: (t) => t.verseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThematicLinksTableFilterComposer(
            $db: $db,
            $table: $db.thematicLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranVersesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $QuranVersesTable> {
  $$QuranVersesTableOrderingComposer({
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

  ColumnOrderings<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textUthmani => $composableBuilder(
    column: $table.textUthmani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textImlaei => $composableBuilder(
    column: $table.textImlaei,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get juzNumber => $composableBuilder(
    column: $table.juzNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hizbNumber => $composableBuilder(
    column: $table.hizbNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pageNumber => $composableBuilder(
    column: $table.pageNumber,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuranSurahsTableOrderingComposer get surahId {
    final $$QuranSurahsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableOrderingComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranVersesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $QuranVersesTable> {
  $$QuranVersesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textUthmani => $composableBuilder(
    column: $table.textUthmani,
    builder: (column) => column,
  );

  GeneratedColumn<String> get textImlaei => $composableBuilder(
    column: $table.textImlaei,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get juzNumber =>
      $composableBuilder(column: $table.juzNumber, builder: (column) => column);

  GeneratedColumn<int> get hizbNumber => $composableBuilder(
    column: $table.hizbNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pageNumber => $composableBuilder(
    column: $table.pageNumber,
    builder: (column) => column,
  );

  $$QuranSurahsTableAnnotationComposer get surahId {
    final $$QuranSurahsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableAnnotationComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> thematicLinksRefs<T extends Object>(
    Expression<T> Function($$ThematicLinksTableAnnotationComposer a) f,
  ) {
    final $$ThematicLinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.thematicLinks,
      getReferencedColumn: (t) => t.verseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThematicLinksTableAnnotationComposer(
            $db: $db,
            $table: $db.thematicLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranVersesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $QuranVersesTable,
          QuranVerse,
          $$QuranVersesTableFilterComposer,
          $$QuranVersesTableOrderingComposer,
          $$QuranVersesTableAnnotationComposer,
          $$QuranVersesTableCreateCompanionBuilder,
          $$QuranVersesTableUpdateCompanionBuilder,
          (QuranVerse, $$QuranVersesTableReferences),
          QuranVerse,
          PrefetchHooks Function({
            bool surahId,
            bool sourceId,
            bool thematicLinksRefs,
          })
        > {
  $$QuranVersesTableTableManager(_$IslamicDatabase db, $QuranVersesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranVersesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranVersesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranVersesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> surahId = const Value.absent(),
                Value<int> ayahNumber = const Value.absent(),
                Value<String> textUthmani = const Value.absent(),
                Value<String?> textImlaei = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<int?> juzNumber = const Value.absent(),
                Value<int?> hizbNumber = const Value.absent(),
                Value<int?> pageNumber = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
              }) => QuranVersesCompanion(
                id: id,
                surahId: surahId,
                ayahNumber: ayahNumber,
                textUthmani: textUthmani,
                textImlaei: textImlaei,
                searchTextAr: searchTextAr,
                juzNumber: juzNumber,
                hizbNumber: hizbNumber,
                pageNumber: pageNumber,
                sourceId: sourceId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int surahId,
                required int ayahNumber,
                required String textUthmani,
                Value<String?> textImlaei = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<int?> juzNumber = const Value.absent(),
                Value<int?> hizbNumber = const Value.absent(),
                Value<int?> pageNumber = const Value.absent(),
                required int sourceId,
              }) => QuranVersesCompanion.insert(
                id: id,
                surahId: surahId,
                ayahNumber: ayahNumber,
                textUthmani: textUthmani,
                textImlaei: textImlaei,
                searchTextAr: searchTextAr,
                juzNumber: juzNumber,
                hizbNumber: hizbNumber,
                pageNumber: pageNumber,
                sourceId: sourceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranVersesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({surahId = false, sourceId = false, thematicLinksRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (thematicLinksRefs) db.thematicLinks,
                  ],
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
                        if (surahId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.surahId,
                                    referencedTable:
                                        $$QuranVersesTableReferences
                                            ._surahIdTable(db),
                                    referencedColumn:
                                        $$QuranVersesTableReferences
                                            ._surahIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (sourceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sourceId,
                                    referencedTable:
                                        $$QuranVersesTableReferences
                                            ._sourceIdTable(db),
                                    referencedColumn:
                                        $$QuranVersesTableReferences
                                            ._sourceIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (thematicLinksRefs)
                        await $_getPrefetchedData<
                          QuranVerse,
                          $QuranVersesTable,
                          ThematicLink
                        >(
                          currentTable: table,
                          referencedTable: $$QuranVersesTableReferences
                              ._thematicLinksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuranVersesTableReferences(
                                db,
                                table,
                                p0,
                              ).thematicLinksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.verseId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$QuranVersesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $QuranVersesTable,
      QuranVerse,
      $$QuranVersesTableFilterComposer,
      $$QuranVersesTableOrderingComposer,
      $$QuranVersesTableAnnotationComposer,
      $$QuranVersesTableCreateCompanionBuilder,
      $$QuranVersesTableUpdateCompanionBuilder,
      (QuranVerse, $$QuranVersesTableReferences),
      QuranVerse,
      PrefetchHooks Function({
        bool surahId,
        bool sourceId,
        bool thematicLinksRefs,
      })
    >;
typedef $$QuranTranslationSourcesTableCreateCompanionBuilder =
    QuranTranslationSourcesCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      required String translatorAr,
      required String translatorEn,
      Value<String> languageCode,
      Value<String?> version,
      required int sourceId,
    });
typedef $$QuranTranslationSourcesTableUpdateCompanionBuilder =
    QuranTranslationSourcesCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> translatorAr,
      Value<String> translatorEn,
      Value<String> languageCode,
      Value<String?> version,
      Value<int> sourceId,
    });

final class $$QuranTranslationSourcesTableReferences
    extends
        BaseReferences<
          _$IslamicDatabase,
          $QuranTranslationSourcesTable,
          QuranTranslationSource
        > {
  $$QuranTranslationSourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(
          db.quranTranslationSources.sourceId,
          db.islamicSources.id,
        ),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuranTranslationsTable, List<QuranTranslation>>
  _quranTranslationsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.quranTranslations,
        aliasName: $_aliasNameGenerator(
          db.quranTranslationSources.id,
          db.quranTranslations.translationSourceId,
        ),
      );

  $$QuranTranslationsTableProcessedTableManager get quranTranslationsRefs {
    final manager =
        $$QuranTranslationsTableTableManager(
          $_db,
          $_db.quranTranslations,
        ).filter(
          (f) => f.translationSourceId.id.sqlEquals($_itemColumn<int>('id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _quranTranslationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$QuranTranslationSourcesTableFilterComposer
    extends Composer<_$IslamicDatabase, $QuranTranslationSourcesTable> {
  $$QuranTranslationSourcesTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translatorAr => $composableBuilder(
    column: $table.translatorAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translatorEn => $composableBuilder(
    column: $table.translatorEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> quranTranslationsRefs(
    Expression<bool> Function($$QuranTranslationsTableFilterComposer f) f,
  ) {
    final $$QuranTranslationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranTranslations,
      getReferencedColumn: (t) => t.translationSourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranTranslationsTableFilterComposer(
            $db: $db,
            $table: $db.quranTranslations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuranTranslationSourcesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $QuranTranslationSourcesTable> {
  $$QuranTranslationSourcesTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translatorAr => $composableBuilder(
    column: $table.translatorAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translatorEn => $composableBuilder(
    column: $table.translatorEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTranslationSourcesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $QuranTranslationSourcesTable> {
  $$QuranTranslationSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get translatorAr => $composableBuilder(
    column: $table.translatorAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translatorEn => $composableBuilder(
    column: $table.translatorEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get languageCode => $composableBuilder(
    column: $table.languageCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> quranTranslationsRefs<T extends Object>(
    Expression<T> Function($$QuranTranslationsTableAnnotationComposer a) f,
  ) {
    final $$QuranTranslationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.quranTranslations,
          getReferencedColumn: (t) => t.translationSourceId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationsTableAnnotationComposer(
                $db: $db,
                $table: $db.quranTranslations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$QuranTranslationSourcesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $QuranTranslationSourcesTable,
          QuranTranslationSource,
          $$QuranTranslationSourcesTableFilterComposer,
          $$QuranTranslationSourcesTableOrderingComposer,
          $$QuranTranslationSourcesTableAnnotationComposer,
          $$QuranTranslationSourcesTableCreateCompanionBuilder,
          $$QuranTranslationSourcesTableUpdateCompanionBuilder,
          (QuranTranslationSource, $$QuranTranslationSourcesTableReferences),
          QuranTranslationSource,
          PrefetchHooks Function({bool sourceId, bool quranTranslationsRefs})
        > {
  $$QuranTranslationSourcesTableTableManager(
    _$IslamicDatabase db,
    $QuranTranslationSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranTranslationSourcesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$QuranTranslationSourcesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$QuranTranslationSourcesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> translatorAr = const Value.absent(),
                Value<String> translatorEn = const Value.absent(),
                Value<String> languageCode = const Value.absent(),
                Value<String?> version = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
              }) => QuranTranslationSourcesCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                translatorAr: translatorAr,
                translatorEn: translatorEn,
                languageCode: languageCode,
                version: version,
                sourceId: sourceId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                required String translatorAr,
                required String translatorEn,
                Value<String> languageCode = const Value.absent(),
                Value<String?> version = const Value.absent(),
                required int sourceId,
              }) => QuranTranslationSourcesCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                translatorAr: translatorAr,
                translatorEn: translatorEn,
                languageCode: languageCode,
                version: version,
                sourceId: sourceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranTranslationSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sourceId = false, quranTranslationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (quranTranslationsRefs) db.quranTranslations,
                  ],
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
                        if (sourceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sourceId,
                                    referencedTable:
                                        $$QuranTranslationSourcesTableReferences
                                            ._sourceIdTable(db),
                                    referencedColumn:
                                        $$QuranTranslationSourcesTableReferences
                                            ._sourceIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (quranTranslationsRefs)
                        await $_getPrefetchedData<
                          QuranTranslationSource,
                          $QuranTranslationSourcesTable,
                          QuranTranslation
                        >(
                          currentTable: table,
                          referencedTable:
                              $$QuranTranslationSourcesTableReferences
                                  ._quranTranslationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuranTranslationSourcesTableReferences(
                                db,
                                table,
                                p0,
                              ).quranTranslationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.translationSourceId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$QuranTranslationSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $QuranTranslationSourcesTable,
      QuranTranslationSource,
      $$QuranTranslationSourcesTableFilterComposer,
      $$QuranTranslationSourcesTableOrderingComposer,
      $$QuranTranslationSourcesTableAnnotationComposer,
      $$QuranTranslationSourcesTableCreateCompanionBuilder,
      $$QuranTranslationSourcesTableUpdateCompanionBuilder,
      (QuranTranslationSource, $$QuranTranslationSourcesTableReferences),
      QuranTranslationSource,
      PrefetchHooks Function({bool sourceId, bool quranTranslationsRefs})
    >;
typedef $$QuranTranslationsTableCreateCompanionBuilder =
    QuranTranslationsCompanion Function({
      Value<int> id,
      required int translationSourceId,
      required int surahId,
      required int ayahNumber,
      required String translationText,
      Value<String?> footnotes,
      Value<String> searchTextEn,
    });
typedef $$QuranTranslationsTableUpdateCompanionBuilder =
    QuranTranslationsCompanion Function({
      Value<int> id,
      Value<int> translationSourceId,
      Value<int> surahId,
      Value<int> ayahNumber,
      Value<String> translationText,
      Value<String?> footnotes,
      Value<String> searchTextEn,
    });

final class $$QuranTranslationsTableReferences
    extends
        BaseReferences<
          _$IslamicDatabase,
          $QuranTranslationsTable,
          QuranTranslation
        > {
  $$QuranTranslationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $QuranTranslationSourcesTable _translationSourceIdTable(
    _$IslamicDatabase db,
  ) => db.quranTranslationSources.createAlias(
    $_aliasNameGenerator(
      db.quranTranslations.translationSourceId,
      db.quranTranslationSources.id,
    ),
  );

  $$QuranTranslationSourcesTableProcessedTableManager get translationSourceId {
    final $_column = $_itemColumn<int>('translation_source_id')!;

    final manager = $$QuranTranslationSourcesTableTableManager(
      $_db,
      $_db.quranTranslationSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_translationSourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $QuranSurahsTable _surahIdTable(_$IslamicDatabase db) =>
      db.quranSurahs.createAlias(
        $_aliasNameGenerator(db.quranTranslations.surahId, db.quranSurahs.id),
      );

  $$QuranSurahsTableProcessedTableManager get surahId {
    final $_column = $_itemColumn<int>('surah_id')!;

    final manager = $$QuranSurahsTableTableManager(
      $_db,
      $_db.quranSurahs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surahIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuranTranslationsTableFilterComposer
    extends Composer<_$IslamicDatabase, $QuranTranslationsTable> {
  $$QuranTranslationsTableFilterComposer({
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

  ColumnFilters<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationText => $composableBuilder(
    column: $table.translationText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get footnotes => $composableBuilder(
    column: $table.footnotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnFilters(column),
  );

  $$QuranTranslationSourcesTableFilterComposer get translationSourceId {
    final $$QuranTranslationSourcesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.translationSourceId,
          referencedTable: $db.quranTranslationSources,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationSourcesTableFilterComposer(
                $db: $db,
                $table: $db.quranTranslationSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$QuranSurahsTableFilterComposer get surahId {
    final $$QuranSurahsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableFilterComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTranslationsTableOrderingComposer
    extends Composer<_$IslamicDatabase, $QuranTranslationsTable> {
  $$QuranTranslationsTableOrderingComposer({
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

  ColumnOrderings<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationText => $composableBuilder(
    column: $table.translationText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get footnotes => $composableBuilder(
    column: $table.footnotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuranTranslationSourcesTableOrderingComposer get translationSourceId {
    final $$QuranTranslationSourcesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.translationSourceId,
          referencedTable: $db.quranTranslationSources,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationSourcesTableOrderingComposer(
                $db: $db,
                $table: $db.quranTranslationSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$QuranSurahsTableOrderingComposer get surahId {
    final $$QuranSurahsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableOrderingComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTranslationsTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $QuranTranslationsTable> {
  $$QuranTranslationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationText => $composableBuilder(
    column: $table.translationText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get footnotes =>
      $composableBuilder(column: $table.footnotes, builder: (column) => column);

  GeneratedColumn<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => column,
  );

  $$QuranTranslationSourcesTableAnnotationComposer get translationSourceId {
    final $$QuranTranslationSourcesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.translationSourceId,
          referencedTable: $db.quranTranslationSources,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$QuranTranslationSourcesTableAnnotationComposer(
                $db: $db,
                $table: $db.quranTranslationSources,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$QuranSurahsTableAnnotationComposer get surahId {
    final $$QuranSurahsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableAnnotationComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTranslationsTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $QuranTranslationsTable,
          QuranTranslation,
          $$QuranTranslationsTableFilterComposer,
          $$QuranTranslationsTableOrderingComposer,
          $$QuranTranslationsTableAnnotationComposer,
          $$QuranTranslationsTableCreateCompanionBuilder,
          $$QuranTranslationsTableUpdateCompanionBuilder,
          (QuranTranslation, $$QuranTranslationsTableReferences),
          QuranTranslation,
          PrefetchHooks Function({bool translationSourceId, bool surahId})
        > {
  $$QuranTranslationsTableTableManager(
    _$IslamicDatabase db,
    $QuranTranslationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranTranslationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranTranslationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranTranslationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> translationSourceId = const Value.absent(),
                Value<int> surahId = const Value.absent(),
                Value<int> ayahNumber = const Value.absent(),
                Value<String> translationText = const Value.absent(),
                Value<String?> footnotes = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => QuranTranslationsCompanion(
                id: id,
                translationSourceId: translationSourceId,
                surahId: surahId,
                ayahNumber: ayahNumber,
                translationText: translationText,
                footnotes: footnotes,
                searchTextEn: searchTextEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int translationSourceId,
                required int surahId,
                required int ayahNumber,
                required String translationText,
                Value<String?> footnotes = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => QuranTranslationsCompanion.insert(
                id: id,
                translationSourceId: translationSourceId,
                surahId: surahId,
                ayahNumber: ayahNumber,
                translationText: translationText,
                footnotes: footnotes,
                searchTextEn: searchTextEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranTranslationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({translationSourceId = false, surahId = false}) {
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
                        if (translationSourceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.translationSourceId,
                                    referencedTable:
                                        $$QuranTranslationsTableReferences
                                            ._translationSourceIdTable(db),
                                    referencedColumn:
                                        $$QuranTranslationsTableReferences
                                            ._translationSourceIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (surahId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.surahId,
                                    referencedTable:
                                        $$QuranTranslationsTableReferences
                                            ._surahIdTable(db),
                                    referencedColumn:
                                        $$QuranTranslationsTableReferences
                                            ._surahIdTable(db)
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

typedef $$QuranTranslationsTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $QuranTranslationsTable,
      QuranTranslation,
      $$QuranTranslationsTableFilterComposer,
      $$QuranTranslationsTableOrderingComposer,
      $$QuranTranslationsTableAnnotationComposer,
      $$QuranTranslationsTableCreateCompanionBuilder,
      $$QuranTranslationsTableUpdateCompanionBuilder,
      (QuranTranslation, $$QuranTranslationsTableReferences),
      QuranTranslation,
      PrefetchHooks Function({bool translationSourceId, bool surahId})
    >;
typedef $$TafsirSourcesTableCreateCompanionBuilder =
    TafsirSourcesCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      required String scholarAr,
      required String scholarEn,
      required String bookTitleAr,
      Value<bool> isSummary,
      Value<String?> version,
      required int sourceId,
    });
typedef $$TafsirSourcesTableUpdateCompanionBuilder =
    TafsirSourcesCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> scholarAr,
      Value<String> scholarEn,
      Value<String> bookTitleAr,
      Value<bool> isSummary,
      Value<String?> version,
      Value<int> sourceId,
    });

final class $$TafsirSourcesTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $TafsirSourcesTable, TafsirSource> {
  $$TafsirSourcesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(db.tafsirSources.sourceId, db.islamicSources.id),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuranTafsirTable, List<QuranTafsirData>>
  _quranTafsirRefsTable(_$IslamicDatabase db) => MultiTypedResultKey.fromTable(
    db.quranTafsir,
    aliasName: $_aliasNameGenerator(
      db.tafsirSources.id,
      db.quranTafsir.tafsirSourceId,
    ),
  );

  $$QuranTafsirTableProcessedTableManager get quranTafsirRefs {
    final manager = $$QuranTafsirTableTableManager(
      $_db,
      $_db.quranTafsir,
    ).filter((f) => f.tafsirSourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quranTafsirRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TafsirSourcesTableFilterComposer
    extends Composer<_$IslamicDatabase, $TafsirSourcesTable> {
  $$TafsirSourcesTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scholarAr => $composableBuilder(
    column: $table.scholarAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scholarEn => $composableBuilder(
    column: $table.scholarEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSummary => $composableBuilder(
    column: $table.isSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> quranTafsirRefs(
    Expression<bool> Function($$QuranTafsirTableFilterComposer f) f,
  ) {
    final $$QuranTafsirTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranTafsir,
      getReferencedColumn: (t) => t.tafsirSourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranTafsirTableFilterComposer(
            $db: $db,
            $table: $db.quranTafsir,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TafsirSourcesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $TafsirSourcesTable> {
  $$TafsirSourcesTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scholarAr => $composableBuilder(
    column: $table.scholarAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scholarEn => $composableBuilder(
    column: $table.scholarEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSummary => $composableBuilder(
    column: $table.isSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TafsirSourcesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $TafsirSourcesTable> {
  $$TafsirSourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get scholarAr =>
      $composableBuilder(column: $table.scholarAr, builder: (column) => column);

  GeneratedColumn<String> get scholarEn =>
      $composableBuilder(column: $table.scholarEn, builder: (column) => column);

  GeneratedColumn<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSummary =>
      $composableBuilder(column: $table.isSummary, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> quranTafsirRefs<T extends Object>(
    Expression<T> Function($$QuranTafsirTableAnnotationComposer a) f,
  ) {
    final $$QuranTafsirTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quranTafsir,
      getReferencedColumn: (t) => t.tafsirSourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranTafsirTableAnnotationComposer(
            $db: $db,
            $table: $db.quranTafsir,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TafsirSourcesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $TafsirSourcesTable,
          TafsirSource,
          $$TafsirSourcesTableFilterComposer,
          $$TafsirSourcesTableOrderingComposer,
          $$TafsirSourcesTableAnnotationComposer,
          $$TafsirSourcesTableCreateCompanionBuilder,
          $$TafsirSourcesTableUpdateCompanionBuilder,
          (TafsirSource, $$TafsirSourcesTableReferences),
          TafsirSource,
          PrefetchHooks Function({bool sourceId, bool quranTafsirRefs})
        > {
  $$TafsirSourcesTableTableManager(
    _$IslamicDatabase db,
    $TafsirSourcesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TafsirSourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TafsirSourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TafsirSourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> scholarAr = const Value.absent(),
                Value<String> scholarEn = const Value.absent(),
                Value<String> bookTitleAr = const Value.absent(),
                Value<bool> isSummary = const Value.absent(),
                Value<String?> version = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
              }) => TafsirSourcesCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                scholarAr: scholarAr,
                scholarEn: scholarEn,
                bookTitleAr: bookTitleAr,
                isSummary: isSummary,
                version: version,
                sourceId: sourceId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                required String scholarAr,
                required String scholarEn,
                required String bookTitleAr,
                Value<bool> isSummary = const Value.absent(),
                Value<String?> version = const Value.absent(),
                required int sourceId,
              }) => TafsirSourcesCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                scholarAr: scholarAr,
                scholarEn: scholarEn,
                bookTitleAr: bookTitleAr,
                isSummary: isSummary,
                version: version,
                sourceId: sourceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TafsirSourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceId = false, quranTafsirRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (quranTafsirRefs) db.quranTafsir],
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
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable: $$TafsirSourcesTableReferences
                                    ._sourceIdTable(db),
                                referencedColumn: $$TafsirSourcesTableReferences
                                    ._sourceIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (quranTafsirRefs)
                    await $_getPrefetchedData<
                      TafsirSource,
                      $TafsirSourcesTable,
                      QuranTafsirData
                    >(
                      currentTable: table,
                      referencedTable: $$TafsirSourcesTableReferences
                          ._quranTafsirRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TafsirSourcesTableReferences(
                            db,
                            table,
                            p0,
                          ).quranTafsirRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.tafsirSourceId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TafsirSourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $TafsirSourcesTable,
      TafsirSource,
      $$TafsirSourcesTableFilterComposer,
      $$TafsirSourcesTableOrderingComposer,
      $$TafsirSourcesTableAnnotationComposer,
      $$TafsirSourcesTableCreateCompanionBuilder,
      $$TafsirSourcesTableUpdateCompanionBuilder,
      (TafsirSource, $$TafsirSourcesTableReferences),
      TafsirSource,
      PrefetchHooks Function({bool sourceId, bool quranTafsirRefs})
    >;
typedef $$QuranTafsirTableCreateCompanionBuilder =
    QuranTafsirCompanion Function({
      Value<int> id,
      required int tafsirSourceId,
      required int surahId,
      required int ayahNumber,
      required String tafsirText,
      Value<String?> volume,
      Value<String?> pageNumber,
      Value<String> searchTextAr,
    });
typedef $$QuranTafsirTableUpdateCompanionBuilder =
    QuranTafsirCompanion Function({
      Value<int> id,
      Value<int> tafsirSourceId,
      Value<int> surahId,
      Value<int> ayahNumber,
      Value<String> tafsirText,
      Value<String?> volume,
      Value<String?> pageNumber,
      Value<String> searchTextAr,
    });

final class $$QuranTafsirTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $QuranTafsirTable, QuranTafsirData> {
  $$QuranTafsirTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TafsirSourcesTable _tafsirSourceIdTable(_$IslamicDatabase db) =>
      db.tafsirSources.createAlias(
        $_aliasNameGenerator(
          db.quranTafsir.tafsirSourceId,
          db.tafsirSources.id,
        ),
      );

  $$TafsirSourcesTableProcessedTableManager get tafsirSourceId {
    final $_column = $_itemColumn<int>('tafsir_source_id')!;

    final manager = $$TafsirSourcesTableTableManager(
      $_db,
      $_db.tafsirSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tafsirSourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $QuranSurahsTable _surahIdTable(_$IslamicDatabase db) =>
      db.quranSurahs.createAlias(
        $_aliasNameGenerator(db.quranTafsir.surahId, db.quranSurahs.id),
      );

  $$QuranSurahsTableProcessedTableManager get surahId {
    final $_column = $_itemColumn<int>('surah_id')!;

    final manager = $$QuranSurahsTableTableManager(
      $_db,
      $_db.quranSurahs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_surahIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuranTafsirTableFilterComposer
    extends Composer<_$IslamicDatabase, $QuranTafsirTable> {
  $$QuranTafsirTableFilterComposer({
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

  ColumnFilters<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pageNumber => $composableBuilder(
    column: $table.pageNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnFilters(column),
  );

  $$TafsirSourcesTableFilterComposer get tafsirSourceId {
    final $$TafsirSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tafsirSourceId,
      referencedTable: $db.tafsirSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TafsirSourcesTableFilterComposer(
            $db: $db,
            $table: $db.tafsirSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$QuranSurahsTableFilterComposer get surahId {
    final $$QuranSurahsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableFilterComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTafsirTableOrderingComposer
    extends Composer<_$IslamicDatabase, $QuranTafsirTable> {
  $$QuranTafsirTableOrderingComposer({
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

  ColumnOrderings<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get volume => $composableBuilder(
    column: $table.volume,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pageNumber => $composableBuilder(
    column: $table.pageNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  $$TafsirSourcesTableOrderingComposer get tafsirSourceId {
    final $$TafsirSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tafsirSourceId,
      referencedTable: $db.tafsirSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TafsirSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.tafsirSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$QuranSurahsTableOrderingComposer get surahId {
    final $$QuranSurahsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableOrderingComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTafsirTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $QuranTafsirTable> {
  $$QuranTafsirTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get ayahNumber => $composableBuilder(
    column: $table.ayahNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tafsirText => $composableBuilder(
    column: $table.tafsirText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get volume =>
      $composableBuilder(column: $table.volume, builder: (column) => column);

  GeneratedColumn<String> get pageNumber => $composableBuilder(
    column: $table.pageNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => column,
  );

  $$TafsirSourcesTableAnnotationComposer get tafsirSourceId {
    final $$TafsirSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.tafsirSourceId,
      referencedTable: $db.tafsirSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TafsirSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.tafsirSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$QuranSurahsTableAnnotationComposer get surahId {
    final $$QuranSurahsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.surahId,
      referencedTable: $db.quranSurahs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranSurahsTableAnnotationComposer(
            $db: $db,
            $table: $db.quranSurahs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuranTafsirTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $QuranTafsirTable,
          QuranTafsirData,
          $$QuranTafsirTableFilterComposer,
          $$QuranTafsirTableOrderingComposer,
          $$QuranTafsirTableAnnotationComposer,
          $$QuranTafsirTableCreateCompanionBuilder,
          $$QuranTafsirTableUpdateCompanionBuilder,
          (QuranTafsirData, $$QuranTafsirTableReferences),
          QuranTafsirData,
          PrefetchHooks Function({bool tafsirSourceId, bool surahId})
        > {
  $$QuranTafsirTableTableManager(_$IslamicDatabase db, $QuranTafsirTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuranTafsirTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuranTafsirTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuranTafsirTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> tafsirSourceId = const Value.absent(),
                Value<int> surahId = const Value.absent(),
                Value<int> ayahNumber = const Value.absent(),
                Value<String> tafsirText = const Value.absent(),
                Value<String?> volume = const Value.absent(),
                Value<String?> pageNumber = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
              }) => QuranTafsirCompanion(
                id: id,
                tafsirSourceId: tafsirSourceId,
                surahId: surahId,
                ayahNumber: ayahNumber,
                tafsirText: tafsirText,
                volume: volume,
                pageNumber: pageNumber,
                searchTextAr: searchTextAr,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int tafsirSourceId,
                required int surahId,
                required int ayahNumber,
                required String tafsirText,
                Value<String?> volume = const Value.absent(),
                Value<String?> pageNumber = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
              }) => QuranTafsirCompanion.insert(
                id: id,
                tafsirSourceId: tafsirSourceId,
                surahId: surahId,
                ayahNumber: ayahNumber,
                tafsirText: tafsirText,
                volume: volume,
                pageNumber: pageNumber,
                searchTextAr: searchTextAr,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuranTafsirTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({tafsirSourceId = false, surahId = false}) {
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
                    if (tafsirSourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.tafsirSourceId,
                                referencedTable: $$QuranTafsirTableReferences
                                    ._tafsirSourceIdTable(db),
                                referencedColumn: $$QuranTafsirTableReferences
                                    ._tafsirSourceIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (surahId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.surahId,
                                referencedTable: $$QuranTafsirTableReferences
                                    ._surahIdTable(db),
                                referencedColumn: $$QuranTafsirTableReferences
                                    ._surahIdTable(db)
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

typedef $$QuranTafsirTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $QuranTafsirTable,
      QuranTafsirData,
      $$QuranTafsirTableFilterComposer,
      $$QuranTafsirTableOrderingComposer,
      $$QuranTafsirTableAnnotationComposer,
      $$QuranTafsirTableCreateCompanionBuilder,
      $$QuranTafsirTableUpdateCompanionBuilder,
      (QuranTafsirData, $$QuranTafsirTableReferences),
      QuranTafsirData,
      PrefetchHooks Function({bool tafsirSourceId, bool surahId})
    >;
typedef $$HadithBooksTableCreateCompanionBuilder =
    HadithBooksCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      required String authorAr,
      required String authorEn,
      required int sourceId,
    });
typedef $$HadithBooksTableUpdateCompanionBuilder =
    HadithBooksCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> authorAr,
      Value<String> authorEn,
      Value<int> sourceId,
    });

final class $$HadithBooksTableReferences
    extends BaseReferences<_$IslamicDatabase, $HadithBooksTable, HadithBook> {
  $$HadithBooksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(db.hadithBooks.sourceId, db.islamicSources.id),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$HadithEntriesTable, List<HadithEntry>>
  _hadithEntriesRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hadithEntries,
        aliasName: $_aliasNameGenerator(
          db.hadithBooks.id,
          db.hadithEntries.bookId,
        ),
      );

  $$HadithEntriesTableProcessedTableManager get hadithEntriesRefs {
    final manager = $$HadithEntriesTableTableManager(
      $_db,
      $_db.hadithEntries,
    ).filter((f) => f.bookId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_hadithEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HadithBooksTableFilterComposer
    extends Composer<_$IslamicDatabase, $HadithBooksTable> {
  $$HadithBooksTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorAr => $composableBuilder(
    column: $table.authorAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get authorEn => $composableBuilder(
    column: $table.authorEn,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> hadithEntriesRefs(
    Expression<bool> Function($$HadithEntriesTableFilterComposer f) f,
  ) {
    final $$HadithEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableFilterComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithBooksTableOrderingComposer
    extends Composer<_$IslamicDatabase, $HadithBooksTable> {
  $$HadithBooksTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorAr => $composableBuilder(
    column: $table.authorAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get authorEn => $composableBuilder(
    column: $table.authorEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithBooksTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $HadithBooksTable> {
  $$HadithBooksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get authorAr =>
      $composableBuilder(column: $table.authorAr, builder: (column) => column);

  GeneratedColumn<String> get authorEn =>
      $composableBuilder(column: $table.authorEn, builder: (column) => column);

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> hadithEntriesRefs<T extends Object>(
    Expression<T> Function($$HadithEntriesTableAnnotationComposer a) f,
  ) {
    final $$HadithEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.bookId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithBooksTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $HadithBooksTable,
          HadithBook,
          $$HadithBooksTableFilterComposer,
          $$HadithBooksTableOrderingComposer,
          $$HadithBooksTableAnnotationComposer,
          $$HadithBooksTableCreateCompanionBuilder,
          $$HadithBooksTableUpdateCompanionBuilder,
          (HadithBook, $$HadithBooksTableReferences),
          HadithBook,
          PrefetchHooks Function({bool sourceId, bool hadithEntriesRefs})
        > {
  $$HadithBooksTableTableManager(_$IslamicDatabase db, $HadithBooksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithBooksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithBooksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithBooksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> authorAr = const Value.absent(),
                Value<String> authorEn = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
              }) => HadithBooksCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                authorAr: authorAr,
                authorEn: authorEn,
                sourceId: sourceId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                required String authorAr,
                required String authorEn,
                required int sourceId,
              }) => HadithBooksCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                authorAr: authorAr,
                authorEn: authorEn,
                sourceId: sourceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithBooksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({sourceId = false, hadithEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (hadithEntriesRefs) db.hadithEntries,
                  ],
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
                        if (sourceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.sourceId,
                                    referencedTable:
                                        $$HadithBooksTableReferences
                                            ._sourceIdTable(db),
                                    referencedColumn:
                                        $$HadithBooksTableReferences
                                            ._sourceIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (hadithEntriesRefs)
                        await $_getPrefetchedData<
                          HadithBook,
                          $HadithBooksTable,
                          HadithEntry
                        >(
                          currentTable: table,
                          referencedTable: $$HadithBooksTableReferences
                              ._hadithEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HadithBooksTableReferences(
                                db,
                                table,
                                p0,
                              ).hadithEntriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.bookId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HadithBooksTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $HadithBooksTable,
      HadithBook,
      $$HadithBooksTableFilterComposer,
      $$HadithBooksTableOrderingComposer,
      $$HadithBooksTableAnnotationComposer,
      $$HadithBooksTableCreateCompanionBuilder,
      $$HadithBooksTableUpdateCompanionBuilder,
      (HadithBook, $$HadithBooksTableReferences),
      HadithBook,
      PrefetchHooks Function({bool sourceId, bool hadithEntriesRefs})
    >;
typedef $$HadithEntriesTableCreateCompanionBuilder =
    HadithEntriesCompanion Function({
      Value<int> id,
      required int bookId,
      required String hadithNumber,
      Value<String?> chapterAr,
      Value<String?> chapterEn,
      Value<String?> narratorAr,
      Value<String?> narratorEn,
      required String hadithTextAr,
      Value<String?> hadithTextEn,
      Value<String?> titleAr,
      Value<String?> titleEn,
      Value<String?> explanationAr,
      Value<String?> explanationEn,
      Value<String?> referenceAr,
      Value<String?> takhrijAr,
      Value<String> translationStatus,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
    });
typedef $$HadithEntriesTableUpdateCompanionBuilder =
    HadithEntriesCompanion Function({
      Value<int> id,
      Value<int> bookId,
      Value<String> hadithNumber,
      Value<String?> chapterAr,
      Value<String?> chapterEn,
      Value<String?> narratorAr,
      Value<String?> narratorEn,
      Value<String> hadithTextAr,
      Value<String?> hadithTextEn,
      Value<String?> titleAr,
      Value<String?> titleEn,
      Value<String?> explanationAr,
      Value<String?> explanationEn,
      Value<String?> referenceAr,
      Value<String?> takhrijAr,
      Value<String> translationStatus,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
    });

final class $$HadithEntriesTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $HadithEntriesTable, HadithEntry> {
  $$HadithEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HadithBooksTable _bookIdTable(_$IslamicDatabase db) =>
      db.hadithBooks.createAlias(
        $_aliasNameGenerator(db.hadithEntries.bookId, db.hadithBooks.id),
      );

  $$HadithBooksTableProcessedTableManager get bookId {
    final $_column = $_itemColumn<int>('book_id')!;

    final manager = $$HadithBooksTableTableManager(
      $_db,
      $_db.hadithBooks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bookIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$HadithGradingsTable, List<HadithGrading>>
  _hadithGradingsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hadithGradings,
        aliasName: $_aliasNameGenerator(
          db.hadithEntries.id,
          db.hadithGradings.hadithId,
        ),
      );

  $$HadithGradingsTableProcessedTableManager get hadithGradingsRefs {
    final manager = $$HadithGradingsTableTableManager(
      $_db,
      $_db.hadithGradings,
    ).filter((f) => f.hadithId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_hadithGradingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HadithExplanationsTable, List<HadithExplanation>>
  _hadithExplanationsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hadithExplanations,
        aliasName: $_aliasNameGenerator(
          db.hadithEntries.id,
          db.hadithExplanations.hadithId,
        ),
      );

  $$HadithExplanationsTableProcessedTableManager get hadithExplanationsRefs {
    final manager = $$HadithExplanationsTableTableManager(
      $_db,
      $_db.hadithExplanations,
    ).filter((f) => f.hadithId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hadithExplanationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HadithEntriesTableFilterComposer
    extends Composer<_$IslamicDatabase, $HadithEntriesTable> {
  $$HadithEntriesTableFilterComposer({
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

  ColumnFilters<String> get hadithNumber => $composableBuilder(
    column: $table.hadithNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapterAr => $composableBuilder(
    column: $table.chapterAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get chapterEn => $composableBuilder(
    column: $table.chapterEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get narratorAr => $composableBuilder(
    column: $table.narratorAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get narratorEn => $composableBuilder(
    column: $table.narratorEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hadithTextAr => $composableBuilder(
    column: $table.hadithTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hadithTextEn => $composableBuilder(
    column: $table.hadithTextEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleAr => $composableBuilder(
    column: $table.titleAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleEn => $composableBuilder(
    column: $table.titleEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanationAr => $composableBuilder(
    column: $table.explanationAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get referenceAr => $composableBuilder(
    column: $table.referenceAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get takhrijAr => $composableBuilder(
    column: $table.takhrijAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnFilters(column),
  );

  $$HadithBooksTableFilterComposer get bookId {
    final $$HadithBooksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.hadithBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBooksTableFilterComposer(
            $db: $db,
            $table: $db.hadithBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> hadithGradingsRefs(
    Expression<bool> Function($$HadithGradingsTableFilterComposer f) f,
  ) {
    final $$HadithGradingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithGradings,
      getReferencedColumn: (t) => t.hadithId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithGradingsTableFilterComposer(
            $db: $db,
            $table: $db.hadithGradings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hadithExplanationsRefs(
    Expression<bool> Function($$HadithExplanationsTableFilterComposer f) f,
  ) {
    final $$HadithExplanationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithExplanations,
      getReferencedColumn: (t) => t.hadithId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithExplanationsTableFilterComposer(
            $db: $db,
            $table: $db.hadithExplanations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HadithEntriesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $HadithEntriesTable> {
  $$HadithEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get hadithNumber => $composableBuilder(
    column: $table.hadithNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapterAr => $composableBuilder(
    column: $table.chapterAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get chapterEn => $composableBuilder(
    column: $table.chapterEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get narratorAr => $composableBuilder(
    column: $table.narratorAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get narratorEn => $composableBuilder(
    column: $table.narratorEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hadithTextAr => $composableBuilder(
    column: $table.hadithTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hadithTextEn => $composableBuilder(
    column: $table.hadithTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleAr => $composableBuilder(
    column: $table.titleAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleEn => $composableBuilder(
    column: $table.titleEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanationAr => $composableBuilder(
    column: $table.explanationAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get referenceAr => $composableBuilder(
    column: $table.referenceAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get takhrijAr => $composableBuilder(
    column: $table.takhrijAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$HadithBooksTableOrderingComposer get bookId {
    final $$HadithBooksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.hadithBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBooksTableOrderingComposer(
            $db: $db,
            $table: $db.hadithBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithEntriesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $HadithEntriesTable> {
  $$HadithEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get hadithNumber => $composableBuilder(
    column: $table.hadithNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get chapterAr =>
      $composableBuilder(column: $table.chapterAr, builder: (column) => column);

  GeneratedColumn<String> get chapterEn =>
      $composableBuilder(column: $table.chapterEn, builder: (column) => column);

  GeneratedColumn<String> get narratorAr => $composableBuilder(
    column: $table.narratorAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get narratorEn => $composableBuilder(
    column: $table.narratorEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hadithTextAr => $composableBuilder(
    column: $table.hadithTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hadithTextEn => $composableBuilder(
    column: $table.hadithTextEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get titleAr =>
      $composableBuilder(column: $table.titleAr, builder: (column) => column);

  GeneratedColumn<String> get titleEn =>
      $composableBuilder(column: $table.titleEn, builder: (column) => column);

  GeneratedColumn<String> get explanationAr => $composableBuilder(
    column: $table.explanationAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get explanationEn => $composableBuilder(
    column: $table.explanationEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get referenceAr => $composableBuilder(
    column: $table.referenceAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get takhrijAr =>
      $composableBuilder(column: $table.takhrijAr, builder: (column) => column);

  GeneratedColumn<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => column,
  );

  $$HadithBooksTableAnnotationComposer get bookId {
    final $$HadithBooksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bookId,
      referencedTable: $db.hadithBooks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithBooksTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithBooks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> hadithGradingsRefs<T extends Object>(
    Expression<T> Function($$HadithGradingsTableAnnotationComposer a) f,
  ) {
    final $$HadithGradingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hadithGradings,
      getReferencedColumn: (t) => t.hadithId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithGradingsTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithGradings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hadithExplanationsRefs<T extends Object>(
    Expression<T> Function($$HadithExplanationsTableAnnotationComposer a) f,
  ) {
    final $$HadithExplanationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hadithExplanations,
          getReferencedColumn: (t) => t.hadithId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HadithExplanationsTableAnnotationComposer(
                $db: $db,
                $table: $db.hadithExplanations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$HadithEntriesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $HadithEntriesTable,
          HadithEntry,
          $$HadithEntriesTableFilterComposer,
          $$HadithEntriesTableOrderingComposer,
          $$HadithEntriesTableAnnotationComposer,
          $$HadithEntriesTableCreateCompanionBuilder,
          $$HadithEntriesTableUpdateCompanionBuilder,
          (HadithEntry, $$HadithEntriesTableReferences),
          HadithEntry,
          PrefetchHooks Function({
            bool bookId,
            bool hadithGradingsRefs,
            bool hadithExplanationsRefs,
          })
        > {
  $$HadithEntriesTableTableManager(
    _$IslamicDatabase db,
    $HadithEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bookId = const Value.absent(),
                Value<String> hadithNumber = const Value.absent(),
                Value<String?> chapterAr = const Value.absent(),
                Value<String?> chapterEn = const Value.absent(),
                Value<String?> narratorAr = const Value.absent(),
                Value<String?> narratorEn = const Value.absent(),
                Value<String> hadithTextAr = const Value.absent(),
                Value<String?> hadithTextEn = const Value.absent(),
                Value<String?> titleAr = const Value.absent(),
                Value<String?> titleEn = const Value.absent(),
                Value<String?> explanationAr = const Value.absent(),
                Value<String?> explanationEn = const Value.absent(),
                Value<String?> referenceAr = const Value.absent(),
                Value<String?> takhrijAr = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => HadithEntriesCompanion(
                id: id,
                bookId: bookId,
                hadithNumber: hadithNumber,
                chapterAr: chapterAr,
                chapterEn: chapterEn,
                narratorAr: narratorAr,
                narratorEn: narratorEn,
                hadithTextAr: hadithTextAr,
                hadithTextEn: hadithTextEn,
                titleAr: titleAr,
                titleEn: titleEn,
                explanationAr: explanationAr,
                explanationEn: explanationEn,
                referenceAr: referenceAr,
                takhrijAr: takhrijAr,
                translationStatus: translationStatus,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bookId,
                required String hadithNumber,
                Value<String?> chapterAr = const Value.absent(),
                Value<String?> chapterEn = const Value.absent(),
                Value<String?> narratorAr = const Value.absent(),
                Value<String?> narratorEn = const Value.absent(),
                required String hadithTextAr,
                Value<String?> hadithTextEn = const Value.absent(),
                Value<String?> titleAr = const Value.absent(),
                Value<String?> titleEn = const Value.absent(),
                Value<String?> explanationAr = const Value.absent(),
                Value<String?> explanationEn = const Value.absent(),
                Value<String?> referenceAr = const Value.absent(),
                Value<String?> takhrijAr = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => HadithEntriesCompanion.insert(
                id: id,
                bookId: bookId,
                hadithNumber: hadithNumber,
                chapterAr: chapterAr,
                chapterEn: chapterEn,
                narratorAr: narratorAr,
                narratorEn: narratorEn,
                hadithTextAr: hadithTextAr,
                hadithTextEn: hadithTextEn,
                titleAr: titleAr,
                titleEn: titleEn,
                explanationAr: explanationAr,
                explanationEn: explanationEn,
                referenceAr: referenceAr,
                takhrijAr: takhrijAr,
                translationStatus: translationStatus,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                bookId = false,
                hadithGradingsRefs = false,
                hadithExplanationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (hadithGradingsRefs) db.hadithGradings,
                    if (hadithExplanationsRefs) db.hadithExplanations,
                  ],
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
                        if (bookId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.bookId,
                                    referencedTable:
                                        $$HadithEntriesTableReferences
                                            ._bookIdTable(db),
                                    referencedColumn:
                                        $$HadithEntriesTableReferences
                                            ._bookIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (hadithGradingsRefs)
                        await $_getPrefetchedData<
                          HadithEntry,
                          $HadithEntriesTable,
                          HadithGrading
                        >(
                          currentTable: table,
                          referencedTable: $$HadithEntriesTableReferences
                              ._hadithGradingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HadithEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).hadithGradingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.hadithId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hadithExplanationsRefs)
                        await $_getPrefetchedData<
                          HadithEntry,
                          $HadithEntriesTable,
                          HadithExplanation
                        >(
                          currentTable: table,
                          referencedTable: $$HadithEntriesTableReferences
                              ._hadithExplanationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HadithEntriesTableReferences(
                                db,
                                table,
                                p0,
                              ).hadithExplanationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.hadithId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HadithEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $HadithEntriesTable,
      HadithEntry,
      $$HadithEntriesTableFilterComposer,
      $$HadithEntriesTableOrderingComposer,
      $$HadithEntriesTableAnnotationComposer,
      $$HadithEntriesTableCreateCompanionBuilder,
      $$HadithEntriesTableUpdateCompanionBuilder,
      (HadithEntry, $$HadithEntriesTableReferences),
      HadithEntry,
      PrefetchHooks Function({
        bool bookId,
        bool hadithGradingsRefs,
        bool hadithExplanationsRefs,
      })
    >;
typedef $$HadithGradingsTableCreateCompanionBuilder =
    HadithGradingsCompanion Function({
      Value<int> id,
      required int hadithId,
      required String gradeAr,
      Value<String?> gradeEn,
      required String gradedByAr,
      Value<String?> gradedByEn,
      Value<String?> gradingSourceRef,
      Value<bool> isVerified,
    });
typedef $$HadithGradingsTableUpdateCompanionBuilder =
    HadithGradingsCompanion Function({
      Value<int> id,
      Value<int> hadithId,
      Value<String> gradeAr,
      Value<String?> gradeEn,
      Value<String> gradedByAr,
      Value<String?> gradedByEn,
      Value<String?> gradingSourceRef,
      Value<bool> isVerified,
    });

final class $$HadithGradingsTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $HadithGradingsTable, HadithGrading> {
  $$HadithGradingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HadithEntriesTable _hadithIdTable(_$IslamicDatabase db) =>
      db.hadithEntries.createAlias(
        $_aliasNameGenerator(db.hadithGradings.hadithId, db.hadithEntries.id),
      );

  $$HadithEntriesTableProcessedTableManager get hadithId {
    final $_column = $_itemColumn<int>('hadith_id')!;

    final manager = $$HadithEntriesTableTableManager(
      $_db,
      $_db.hadithEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_hadithIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HadithGradingsTableFilterComposer
    extends Composer<_$IslamicDatabase, $HadithGradingsTable> {
  $$HadithGradingsTableFilterComposer({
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

  ColumnFilters<String> get gradeAr => $composableBuilder(
    column: $table.gradeAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradeEn => $composableBuilder(
    column: $table.gradeEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradedByAr => $composableBuilder(
    column: $table.gradedByAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradedByEn => $composableBuilder(
    column: $table.gradedByEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradingSourceRef => $composableBuilder(
    column: $table.gradingSourceRef,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnFilters(column),
  );

  $$HadithEntriesTableFilterComposer get hadithId {
    final $$HadithEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hadithId,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableFilterComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithGradingsTableOrderingComposer
    extends Composer<_$IslamicDatabase, $HadithGradingsTable> {
  $$HadithGradingsTableOrderingComposer({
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

  ColumnOrderings<String> get gradeAr => $composableBuilder(
    column: $table.gradeAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradeEn => $composableBuilder(
    column: $table.gradeEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradedByAr => $composableBuilder(
    column: $table.gradedByAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradedByEn => $composableBuilder(
    column: $table.gradedByEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradingSourceRef => $composableBuilder(
    column: $table.gradingSourceRef,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => ColumnOrderings(column),
  );

  $$HadithEntriesTableOrderingComposer get hadithId {
    final $$HadithEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hadithId,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithGradingsTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $HadithGradingsTable> {
  $$HadithGradingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gradeAr =>
      $composableBuilder(column: $table.gradeAr, builder: (column) => column);

  GeneratedColumn<String> get gradeEn =>
      $composableBuilder(column: $table.gradeEn, builder: (column) => column);

  GeneratedColumn<String> get gradedByAr => $composableBuilder(
    column: $table.gradedByAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gradedByEn => $composableBuilder(
    column: $table.gradedByEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gradingSourceRef => $composableBuilder(
    column: $table.gradingSourceRef,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isVerified => $composableBuilder(
    column: $table.isVerified,
    builder: (column) => column,
  );

  $$HadithEntriesTableAnnotationComposer get hadithId {
    final $$HadithEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hadithId,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithGradingsTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $HadithGradingsTable,
          HadithGrading,
          $$HadithGradingsTableFilterComposer,
          $$HadithGradingsTableOrderingComposer,
          $$HadithGradingsTableAnnotationComposer,
          $$HadithGradingsTableCreateCompanionBuilder,
          $$HadithGradingsTableUpdateCompanionBuilder,
          (HadithGrading, $$HadithGradingsTableReferences),
          HadithGrading,
          PrefetchHooks Function({bool hadithId})
        > {
  $$HadithGradingsTableTableManager(
    _$IslamicDatabase db,
    $HadithGradingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithGradingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithGradingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithGradingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> hadithId = const Value.absent(),
                Value<String> gradeAr = const Value.absent(),
                Value<String?> gradeEn = const Value.absent(),
                Value<String> gradedByAr = const Value.absent(),
                Value<String?> gradedByEn = const Value.absent(),
                Value<String?> gradingSourceRef = const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
              }) => HadithGradingsCompanion(
                id: id,
                hadithId: hadithId,
                gradeAr: gradeAr,
                gradeEn: gradeEn,
                gradedByAr: gradedByAr,
                gradedByEn: gradedByEn,
                gradingSourceRef: gradingSourceRef,
                isVerified: isVerified,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int hadithId,
                required String gradeAr,
                Value<String?> gradeEn = const Value.absent(),
                required String gradedByAr,
                Value<String?> gradedByEn = const Value.absent(),
                Value<String?> gradingSourceRef = const Value.absent(),
                Value<bool> isVerified = const Value.absent(),
              }) => HadithGradingsCompanion.insert(
                id: id,
                hadithId: hadithId,
                gradeAr: gradeAr,
                gradeEn: gradeEn,
                gradedByAr: gradedByAr,
                gradedByEn: gradedByEn,
                gradingSourceRef: gradingSourceRef,
                isVerified: isVerified,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithGradingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({hadithId = false}) {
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
                    if (hadithId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.hadithId,
                                referencedTable: $$HadithGradingsTableReferences
                                    ._hadithIdTable(db),
                                referencedColumn:
                                    $$HadithGradingsTableReferences
                                        ._hadithIdTable(db)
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

typedef $$HadithGradingsTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $HadithGradingsTable,
      HadithGrading,
      $$HadithGradingsTableFilterComposer,
      $$HadithGradingsTableOrderingComposer,
      $$HadithGradingsTableAnnotationComposer,
      $$HadithGradingsTableCreateCompanionBuilder,
      $$HadithGradingsTableUpdateCompanionBuilder,
      (HadithGrading, $$HadithGradingsTableReferences),
      HadithGrading,
      PrefetchHooks Function({bool hadithId})
    >;
typedef $$HadithExplanationsTableCreateCompanionBuilder =
    HadithExplanationsCompanion Function({
      Value<int> id,
      required int hadithId,
      required String explanationTextAr,
      required String scholarAr,
      required String bookTitleAr,
      Value<String?> volumePage,
      required int sourceId,
    });
typedef $$HadithExplanationsTableUpdateCompanionBuilder =
    HadithExplanationsCompanion Function({
      Value<int> id,
      Value<int> hadithId,
      Value<String> explanationTextAr,
      Value<String> scholarAr,
      Value<String> bookTitleAr,
      Value<String?> volumePage,
      Value<int> sourceId,
    });

final class $$HadithExplanationsTableReferences
    extends
        BaseReferences<
          _$IslamicDatabase,
          $HadithExplanationsTable,
          HadithExplanation
        > {
  $$HadithExplanationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HadithEntriesTable _hadithIdTable(_$IslamicDatabase db) =>
      db.hadithEntries.createAlias(
        $_aliasNameGenerator(
          db.hadithExplanations.hadithId,
          db.hadithEntries.id,
        ),
      );

  $$HadithEntriesTableProcessedTableManager get hadithId {
    final $_column = $_itemColumn<int>('hadith_id')!;

    final manager = $$HadithEntriesTableTableManager(
      $_db,
      $_db.hadithEntries,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_hadithIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(
          db.hadithExplanations.sourceId,
          db.islamicSources.id,
        ),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HadithExplanationsTableFilterComposer
    extends Composer<_$IslamicDatabase, $HadithExplanationsTable> {
  $$HadithExplanationsTableFilterComposer({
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

  ColumnFilters<String> get explanationTextAr => $composableBuilder(
    column: $table.explanationTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get scholarAr => $composableBuilder(
    column: $table.scholarAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get volumePage => $composableBuilder(
    column: $table.volumePage,
    builder: (column) => ColumnFilters(column),
  );

  $$HadithEntriesTableFilterComposer get hadithId {
    final $$HadithEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hadithId,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableFilterComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithExplanationsTableOrderingComposer
    extends Composer<_$IslamicDatabase, $HadithExplanationsTable> {
  $$HadithExplanationsTableOrderingComposer({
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

  ColumnOrderings<String> get explanationTextAr => $composableBuilder(
    column: $table.explanationTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get scholarAr => $composableBuilder(
    column: $table.scholarAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get volumePage => $composableBuilder(
    column: $table.volumePage,
    builder: (column) => ColumnOrderings(column),
  );

  $$HadithEntriesTableOrderingComposer get hadithId {
    final $$HadithEntriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hadithId,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableOrderingComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithExplanationsTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $HadithExplanationsTable> {
  $$HadithExplanationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get explanationTextAr => $composableBuilder(
    column: $table.explanationTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get scholarAr =>
      $composableBuilder(column: $table.scholarAr, builder: (column) => column);

  GeneratedColumn<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get volumePage => $composableBuilder(
    column: $table.volumePage,
    builder: (column) => column,
  );

  $$HadithEntriesTableAnnotationComposer get hadithId {
    final $$HadithEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hadithId,
      referencedTable: $db.hadithEntries,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HadithEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.hadithEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HadithExplanationsTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $HadithExplanationsTable,
          HadithExplanation,
          $$HadithExplanationsTableFilterComposer,
          $$HadithExplanationsTableOrderingComposer,
          $$HadithExplanationsTableAnnotationComposer,
          $$HadithExplanationsTableCreateCompanionBuilder,
          $$HadithExplanationsTableUpdateCompanionBuilder,
          (HadithExplanation, $$HadithExplanationsTableReferences),
          HadithExplanation,
          PrefetchHooks Function({bool hadithId, bool sourceId})
        > {
  $$HadithExplanationsTableTableManager(
    _$IslamicDatabase db,
    $HadithExplanationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HadithExplanationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HadithExplanationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HadithExplanationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> hadithId = const Value.absent(),
                Value<String> explanationTextAr = const Value.absent(),
                Value<String> scholarAr = const Value.absent(),
                Value<String> bookTitleAr = const Value.absent(),
                Value<String?> volumePage = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
              }) => HadithExplanationsCompanion(
                id: id,
                hadithId: hadithId,
                explanationTextAr: explanationTextAr,
                scholarAr: scholarAr,
                bookTitleAr: bookTitleAr,
                volumePage: volumePage,
                sourceId: sourceId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int hadithId,
                required String explanationTextAr,
                required String scholarAr,
                required String bookTitleAr,
                Value<String?> volumePage = const Value.absent(),
                required int sourceId,
              }) => HadithExplanationsCompanion.insert(
                id: id,
                hadithId: hadithId,
                explanationTextAr: explanationTextAr,
                scholarAr: scholarAr,
                bookTitleAr: bookTitleAr,
                volumePage: volumePage,
                sourceId: sourceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HadithExplanationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({hadithId = false, sourceId = false}) {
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
                    if (hadithId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.hadithId,
                                referencedTable:
                                    $$HadithExplanationsTableReferences
                                        ._hadithIdTable(db),
                                referencedColumn:
                                    $$HadithExplanationsTableReferences
                                        ._hadithIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable:
                                    $$HadithExplanationsTableReferences
                                        ._sourceIdTable(db),
                                referencedColumn:
                                    $$HadithExplanationsTableReferences
                                        ._sourceIdTable(db)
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

typedef $$HadithExplanationsTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $HadithExplanationsTable,
      HadithExplanation,
      $$HadithExplanationsTableFilterComposer,
      $$HadithExplanationsTableOrderingComposer,
      $$HadithExplanationsTableAnnotationComposer,
      $$HadithExplanationsTableCreateCompanionBuilder,
      $$HadithExplanationsTableUpdateCompanionBuilder,
      (HadithExplanation, $$HadithExplanationsTableReferences),
      HadithExplanation,
      PrefetchHooks Function({bool hadithId, bool sourceId})
    >;
typedef $$IslamicWisdomCategoriesTableCreateCompanionBuilder =
    IslamicWisdomCategoriesCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      required String icon,
      Value<int> sortOrder,
    });
typedef $$IslamicWisdomCategoriesTableUpdateCompanionBuilder =
    IslamicWisdomCategoriesCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> icon,
      Value<int> sortOrder,
    });

final class $$IslamicWisdomCategoriesTableReferences
    extends
        BaseReferences<
          _$IslamicDatabase,
          $IslamicWisdomCategoriesTable,
          IslamicWisdomCategory
        > {
  $$IslamicWisdomCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$IslamicSayingsTable, List<IslamicSaying>>
  _islamicSayingsRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.islamicSayings,
        aliasName: $_aliasNameGenerator(
          db.islamicWisdomCategories.id,
          db.islamicSayings.categoryId,
        ),
      );

  $$IslamicSayingsTableProcessedTableManager get islamicSayingsRefs {
    final manager = $$IslamicSayingsTableTableManager(
      $_db,
      $_db.islamicSayings,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_islamicSayingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IslamicWisdomCategoriesTableFilterComposer
    extends Composer<_$IslamicDatabase, $IslamicWisdomCategoriesTable> {
  $$IslamicWisdomCategoriesTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> islamicSayingsRefs(
    Expression<bool> Function($$IslamicSayingsTableFilterComposer f) f,
  ) {
    final $$IslamicSayingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.islamicSayings,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSayingsTableFilterComposer(
            $db: $db,
            $table: $db.islamicSayings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicWisdomCategoriesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $IslamicWisdomCategoriesTable> {
  $$IslamicWisdomCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IslamicWisdomCategoriesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $IslamicWisdomCategoriesTable> {
  $$IslamicWisdomCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> islamicSayingsRefs<T extends Object>(
    Expression<T> Function($$IslamicSayingsTableAnnotationComposer a) f,
  ) {
    final $$IslamicSayingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.islamicSayings,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSayingsTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSayings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicWisdomCategoriesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $IslamicWisdomCategoriesTable,
          IslamicWisdomCategory,
          $$IslamicWisdomCategoriesTableFilterComposer,
          $$IslamicWisdomCategoriesTableOrderingComposer,
          $$IslamicWisdomCategoriesTableAnnotationComposer,
          $$IslamicWisdomCategoriesTableCreateCompanionBuilder,
          $$IslamicWisdomCategoriesTableUpdateCompanionBuilder,
          (IslamicWisdomCategory, $$IslamicWisdomCategoriesTableReferences),
          IslamicWisdomCategory,
          PrefetchHooks Function({bool islamicSayingsRefs})
        > {
  $$IslamicWisdomCategoriesTableTableManager(
    _$IslamicDatabase db,
    $IslamicWisdomCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IslamicWisdomCategoriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$IslamicWisdomCategoriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$IslamicWisdomCategoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => IslamicWisdomCategoriesCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                icon: icon,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                required String icon,
                Value<int> sortOrder = const Value.absent(),
              }) => IslamicWisdomCategoriesCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                icon: icon,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IslamicWisdomCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({islamicSayingsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (islamicSayingsRefs) db.islamicSayings,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (islamicSayingsRefs)
                    await $_getPrefetchedData<
                      IslamicWisdomCategory,
                      $IslamicWisdomCategoriesTable,
                      IslamicSaying
                    >(
                      currentTable: table,
                      referencedTable: $$IslamicWisdomCategoriesTableReferences
                          ._islamicSayingsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$IslamicWisdomCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).islamicSayingsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$IslamicWisdomCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $IslamicWisdomCategoriesTable,
      IslamicWisdomCategory,
      $$IslamicWisdomCategoriesTableFilterComposer,
      $$IslamicWisdomCategoriesTableOrderingComposer,
      $$IslamicWisdomCategoriesTableAnnotationComposer,
      $$IslamicWisdomCategoriesTableCreateCompanionBuilder,
      $$IslamicWisdomCategoriesTableUpdateCompanionBuilder,
      (IslamicWisdomCategory, $$IslamicWisdomCategoriesTableReferences),
      IslamicWisdomCategory,
      PrefetchHooks Function({bool islamicSayingsRefs})
    >;
typedef $$IslamicSayingsTableCreateCompanionBuilder =
    IslamicSayingsCompanion Function({
      Value<int> id,
      required int categoryId,
      required String sayingTextAr,
      Value<String?> sayingTextEn,
      Value<String?> speakerAr,
      Value<String?> speakerEn,
      Value<String?> bookTitleAr,
      Value<String?> volumePage,
      Value<String> attributionStatus,
      Value<String> translationStatus,
      required int sourceId,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
    });
typedef $$IslamicSayingsTableUpdateCompanionBuilder =
    IslamicSayingsCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<String> sayingTextAr,
      Value<String?> sayingTextEn,
      Value<String?> speakerAr,
      Value<String?> speakerEn,
      Value<String?> bookTitleAr,
      Value<String?> volumePage,
      Value<String> attributionStatus,
      Value<String> translationStatus,
      Value<int> sourceId,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
    });

final class $$IslamicSayingsTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $IslamicSayingsTable, IslamicSaying> {
  $$IslamicSayingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IslamicWisdomCategoriesTable _categoryIdTable(_$IslamicDatabase db) =>
      db.islamicWisdomCategories.createAlias(
        $_aliasNameGenerator(
          db.islamicSayings.categoryId,
          db.islamicWisdomCategories.id,
        ),
      );

  $$IslamicWisdomCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$IslamicWisdomCategoriesTableTableManager(
      $_db,
      $_db.islamicWisdomCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(db.islamicSayings.sourceId, db.islamicSources.id),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$IslamicSayingsTableFilterComposer
    extends Composer<_$IslamicDatabase, $IslamicSayingsTable> {
  $$IslamicSayingsTableFilterComposer({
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

  ColumnFilters<String> get sayingTextAr => $composableBuilder(
    column: $table.sayingTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sayingTextEn => $composableBuilder(
    column: $table.sayingTextEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speakerAr => $composableBuilder(
    column: $table.speakerAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get speakerEn => $composableBuilder(
    column: $table.speakerEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get volumePage => $composableBuilder(
    column: $table.volumePage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionStatus => $composableBuilder(
    column: $table.attributionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicWisdomCategoriesTableFilterComposer get categoryId {
    final $$IslamicWisdomCategoriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.islamicWisdomCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IslamicWisdomCategoriesTableFilterComposer(
                $db: $db,
                $table: $db.islamicWisdomCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IslamicSayingsTableOrderingComposer
    extends Composer<_$IslamicDatabase, $IslamicSayingsTable> {
  $$IslamicSayingsTableOrderingComposer({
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

  ColumnOrderings<String> get sayingTextAr => $composableBuilder(
    column: $table.sayingTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sayingTextEn => $composableBuilder(
    column: $table.sayingTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speakerAr => $composableBuilder(
    column: $table.speakerAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get speakerEn => $composableBuilder(
    column: $table.speakerEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get volumePage => $composableBuilder(
    column: $table.volumePage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionStatus => $composableBuilder(
    column: $table.attributionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicWisdomCategoriesTableOrderingComposer get categoryId {
    final $$IslamicWisdomCategoriesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.islamicWisdomCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IslamicWisdomCategoriesTableOrderingComposer(
                $db: $db,
                $table: $db.islamicWisdomCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IslamicSayingsTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $IslamicSayingsTable> {
  $$IslamicSayingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sayingTextAr => $composableBuilder(
    column: $table.sayingTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sayingTextEn => $composableBuilder(
    column: $table.sayingTextEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get speakerAr =>
      $composableBuilder(column: $table.speakerAr, builder: (column) => column);

  GeneratedColumn<String> get speakerEn =>
      $composableBuilder(column: $table.speakerEn, builder: (column) => column);

  GeneratedColumn<String> get bookTitleAr => $composableBuilder(
    column: $table.bookTitleAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get volumePage => $composableBuilder(
    column: $table.volumePage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionStatus => $composableBuilder(
    column: $table.attributionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => column,
  );

  $$IslamicWisdomCategoriesTableAnnotationComposer get categoryId {
    final $$IslamicWisdomCategoriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.categoryId,
          referencedTable: $db.islamicWisdomCategories,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$IslamicWisdomCategoriesTableAnnotationComposer(
                $db: $db,
                $table: $db.islamicWisdomCategories,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$IslamicSayingsTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $IslamicSayingsTable,
          IslamicSaying,
          $$IslamicSayingsTableFilterComposer,
          $$IslamicSayingsTableOrderingComposer,
          $$IslamicSayingsTableAnnotationComposer,
          $$IslamicSayingsTableCreateCompanionBuilder,
          $$IslamicSayingsTableUpdateCompanionBuilder,
          (IslamicSaying, $$IslamicSayingsTableReferences),
          IslamicSaying,
          PrefetchHooks Function({bool categoryId, bool sourceId})
        > {
  $$IslamicSayingsTableTableManager(
    _$IslamicDatabase db,
    $IslamicSayingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IslamicSayingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IslamicSayingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IslamicSayingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> sayingTextAr = const Value.absent(),
                Value<String?> sayingTextEn = const Value.absent(),
                Value<String?> speakerAr = const Value.absent(),
                Value<String?> speakerEn = const Value.absent(),
                Value<String?> bookTitleAr = const Value.absent(),
                Value<String?> volumePage = const Value.absent(),
                Value<String> attributionStatus = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => IslamicSayingsCompanion(
                id: id,
                categoryId: categoryId,
                sayingTextAr: sayingTextAr,
                sayingTextEn: sayingTextEn,
                speakerAr: speakerAr,
                speakerEn: speakerEn,
                bookTitleAr: bookTitleAr,
                volumePage: volumePage,
                attributionStatus: attributionStatus,
                translationStatus: translationStatus,
                sourceId: sourceId,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                required String sayingTextAr,
                Value<String?> sayingTextEn = const Value.absent(),
                Value<String?> speakerAr = const Value.absent(),
                Value<String?> speakerEn = const Value.absent(),
                Value<String?> bookTitleAr = const Value.absent(),
                Value<String?> volumePage = const Value.absent(),
                Value<String> attributionStatus = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                required int sourceId,
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => IslamicSayingsCompanion.insert(
                id: id,
                categoryId: categoryId,
                sayingTextAr: sayingTextAr,
                sayingTextEn: sayingTextEn,
                speakerAr: speakerAr,
                speakerEn: speakerEn,
                bookTitleAr: bookTitleAr,
                volumePage: volumePage,
                attributionStatus: attributionStatus,
                translationStatus: translationStatus,
                sourceId: sourceId,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IslamicSayingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false, sourceId = false}) {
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$IslamicSayingsTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn:
                                    $$IslamicSayingsTableReferences
                                        ._categoryIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable: $$IslamicSayingsTableReferences
                                    ._sourceIdTable(db),
                                referencedColumn:
                                    $$IslamicSayingsTableReferences
                                        ._sourceIdTable(db)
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

typedef $$IslamicSayingsTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $IslamicSayingsTable,
      IslamicSaying,
      $$IslamicSayingsTableFilterComposer,
      $$IslamicSayingsTableOrderingComposer,
      $$IslamicSayingsTableAnnotationComposer,
      $$IslamicSayingsTableCreateCompanionBuilder,
      $$IslamicSayingsTableUpdateCompanionBuilder,
      (IslamicSaying, $$IslamicSayingsTableReferences),
      IslamicSaying,
      PrefetchHooks Function({bool categoryId, bool sourceId})
    >;
typedef $$AdhkarCategoriesTableCreateCompanionBuilder =
    AdhkarCategoriesCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      required String icon,
      Value<int> sortOrder,
    });
typedef $$AdhkarCategoriesTableUpdateCompanionBuilder =
    AdhkarCategoriesCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> icon,
      Value<int> sortOrder,
    });

final class $$AdhkarCategoriesTableReferences
    extends
        BaseReferences<
          _$IslamicDatabase,
          $AdhkarCategoriesTable,
          AdhkarCategory
        > {
  $$AdhkarCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$AdhkarEntriesTable, List<AdhkarEntry>>
  _adhkarEntriesRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.adhkarEntries,
        aliasName: $_aliasNameGenerator(
          db.adhkarCategories.id,
          db.adhkarEntries.categoryId,
        ),
      );

  $$AdhkarEntriesTableProcessedTableManager get adhkarEntriesRefs {
    final manager = $$AdhkarEntriesTableTableManager(
      $_db,
      $_db.adhkarEntries,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_adhkarEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AdhkarCategoriesTableFilterComposer
    extends Composer<_$IslamicDatabase, $AdhkarCategoriesTable> {
  $$AdhkarCategoriesTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> adhkarEntriesRefs(
    Expression<bool> Function($$AdhkarEntriesTableFilterComposer f) f,
  ) {
    final $$AdhkarEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.adhkarEntries,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarEntriesTableFilterComposer(
            $db: $db,
            $table: $db.adhkarEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AdhkarCategoriesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $AdhkarCategoriesTable> {
  $$AdhkarCategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AdhkarCategoriesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $AdhkarCategoriesTable> {
  $$AdhkarCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> adhkarEntriesRefs<T extends Object>(
    Expression<T> Function($$AdhkarEntriesTableAnnotationComposer a) f,
  ) {
    final $$AdhkarEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.adhkarEntries,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.adhkarEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AdhkarCategoriesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $AdhkarCategoriesTable,
          AdhkarCategory,
          $$AdhkarCategoriesTableFilterComposer,
          $$AdhkarCategoriesTableOrderingComposer,
          $$AdhkarCategoriesTableAnnotationComposer,
          $$AdhkarCategoriesTableCreateCompanionBuilder,
          $$AdhkarCategoriesTableUpdateCompanionBuilder,
          (AdhkarCategory, $$AdhkarCategoriesTableReferences),
          AdhkarCategory,
          PrefetchHooks Function({bool adhkarEntriesRefs})
        > {
  $$AdhkarCategoriesTableTableManager(
    _$IslamicDatabase db,
    $AdhkarCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdhkarCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdhkarCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdhkarCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => AdhkarCategoriesCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                icon: icon,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                required String icon,
                Value<int> sortOrder = const Value.absent(),
              }) => AdhkarCategoriesCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                icon: icon,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AdhkarCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({adhkarEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (adhkarEntriesRefs) db.adhkarEntries,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (adhkarEntriesRefs)
                    await $_getPrefetchedData<
                      AdhkarCategory,
                      $AdhkarCategoriesTable,
                      AdhkarEntry
                    >(
                      currentTable: table,
                      referencedTable: $$AdhkarCategoriesTableReferences
                          ._adhkarEntriesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AdhkarCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).adhkarEntriesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AdhkarCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $AdhkarCategoriesTable,
      AdhkarCategory,
      $$AdhkarCategoriesTableFilterComposer,
      $$AdhkarCategoriesTableOrderingComposer,
      $$AdhkarCategoriesTableAnnotationComposer,
      $$AdhkarCategoriesTableCreateCompanionBuilder,
      $$AdhkarCategoriesTableUpdateCompanionBuilder,
      (AdhkarCategory, $$AdhkarCategoriesTableReferences),
      AdhkarCategory,
      PrefetchHooks Function({bool adhkarEntriesRefs})
    >;
typedef $$AdhkarEntriesTableCreateCompanionBuilder =
    AdhkarEntriesCompanion Function({
      Value<int> id,
      required int categoryId,
      required String textAr,
      Value<String?> textEn,
      required String sourceAr,
      Value<String?> sourceEn,
      Value<String?> takhrijAr,
      Value<String?> hadithGradeAr,
      Value<int?> repeatCount,
      Value<String?> occasionAr,
      Value<String?> briefNoteAr,
      Value<String> translationStatus,
      required int sourceId,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
    });
typedef $$AdhkarEntriesTableUpdateCompanionBuilder =
    AdhkarEntriesCompanion Function({
      Value<int> id,
      Value<int> categoryId,
      Value<String> textAr,
      Value<String?> textEn,
      Value<String> sourceAr,
      Value<String?> sourceEn,
      Value<String?> takhrijAr,
      Value<String?> hadithGradeAr,
      Value<int?> repeatCount,
      Value<String?> occasionAr,
      Value<String?> briefNoteAr,
      Value<String> translationStatus,
      Value<int> sourceId,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
    });

final class $$AdhkarEntriesTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $AdhkarEntriesTable, AdhkarEntry> {
  $$AdhkarEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $AdhkarCategoriesTable _categoryIdTable(_$IslamicDatabase db) =>
      db.adhkarCategories.createAlias(
        $_aliasNameGenerator(
          db.adhkarEntries.categoryId,
          db.adhkarCategories.id,
        ),
      );

  $$AdhkarCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$AdhkarCategoriesTableTableManager(
      $_db,
      $_db.adhkarCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $IslamicSourcesTable _sourceIdTable(_$IslamicDatabase db) =>
      db.islamicSources.createAlias(
        $_aliasNameGenerator(db.adhkarEntries.sourceId, db.islamicSources.id),
      );

  $$IslamicSourcesTableProcessedTableManager get sourceId {
    final $_column = $_itemColumn<int>('source_id')!;

    final manager = $$IslamicSourcesTableTableManager(
      $_db,
      $_db.islamicSources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AdhkarEntriesTableFilterComposer
    extends Composer<_$IslamicDatabase, $AdhkarEntriesTable> {
  $$AdhkarEntriesTableFilterComposer({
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

  ColumnFilters<String> get textAr => $composableBuilder(
    column: $table.textAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get textEn => $composableBuilder(
    column: $table.textEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceAr => $composableBuilder(
    column: $table.sourceAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceEn => $composableBuilder(
    column: $table.sourceEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get takhrijAr => $composableBuilder(
    column: $table.takhrijAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hadithGradeAr => $composableBuilder(
    column: $table.hadithGradeAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get occasionAr => $composableBuilder(
    column: $table.occasionAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get briefNoteAr => $composableBuilder(
    column: $table.briefNoteAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnFilters(column),
  );

  $$AdhkarCategoriesTableFilterComposer get categoryId {
    final $$AdhkarCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.adhkarCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.adhkarCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableFilterComposer get sourceId {
    final $$IslamicSourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableFilterComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdhkarEntriesTableOrderingComposer
    extends Composer<_$IslamicDatabase, $AdhkarEntriesTable> {
  $$AdhkarEntriesTableOrderingComposer({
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

  ColumnOrderings<String> get textAr => $composableBuilder(
    column: $table.textAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get textEn => $composableBuilder(
    column: $table.textEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceAr => $composableBuilder(
    column: $table.sourceAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceEn => $composableBuilder(
    column: $table.sourceEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get takhrijAr => $composableBuilder(
    column: $table.takhrijAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hadithGradeAr => $composableBuilder(
    column: $table.hadithGradeAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get occasionAr => $composableBuilder(
    column: $table.occasionAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get briefNoteAr => $composableBuilder(
    column: $table.briefNoteAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => ColumnOrderings(column),
  );

  $$AdhkarCategoriesTableOrderingComposer get categoryId {
    final $$AdhkarCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.adhkarCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.adhkarCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableOrderingComposer get sourceId {
    final $$IslamicSourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableOrderingComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdhkarEntriesTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $AdhkarEntriesTable> {
  $$AdhkarEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get textAr =>
      $composableBuilder(column: $table.textAr, builder: (column) => column);

  GeneratedColumn<String> get textEn =>
      $composableBuilder(column: $table.textEn, builder: (column) => column);

  GeneratedColumn<String> get sourceAr =>
      $composableBuilder(column: $table.sourceAr, builder: (column) => column);

  GeneratedColumn<String> get sourceEn =>
      $composableBuilder(column: $table.sourceEn, builder: (column) => column);

  GeneratedColumn<String> get takhrijAr =>
      $composableBuilder(column: $table.takhrijAr, builder: (column) => column);

  GeneratedColumn<String> get hadithGradeAr => $composableBuilder(
    column: $table.hadithGradeAr,
    builder: (column) => column,
  );

  GeneratedColumn<int> get repeatCount => $composableBuilder(
    column: $table.repeatCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get occasionAr => $composableBuilder(
    column: $table.occasionAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get briefNoteAr => $composableBuilder(
    column: $table.briefNoteAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => column,
  );

  $$AdhkarCategoriesTableAnnotationComposer get categoryId {
    final $$AdhkarCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.adhkarCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AdhkarCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.adhkarCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$IslamicSourcesTableAnnotationComposer get sourceId {
    final $$IslamicSourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.islamicSources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicSourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicSources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdhkarEntriesTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $AdhkarEntriesTable,
          AdhkarEntry,
          $$AdhkarEntriesTableFilterComposer,
          $$AdhkarEntriesTableOrderingComposer,
          $$AdhkarEntriesTableAnnotationComposer,
          $$AdhkarEntriesTableCreateCompanionBuilder,
          $$AdhkarEntriesTableUpdateCompanionBuilder,
          (AdhkarEntry, $$AdhkarEntriesTableReferences),
          AdhkarEntry,
          PrefetchHooks Function({bool categoryId, bool sourceId})
        > {
  $$AdhkarEntriesTableTableManager(
    _$IslamicDatabase db,
    $AdhkarEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AdhkarEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AdhkarEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AdhkarEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> textAr = const Value.absent(),
                Value<String?> textEn = const Value.absent(),
                Value<String> sourceAr = const Value.absent(),
                Value<String?> sourceEn = const Value.absent(),
                Value<String?> takhrijAr = const Value.absent(),
                Value<String?> hadithGradeAr = const Value.absent(),
                Value<int?> repeatCount = const Value.absent(),
                Value<String?> occasionAr = const Value.absent(),
                Value<String?> briefNoteAr = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                Value<int> sourceId = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => AdhkarEntriesCompanion(
                id: id,
                categoryId: categoryId,
                textAr: textAr,
                textEn: textEn,
                sourceAr: sourceAr,
                sourceEn: sourceEn,
                takhrijAr: takhrijAr,
                hadithGradeAr: hadithGradeAr,
                repeatCount: repeatCount,
                occasionAr: occasionAr,
                briefNoteAr: briefNoteAr,
                translationStatus: translationStatus,
                sourceId: sourceId,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int categoryId,
                required String textAr,
                Value<String?> textEn = const Value.absent(),
                required String sourceAr,
                Value<String?> sourceEn = const Value.absent(),
                Value<String?> takhrijAr = const Value.absent(),
                Value<String?> hadithGradeAr = const Value.absent(),
                Value<int?> repeatCount = const Value.absent(),
                Value<String?> occasionAr = const Value.absent(),
                Value<String?> briefNoteAr = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                required int sourceId,
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
              }) => AdhkarEntriesCompanion.insert(
                id: id,
                categoryId: categoryId,
                textAr: textAr,
                textEn: textEn,
                sourceAr: sourceAr,
                sourceEn: sourceEn,
                takhrijAr: takhrijAr,
                hadithGradeAr: hadithGradeAr,
                repeatCount: repeatCount,
                occasionAr: occasionAr,
                briefNoteAr: briefNoteAr,
                translationStatus: translationStatus,
                sourceId: sourceId,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AdhkarEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false, sourceId = false}) {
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
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$AdhkarEntriesTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$AdhkarEntriesTableReferences
                                    ._categoryIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (sourceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceId,
                                referencedTable: $$AdhkarEntriesTableReferences
                                    ._sourceIdTable(db),
                                referencedColumn: $$AdhkarEntriesTableReferences
                                    ._sourceIdTable(db)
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

typedef $$AdhkarEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $AdhkarEntriesTable,
      AdhkarEntry,
      $$AdhkarEntriesTableFilterComposer,
      $$AdhkarEntriesTableOrderingComposer,
      $$AdhkarEntriesTableAnnotationComposer,
      $$AdhkarEntriesTableCreateCompanionBuilder,
      $$AdhkarEntriesTableUpdateCompanionBuilder,
      (AdhkarEntry, $$AdhkarEntriesTableReferences),
      AdhkarEntry,
      PrefetchHooks Function({bool categoryId, bool sourceId})
    >;
typedef $$IslamicTopicsTableCreateCompanionBuilder =
    IslamicTopicsCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      required String icon,
      Value<int> sortOrder,
    });
typedef $$IslamicTopicsTableUpdateCompanionBuilder =
    IslamicTopicsCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String> icon,
      Value<int> sortOrder,
    });

final class $$IslamicTopicsTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $IslamicTopicsTable, IslamicTopic> {
  $$IslamicTopicsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ThematicLinksTable, List<ThematicLink>>
  _thematicLinksRefsTable(_$IslamicDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.thematicLinks,
        aliasName: $_aliasNameGenerator(
          db.islamicTopics.id,
          db.thematicLinks.topicId,
        ),
      );

  $$ThematicLinksTableProcessedTableManager get thematicLinksRefs {
    final manager = $$ThematicLinksTableTableManager(
      $_db,
      $_db.thematicLinks,
    ).filter((f) => f.topicId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_thematicLinksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$IslamicTopicsTableFilterComposer
    extends Composer<_$IslamicDatabase, $IslamicTopicsTable> {
  $$IslamicTopicsTableFilterComposer({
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

  ColumnFilters<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> thematicLinksRefs(
    Expression<bool> Function($$ThematicLinksTableFilterComposer f) f,
  ) {
    final $$ThematicLinksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.thematicLinks,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThematicLinksTableFilterComposer(
            $db: $db,
            $table: $db.thematicLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicTopicsTableOrderingComposer
    extends Composer<_$IslamicDatabase, $IslamicTopicsTable> {
  $$IslamicTopicsTableOrderingComposer({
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

  ColumnOrderings<String> get slug => $composableBuilder(
    column: $table.slug,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$IslamicTopicsTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $IslamicTopicsTable> {
  $$IslamicTopicsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> thematicLinksRefs<T extends Object>(
    Expression<T> Function($$ThematicLinksTableAnnotationComposer a) f,
  ) {
    final $$ThematicLinksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.thematicLinks,
      getReferencedColumn: (t) => t.topicId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ThematicLinksTableAnnotationComposer(
            $db: $db,
            $table: $db.thematicLinks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$IslamicTopicsTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $IslamicTopicsTable,
          IslamicTopic,
          $$IslamicTopicsTableFilterComposer,
          $$IslamicTopicsTableOrderingComposer,
          $$IslamicTopicsTableAnnotationComposer,
          $$IslamicTopicsTableCreateCompanionBuilder,
          $$IslamicTopicsTableUpdateCompanionBuilder,
          (IslamicTopic, $$IslamicTopicsTableReferences),
          IslamicTopic,
          PrefetchHooks Function({bool thematicLinksRefs})
        > {
  $$IslamicTopicsTableTableManager(
    _$IslamicDatabase db,
    $IslamicTopicsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IslamicTopicsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IslamicTopicsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IslamicTopicsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => IslamicTopicsCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                icon: icon,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                required String icon,
                Value<int> sortOrder = const Value.absent(),
              }) => IslamicTopicsCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                icon: icon,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$IslamicTopicsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({thematicLinksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (thematicLinksRefs) db.thematicLinks,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (thematicLinksRefs)
                    await $_getPrefetchedData<
                      IslamicTopic,
                      $IslamicTopicsTable,
                      ThematicLink
                    >(
                      currentTable: table,
                      referencedTable: $$IslamicTopicsTableReferences
                          ._thematicLinksRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$IslamicTopicsTableReferences(
                            db,
                            table,
                            p0,
                          ).thematicLinksRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.topicId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$IslamicTopicsTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $IslamicTopicsTable,
      IslamicTopic,
      $$IslamicTopicsTableFilterComposer,
      $$IslamicTopicsTableOrderingComposer,
      $$IslamicTopicsTableAnnotationComposer,
      $$IslamicTopicsTableCreateCompanionBuilder,
      $$IslamicTopicsTableUpdateCompanionBuilder,
      (IslamicTopic, $$IslamicTopicsTableReferences),
      IslamicTopic,
      PrefetchHooks Function({bool thematicLinksRefs})
    >;
typedef $$ThematicLinksTableCreateCompanionBuilder =
    ThematicLinksCompanion Function({
      Value<int> id,
      required int topicId,
      required int verseId,
      required String targetType,
      required int targetId,
      required String relationReasonAr,
      required String relationReasonEn,
      Value<String> reviewStatus,
    });
typedef $$ThematicLinksTableUpdateCompanionBuilder =
    ThematicLinksCompanion Function({
      Value<int> id,
      Value<int> topicId,
      Value<int> verseId,
      Value<String> targetType,
      Value<int> targetId,
      Value<String> relationReasonAr,
      Value<String> relationReasonEn,
      Value<String> reviewStatus,
    });

final class $$ThematicLinksTableReferences
    extends
        BaseReferences<_$IslamicDatabase, $ThematicLinksTable, ThematicLink> {
  $$ThematicLinksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $IslamicTopicsTable _topicIdTable(_$IslamicDatabase db) =>
      db.islamicTopics.createAlias(
        $_aliasNameGenerator(db.thematicLinks.topicId, db.islamicTopics.id),
      );

  $$IslamicTopicsTableProcessedTableManager get topicId {
    final $_column = $_itemColumn<int>('topic_id')!;

    final manager = $$IslamicTopicsTableTableManager(
      $_db,
      $_db.islamicTopics,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_topicIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $QuranVersesTable _verseIdTable(_$IslamicDatabase db) =>
      db.quranVerses.createAlias(
        $_aliasNameGenerator(db.thematicLinks.verseId, db.quranVerses.id),
      );

  $$QuranVersesTableProcessedTableManager get verseId {
    final $_column = $_itemColumn<int>('verse_id')!;

    final manager = $$QuranVersesTableTableManager(
      $_db,
      $_db.quranVerses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_verseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ThematicLinksTableFilterComposer
    extends Composer<_$IslamicDatabase, $ThematicLinksTable> {
  $$ThematicLinksTableFilterComposer({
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

  ColumnFilters<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationReasonAr => $composableBuilder(
    column: $table.relationReasonAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get relationReasonEn => $composableBuilder(
    column: $table.relationReasonEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$IslamicTopicsTableFilterComposer get topicId {
    final $$IslamicTopicsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.islamicTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicTopicsTableFilterComposer(
            $db: $db,
            $table: $db.islamicTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$QuranVersesTableFilterComposer get verseId {
    final $$QuranVersesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.verseId,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableFilterComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThematicLinksTableOrderingComposer
    extends Composer<_$IslamicDatabase, $ThematicLinksTable> {
  $$ThematicLinksTableOrderingComposer({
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

  ColumnOrderings<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationReasonAr => $composableBuilder(
    column: $table.relationReasonAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get relationReasonEn => $composableBuilder(
    column: $table.relationReasonEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$IslamicTopicsTableOrderingComposer get topicId {
    final $$IslamicTopicsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.islamicTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicTopicsTableOrderingComposer(
            $db: $db,
            $table: $db.islamicTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$QuranVersesTableOrderingComposer get verseId {
    final $$QuranVersesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.verseId,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableOrderingComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThematicLinksTableAnnotationComposer
    extends Composer<_$IslamicDatabase, $ThematicLinksTable> {
  $$ThematicLinksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get targetType => $composableBuilder(
    column: $table.targetType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get relationReasonAr => $composableBuilder(
    column: $table.relationReasonAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get relationReasonEn => $composableBuilder(
    column: $table.relationReasonEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  $$IslamicTopicsTableAnnotationComposer get topicId {
    final $$IslamicTopicsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.topicId,
      referencedTable: $db.islamicTopics,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$IslamicTopicsTableAnnotationComposer(
            $db: $db,
            $table: $db.islamicTopics,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$QuranVersesTableAnnotationComposer get verseId {
    final $$QuranVersesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.verseId,
      referencedTable: $db.quranVerses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuranVersesTableAnnotationComposer(
            $db: $db,
            $table: $db.quranVerses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ThematicLinksTableTableManager
    extends
        RootTableManager<
          _$IslamicDatabase,
          $ThematicLinksTable,
          ThematicLink,
          $$ThematicLinksTableFilterComposer,
          $$ThematicLinksTableOrderingComposer,
          $$ThematicLinksTableAnnotationComposer,
          $$ThematicLinksTableCreateCompanionBuilder,
          $$ThematicLinksTableUpdateCompanionBuilder,
          (ThematicLink, $$ThematicLinksTableReferences),
          ThematicLink,
          PrefetchHooks Function({bool topicId, bool verseId})
        > {
  $$ThematicLinksTableTableManager(
    _$IslamicDatabase db,
    $ThematicLinksTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ThematicLinksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ThematicLinksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ThematicLinksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> topicId = const Value.absent(),
                Value<int> verseId = const Value.absent(),
                Value<String> targetType = const Value.absent(),
                Value<int> targetId = const Value.absent(),
                Value<String> relationReasonAr = const Value.absent(),
                Value<String> relationReasonEn = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
              }) => ThematicLinksCompanion(
                id: id,
                topicId: topicId,
                verseId: verseId,
                targetType: targetType,
                targetId: targetId,
                relationReasonAr: relationReasonAr,
                relationReasonEn: relationReasonEn,
                reviewStatus: reviewStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int topicId,
                required int verseId,
                required String targetType,
                required int targetId,
                required String relationReasonAr,
                required String relationReasonEn,
                Value<String> reviewStatus = const Value.absent(),
              }) => ThematicLinksCompanion.insert(
                id: id,
                topicId: topicId,
                verseId: verseId,
                targetType: targetType,
                targetId: targetId,
                relationReasonAr: relationReasonAr,
                relationReasonEn: relationReasonEn,
                reviewStatus: reviewStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ThematicLinksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({topicId = false, verseId = false}) {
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
                    if (topicId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.topicId,
                                referencedTable: $$ThematicLinksTableReferences
                                    ._topicIdTable(db),
                                referencedColumn: $$ThematicLinksTableReferences
                                    ._topicIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (verseId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.verseId,
                                referencedTable: $$ThematicLinksTableReferences
                                    ._verseIdTable(db),
                                referencedColumn: $$ThematicLinksTableReferences
                                    ._verseIdTable(db)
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

typedef $$ThematicLinksTableProcessedTableManager =
    ProcessedTableManager<
      _$IslamicDatabase,
      $ThematicLinksTable,
      ThematicLink,
      $$ThematicLinksTableFilterComposer,
      $$ThematicLinksTableOrderingComposer,
      $$ThematicLinksTableAnnotationComposer,
      $$ThematicLinksTableCreateCompanionBuilder,
      $$ThematicLinksTableUpdateCompanionBuilder,
      (ThematicLink, $$ThematicLinksTableReferences),
      ThematicLink,
      PrefetchHooks Function({bool topicId, bool verseId})
    >;

class $IslamicDatabaseManager {
  final _$IslamicDatabase _db;
  $IslamicDatabaseManager(this._db);
  $$IslamicLicensesTableTableManager get islamicLicenses =>
      $$IslamicLicensesTableTableManager(_db, _db.islamicLicenses);
  $$IslamicSourcesTableTableManager get islamicSources =>
      $$IslamicSourcesTableTableManager(_db, _db.islamicSources);
  $$QuranSurahsTableTableManager get quranSurahs =>
      $$QuranSurahsTableTableManager(_db, _db.quranSurahs);
  $$QuranVersesTableTableManager get quranVerses =>
      $$QuranVersesTableTableManager(_db, _db.quranVerses);
  $$QuranTranslationSourcesTableTableManager get quranTranslationSources =>
      $$QuranTranslationSourcesTableTableManager(
        _db,
        _db.quranTranslationSources,
      );
  $$QuranTranslationsTableTableManager get quranTranslations =>
      $$QuranTranslationsTableTableManager(_db, _db.quranTranslations);
  $$TafsirSourcesTableTableManager get tafsirSources =>
      $$TafsirSourcesTableTableManager(_db, _db.tafsirSources);
  $$QuranTafsirTableTableManager get quranTafsir =>
      $$QuranTafsirTableTableManager(_db, _db.quranTafsir);
  $$HadithBooksTableTableManager get hadithBooks =>
      $$HadithBooksTableTableManager(_db, _db.hadithBooks);
  $$HadithEntriesTableTableManager get hadithEntries =>
      $$HadithEntriesTableTableManager(_db, _db.hadithEntries);
  $$HadithGradingsTableTableManager get hadithGradings =>
      $$HadithGradingsTableTableManager(_db, _db.hadithGradings);
  $$HadithExplanationsTableTableManager get hadithExplanations =>
      $$HadithExplanationsTableTableManager(_db, _db.hadithExplanations);
  $$IslamicWisdomCategoriesTableTableManager get islamicWisdomCategories =>
      $$IslamicWisdomCategoriesTableTableManager(
        _db,
        _db.islamicWisdomCategories,
      );
  $$IslamicSayingsTableTableManager get islamicSayings =>
      $$IslamicSayingsTableTableManager(_db, _db.islamicSayings);
  $$AdhkarCategoriesTableTableManager get adhkarCategories =>
      $$AdhkarCategoriesTableTableManager(_db, _db.adhkarCategories);
  $$AdhkarEntriesTableTableManager get adhkarEntries =>
      $$AdhkarEntriesTableTableManager(_db, _db.adhkarEntries);
  $$IslamicTopicsTableTableManager get islamicTopics =>
      $$IslamicTopicsTableTableManager(_db, _db.islamicTopics);
  $$ThematicLinksTableTableManager get thematicLinks =>
      $$ThematicLinksTableTableManager(_db, _db.thematicLinks);
}
