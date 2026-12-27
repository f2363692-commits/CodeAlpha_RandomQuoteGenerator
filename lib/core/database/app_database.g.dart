// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LicensesTable extends Licenses with TableInfo<$LicensesTable, License> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LicensesTable(this.attachedDatabase, [this._alias]);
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    code,
    name,
    url,
    allowsRedistribution,
    requiresAttribution,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'licenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<License> instance, {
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  License map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return License(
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
    );
  }

  @override
  $LicensesTable createAlias(String alias) {
    return $LicensesTable(attachedDatabase, alias);
  }
}

class License extends DataClass implements Insertable<License> {
  final int id;
  final String code;
  final String name;
  final String? url;
  final bool allowsRedistribution;
  final bool requiresAttribution;
  const License({
    required this.id,
    required this.code,
    required this.name,
    this.url,
    required this.allowsRedistribution,
    required this.requiresAttribution,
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
    return map;
  }

  LicensesCompanion toCompanion(bool nullToAbsent) {
    return LicensesCompanion(
      id: Value(id),
      code: Value(code),
      name: Value(name),
      url: url == null && nullToAbsent ? const Value.absent() : Value(url),
      allowsRedistribution: Value(allowsRedistribution),
      requiresAttribution: Value(requiresAttribution),
    );
  }

  factory License.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return License(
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
    };
  }

  License copyWith({
    int? id,
    String? code,
    String? name,
    Value<String?> url = const Value.absent(),
    bool? allowsRedistribution,
    bool? requiresAttribution,
  }) => License(
    id: id ?? this.id,
    code: code ?? this.code,
    name: name ?? this.name,
    url: url.present ? url.value : this.url,
    allowsRedistribution: allowsRedistribution ?? this.allowsRedistribution,
    requiresAttribution: requiresAttribution ?? this.requiresAttribution,
  );
  License copyWithCompanion(LicensesCompanion data) {
    return License(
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
    );
  }

  @override
  String toString() {
    return (StringBuffer('License(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('allowsRedistribution: $allowsRedistribution, ')
          ..write('requiresAttribution: $requiresAttribution')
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
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is License &&
          other.id == this.id &&
          other.code == this.code &&
          other.name == this.name &&
          other.url == this.url &&
          other.allowsRedistribution == this.allowsRedistribution &&
          other.requiresAttribution == this.requiresAttribution);
}

class LicensesCompanion extends UpdateCompanion<License> {
  final Value<int> id;
  final Value<String> code;
  final Value<String> name;
  final Value<String?> url;
  final Value<bool> allowsRedistribution;
  final Value<bool> requiresAttribution;
  const LicensesCompanion({
    this.id = const Value.absent(),
    this.code = const Value.absent(),
    this.name = const Value.absent(),
    this.url = const Value.absent(),
    this.allowsRedistribution = const Value.absent(),
    this.requiresAttribution = const Value.absent(),
  });
  LicensesCompanion.insert({
    this.id = const Value.absent(),
    required String code,
    required String name,
    this.url = const Value.absent(),
    this.allowsRedistribution = const Value.absent(),
    this.requiresAttribution = const Value.absent(),
  }) : code = Value(code),
       name = Value(name);
  static Insertable<License> custom({
    Expression<int>? id,
    Expression<String>? code,
    Expression<String>? name,
    Expression<String>? url,
    Expression<bool>? allowsRedistribution,
    Expression<bool>? requiresAttribution,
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
    });
  }

  LicensesCompanion copyWith({
    Value<int>? id,
    Value<String>? code,
    Value<String>? name,
    Value<String?>? url,
    Value<bool>? allowsRedistribution,
    Value<bool>? requiresAttribution,
  }) {
    return LicensesCompanion(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      url: url ?? this.url,
      allowsRedistribution: allowsRedistribution ?? this.allowsRedistribution,
      requiresAttribution: requiresAttribution ?? this.requiresAttribution,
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LicensesCompanion(')
          ..write('id: $id, ')
          ..write('code: $code, ')
          ..write('name: $name, ')
          ..write('url: $url, ')
          ..write('allowsRedistribution: $allowsRedistribution, ')
          ..write('requiresAttribution: $requiresAttribution')
          ..write(')'))
        .toString();
  }
}

class $SourcesTable extends Sources with TableInfo<$SourcesTable, Source> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourcesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sourceNameMeta = const VerificationMeta(
    'sourceName',
  );
  @override
  late final GeneratedColumn<String> sourceName = GeneratedColumn<String>(
    'source_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceNameArMeta = const VerificationMeta(
    'sourceNameAr',
  );
  @override
  late final GeneratedColumn<String> sourceNameAr = GeneratedColumn<String>(
    'source_name_ar',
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
      'REFERENCES licenses (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceName,
    sourceNameAr,
    sourceUrl,
    bibliographicReference,
    licenseId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sources';
  @override
  VerificationContext validateIntegrity(
    Insertable<Source> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_name')) {
      context.handle(
        _sourceNameMeta,
        sourceName.isAcceptableOrUnknown(data['source_name']!, _sourceNameMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceNameMeta);
    }
    if (data.containsKey('source_name_ar')) {
      context.handle(
        _sourceNameArMeta,
        sourceNameAr.isAcceptableOrUnknown(
          data['source_name_ar']!,
          _sourceNameArMeta,
        ),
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Source map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Source(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sourceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name'],
      )!,
      sourceNameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_name_ar'],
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
    );
  }

  @override
  $SourcesTable createAlias(String alias) {
    return $SourcesTable(attachedDatabase, alias);
  }
}

class Source extends DataClass implements Insertable<Source> {
  final int id;
  final String sourceName;
  final String? sourceNameAr;
  final String? sourceUrl;
  final String? bibliographicReference;
  final int licenseId;
  const Source({
    required this.id,
    required this.sourceName,
    this.sourceNameAr,
    this.sourceUrl,
    this.bibliographicReference,
    required this.licenseId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['source_name'] = Variable<String>(sourceName);
    if (!nullToAbsent || sourceNameAr != null) {
      map['source_name_ar'] = Variable<String>(sourceNameAr);
    }
    if (!nullToAbsent || sourceUrl != null) {
      map['source_url'] = Variable<String>(sourceUrl);
    }
    if (!nullToAbsent || bibliographicReference != null) {
      map['bibliographic_reference'] = Variable<String>(bibliographicReference);
    }
    map['license_id'] = Variable<int>(licenseId);
    return map;
  }

  SourcesCompanion toCompanion(bool nullToAbsent) {
    return SourcesCompanion(
      id: Value(id),
      sourceName: Value(sourceName),
      sourceNameAr: sourceNameAr == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceNameAr),
      sourceUrl: sourceUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceUrl),
      bibliographicReference: bibliographicReference == null && nullToAbsent
          ? const Value.absent()
          : Value(bibliographicReference),
      licenseId: Value(licenseId),
    );
  }

  factory Source.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Source(
      id: serializer.fromJson<int>(json['id']),
      sourceName: serializer.fromJson<String>(json['sourceName']),
      sourceNameAr: serializer.fromJson<String?>(json['sourceNameAr']),
      sourceUrl: serializer.fromJson<String?>(json['sourceUrl']),
      bibliographicReference: serializer.fromJson<String?>(
        json['bibliographicReference'],
      ),
      licenseId: serializer.fromJson<int>(json['licenseId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceName': serializer.toJson<String>(sourceName),
      'sourceNameAr': serializer.toJson<String?>(sourceNameAr),
      'sourceUrl': serializer.toJson<String?>(sourceUrl),
      'bibliographicReference': serializer.toJson<String?>(
        bibliographicReference,
      ),
      'licenseId': serializer.toJson<int>(licenseId),
    };
  }

  Source copyWith({
    int? id,
    String? sourceName,
    Value<String?> sourceNameAr = const Value.absent(),
    Value<String?> sourceUrl = const Value.absent(),
    Value<String?> bibliographicReference = const Value.absent(),
    int? licenseId,
  }) => Source(
    id: id ?? this.id,
    sourceName: sourceName ?? this.sourceName,
    sourceNameAr: sourceNameAr.present ? sourceNameAr.value : this.sourceNameAr,
    sourceUrl: sourceUrl.present ? sourceUrl.value : this.sourceUrl,
    bibliographicReference: bibliographicReference.present
        ? bibliographicReference.value
        : this.bibliographicReference,
    licenseId: licenseId ?? this.licenseId,
  );
  Source copyWithCompanion(SourcesCompanion data) {
    return Source(
      id: data.id.present ? data.id.value : this.id,
      sourceName: data.sourceName.present
          ? data.sourceName.value
          : this.sourceName,
      sourceNameAr: data.sourceNameAr.present
          ? data.sourceNameAr.value
          : this.sourceNameAr,
      sourceUrl: data.sourceUrl.present ? data.sourceUrl.value : this.sourceUrl,
      bibliographicReference: data.bibliographicReference.present
          ? data.bibliographicReference.value
          : this.bibliographicReference,
      licenseId: data.licenseId.present ? data.licenseId.value : this.licenseId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Source(')
          ..write('id: $id, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceNameAr: $sourceNameAr, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('bibliographicReference: $bibliographicReference, ')
          ..write('licenseId: $licenseId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sourceName,
    sourceNameAr,
    sourceUrl,
    bibliographicReference,
    licenseId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Source &&
          other.id == this.id &&
          other.sourceName == this.sourceName &&
          other.sourceNameAr == this.sourceNameAr &&
          other.sourceUrl == this.sourceUrl &&
          other.bibliographicReference == this.bibliographicReference &&
          other.licenseId == this.licenseId);
}

class SourcesCompanion extends UpdateCompanion<Source> {
  final Value<int> id;
  final Value<String> sourceName;
  final Value<String?> sourceNameAr;
  final Value<String?> sourceUrl;
  final Value<String?> bibliographicReference;
  final Value<int> licenseId;
  const SourcesCompanion({
    this.id = const Value.absent(),
    this.sourceName = const Value.absent(),
    this.sourceNameAr = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.bibliographicReference = const Value.absent(),
    this.licenseId = const Value.absent(),
  });
  SourcesCompanion.insert({
    this.id = const Value.absent(),
    required String sourceName,
    this.sourceNameAr = const Value.absent(),
    this.sourceUrl = const Value.absent(),
    this.bibliographicReference = const Value.absent(),
    required int licenseId,
  }) : sourceName = Value(sourceName),
       licenseId = Value(licenseId);
  static Insertable<Source> custom({
    Expression<int>? id,
    Expression<String>? sourceName,
    Expression<String>? sourceNameAr,
    Expression<String>? sourceUrl,
    Expression<String>? bibliographicReference,
    Expression<int>? licenseId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceName != null) 'source_name': sourceName,
      if (sourceNameAr != null) 'source_name_ar': sourceNameAr,
      if (sourceUrl != null) 'source_url': sourceUrl,
      if (bibliographicReference != null)
        'bibliographic_reference': bibliographicReference,
      if (licenseId != null) 'license_id': licenseId,
    });
  }

  SourcesCompanion copyWith({
    Value<int>? id,
    Value<String>? sourceName,
    Value<String?>? sourceNameAr,
    Value<String?>? sourceUrl,
    Value<String?>? bibliographicReference,
    Value<int>? licenseId,
  }) {
    return SourcesCompanion(
      id: id ?? this.id,
      sourceName: sourceName ?? this.sourceName,
      sourceNameAr: sourceNameAr ?? this.sourceNameAr,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      bibliographicReference:
          bibliographicReference ?? this.bibliographicReference,
      licenseId: licenseId ?? this.licenseId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceName.present) {
      map['source_name'] = Variable<String>(sourceName.value);
    }
    if (sourceNameAr.present) {
      map['source_name_ar'] = Variable<String>(sourceNameAr.value);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourcesCompanion(')
          ..write('id: $id, ')
          ..write('sourceName: $sourceName, ')
          ..write('sourceNameAr: $sourceNameAr, ')
          ..write('sourceUrl: $sourceUrl, ')
          ..write('bibliographicReference: $bibliographicReference, ')
          ..write('licenseId: $licenseId')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameHiMeta = const VerificationMeta('nameHi');
  @override
  late final GeneratedColumn<String> nameHi = GeneratedColumn<String>(
    'name_hi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionArMeta = const VerificationMeta(
    'descriptionAr',
  );
  @override
  late final GeneratedColumn<String> descriptionAr = GeneratedColumn<String>(
    'description_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionEnMeta = const VerificationMeta(
    'descriptionEn',
  );
  @override
  late final GeneratedColumn<String> descriptionEn = GeneratedColumn<String>(
    'description_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionHiMeta = const VerificationMeta(
    'descriptionHi',
  );
  @override
  late final GeneratedColumn<String> descriptionHi = GeneratedColumn<String>(
    'description_hi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
    nameHi,
    descriptionAr,
    descriptionEn,
    descriptionHi,
    icon,
    parentId,
    isActive,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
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
    if (data.containsKey('name_hi')) {
      context.handle(
        _nameHiMeta,
        nameHi.isAcceptableOrUnknown(data['name_hi']!, _nameHiMeta),
      );
    }
    if (data.containsKey('description_ar')) {
      context.handle(
        _descriptionArMeta,
        descriptionAr.isAcceptableOrUnknown(
          data['description_ar']!,
          _descriptionArMeta,
        ),
      );
    }
    if (data.containsKey('description_en')) {
      context.handle(
        _descriptionEnMeta,
        descriptionEn.isAcceptableOrUnknown(
          data['description_en']!,
          _descriptionEnMeta,
        ),
      );
    }
    if (data.containsKey('description_hi')) {
      context.handle(
        _descriptionHiMeta,
        descriptionHi.isAcceptableOrUnknown(
          data['description_hi']!,
          _descriptionHiMeta,
        ),
      );
    }
    if (data.containsKey('icon')) {
      context.handle(
        _iconMeta,
        icon.isAcceptableOrUnknown(data['icon']!, _iconMeta),
      );
    } else if (isInserting) {
      context.missing(_iconMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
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
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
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
      nameHi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_hi'],
      ),
      descriptionAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_ar'],
      ),
      descriptionEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_en'],
      ),
      descriptionHi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description_hi'],
      ),
      icon: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon'],
      )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String slug;
  final String nameAr;
  final String nameEn;
  final String? nameHi;
  final String? descriptionAr;
  final String? descriptionEn;
  final String? descriptionHi;
  final String icon;
  final int? parentId;
  final bool isActive;
  final int sortOrder;
  const Category({
    required this.id,
    required this.slug,
    required this.nameAr,
    required this.nameEn,
    this.nameHi,
    this.descriptionAr,
    this.descriptionEn,
    this.descriptionHi,
    required this.icon,
    this.parentId,
    required this.isActive,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['slug'] = Variable<String>(slug);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    if (!nullToAbsent || nameHi != null) {
      map['name_hi'] = Variable<String>(nameHi);
    }
    if (!nullToAbsent || descriptionAr != null) {
      map['description_ar'] = Variable<String>(descriptionAr);
    }
    if (!nullToAbsent || descriptionEn != null) {
      map['description_en'] = Variable<String>(descriptionEn);
    }
    if (!nullToAbsent || descriptionHi != null) {
      map['description_hi'] = Variable<String>(descriptionHi);
    }
    map['icon'] = Variable<String>(icon);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    map['is_active'] = Variable<bool>(isActive);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      slug: Value(slug),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      nameHi: nameHi == null && nullToAbsent
          ? const Value.absent()
          : Value(nameHi),
      descriptionAr: descriptionAr == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionAr),
      descriptionEn: descriptionEn == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionEn),
      descriptionHi: descriptionHi == null && nullToAbsent
          ? const Value.absent()
          : Value(descriptionHi),
      icon: Value(icon),
      parentId: parentId == null && nullToAbsent
          ? const Value.absent()
          : Value(parentId),
      isActive: Value(isActive),
      sortOrder: Value(sortOrder),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      slug: serializer.fromJson<String>(json['slug']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameHi: serializer.fromJson<String?>(json['nameHi']),
      descriptionAr: serializer.fromJson<String?>(json['descriptionAr']),
      descriptionEn: serializer.fromJson<String?>(json['descriptionEn']),
      descriptionHi: serializer.fromJson<String?>(json['descriptionHi']),
      icon: serializer.fromJson<String>(json['icon']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      isActive: serializer.fromJson<bool>(json['isActive']),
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
      'nameHi': serializer.toJson<String?>(nameHi),
      'descriptionAr': serializer.toJson<String?>(descriptionAr),
      'descriptionEn': serializer.toJson<String?>(descriptionEn),
      'descriptionHi': serializer.toJson<String?>(descriptionHi),
      'icon': serializer.toJson<String>(icon),
      'parentId': serializer.toJson<int?>(parentId),
      'isActive': serializer.toJson<bool>(isActive),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Category copyWith({
    int? id,
    String? slug,
    String? nameAr,
    String? nameEn,
    Value<String?> nameHi = const Value.absent(),
    Value<String?> descriptionAr = const Value.absent(),
    Value<String?> descriptionEn = const Value.absent(),
    Value<String?> descriptionHi = const Value.absent(),
    String? icon,
    Value<int?> parentId = const Value.absent(),
    bool? isActive,
    int? sortOrder,
  }) => Category(
    id: id ?? this.id,
    slug: slug ?? this.slug,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    nameHi: nameHi.present ? nameHi.value : this.nameHi,
    descriptionAr: descriptionAr.present
        ? descriptionAr.value
        : this.descriptionAr,
    descriptionEn: descriptionEn.present
        ? descriptionEn.value
        : this.descriptionEn,
    descriptionHi: descriptionHi.present
        ? descriptionHi.value
        : this.descriptionHi,
    icon: icon ?? this.icon,
    parentId: parentId.present ? parentId.value : this.parentId,
    isActive: isActive ?? this.isActive,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      slug: data.slug.present ? data.slug.value : this.slug,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameHi: data.nameHi.present ? data.nameHi.value : this.nameHi,
      descriptionAr: data.descriptionAr.present
          ? data.descriptionAr.value
          : this.descriptionAr,
      descriptionEn: data.descriptionEn.present
          ? data.descriptionEn.value
          : this.descriptionEn,
      descriptionHi: data.descriptionHi.present
          ? data.descriptionHi.value
          : this.descriptionHi,
      icon: data.icon.present ? data.icon.value : this.icon,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameHi: $nameHi, ')
          ..write('descriptionAr: $descriptionAr, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('descriptionHi: $descriptionHi, ')
          ..write('icon: $icon, ')
          ..write('parentId: $parentId, ')
          ..write('isActive: $isActive, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    slug,
    nameAr,
    nameEn,
    nameHi,
    descriptionAr,
    descriptionEn,
    descriptionHi,
    icon,
    parentId,
    isActive,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.slug == this.slug &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.nameHi == this.nameHi &&
          other.descriptionAr == this.descriptionAr &&
          other.descriptionEn == this.descriptionEn &&
          other.descriptionHi == this.descriptionHi &&
          other.icon == this.icon &&
          other.parentId == this.parentId &&
          other.isActive == this.isActive &&
          other.sortOrder == this.sortOrder);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> slug;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String?> nameHi;
  final Value<String?> descriptionAr;
  final Value<String?> descriptionEn;
  final Value<String?> descriptionHi;
  final Value<String> icon;
  final Value<int?> parentId;
  final Value<bool> isActive;
  final Value<int> sortOrder;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.slug = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameHi = const Value.absent(),
    this.descriptionAr = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.descriptionHi = const Value.absent(),
    this.icon = const Value.absent(),
    this.parentId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String slug,
    required String nameAr,
    required String nameEn,
    this.nameHi = const Value.absent(),
    this.descriptionAr = const Value.absent(),
    this.descriptionEn = const Value.absent(),
    this.descriptionHi = const Value.absent(),
    required String icon,
    this.parentId = const Value.absent(),
    this.isActive = const Value.absent(),
    this.sortOrder = const Value.absent(),
  }) : slug = Value(slug),
       nameAr = Value(nameAr),
       nameEn = Value(nameEn),
       icon = Value(icon);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? slug,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? nameHi,
    Expression<String>? descriptionAr,
    Expression<String>? descriptionEn,
    Expression<String>? descriptionHi,
    Expression<String>? icon,
    Expression<int>? parentId,
    Expression<bool>? isActive,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slug != null) 'slug': slug,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (nameHi != null) 'name_hi': nameHi,
      if (descriptionAr != null) 'description_ar': descriptionAr,
      if (descriptionEn != null) 'description_en': descriptionEn,
      if (descriptionHi != null) 'description_hi': descriptionHi,
      if (icon != null) 'icon': icon,
      if (parentId != null) 'parent_id': parentId,
      if (isActive != null) 'is_active': isActive,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? slug,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String?>? nameHi,
    Value<String?>? descriptionAr,
    Value<String?>? descriptionEn,
    Value<String?>? descriptionHi,
    Value<String>? icon,
    Value<int?>? parentId,
    Value<bool>? isActive,
    Value<int>? sortOrder,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      nameHi: nameHi ?? this.nameHi,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionHi: descriptionHi ?? this.descriptionHi,
      icon: icon ?? this.icon,
      parentId: parentId ?? this.parentId,
      isActive: isActive ?? this.isActive,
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
    if (nameHi.present) {
      map['name_hi'] = Variable<String>(nameHi.value);
    }
    if (descriptionAr.present) {
      map['description_ar'] = Variable<String>(descriptionAr.value);
    }
    if (descriptionEn.present) {
      map['description_en'] = Variable<String>(descriptionEn.value);
    }
    if (descriptionHi.present) {
      map['description_hi'] = Variable<String>(descriptionHi.value);
    }
    if (icon.present) {
      map['icon'] = Variable<String>(icon.value);
    }
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('slug: $slug, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameHi: $nameHi, ')
          ..write('descriptionAr: $descriptionAr, ')
          ..write('descriptionEn: $descriptionEn, ')
          ..write('descriptionHi: $descriptionHi, ')
          ..write('icon: $icon, ')
          ..write('parentId: $parentId, ')
          ..write('isActive: $isActive, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $AuthorsTable extends Authors with TableInfo<$AuthorsTable, Author> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuthorsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameHiMeta = const VerificationMeta('nameHi');
  @override
  late final GeneratedColumn<String> nameHi = GeneratedColumn<String>(
    'name_hi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nationalityMeta = const VerificationMeta(
    'nationality',
  );
  @override
  late final GeneratedColumn<String> nationality = GeneratedColumn<String>(
    'nationality',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biographyArMeta = const VerificationMeta(
    'biographyAr',
  );
  @override
  late final GeneratedColumn<String> biographyAr = GeneratedColumn<String>(
    'biography_ar',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _biographyEnMeta = const VerificationMeta(
    'biographyEn',
  );
  @override
  late final GeneratedColumn<String> biographyEn = GeneratedColumn<String>(
    'biography_en',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceReferenceMeta = const VerificationMeta(
    'sourceReference',
  );
  @override
  late final GeneratedColumn<String> sourceReference = GeneratedColumn<String>(
    'source_reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameAr,
    nameEn,
    nameHi,
    nationality,
    biographyAr,
    biographyEn,
    sourceReference,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'authors';
  @override
  VerificationContext validateIntegrity(
    Insertable<Author> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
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
    if (data.containsKey('name_hi')) {
      context.handle(
        _nameHiMeta,
        nameHi.isAcceptableOrUnknown(data['name_hi']!, _nameHiMeta),
      );
    }
    if (data.containsKey('nationality')) {
      context.handle(
        _nationalityMeta,
        nationality.isAcceptableOrUnknown(
          data['nationality']!,
          _nationalityMeta,
        ),
      );
    }
    if (data.containsKey('biography_ar')) {
      context.handle(
        _biographyArMeta,
        biographyAr.isAcceptableOrUnknown(
          data['biography_ar']!,
          _biographyArMeta,
        ),
      );
    }
    if (data.containsKey('biography_en')) {
      context.handle(
        _biographyEnMeta,
        biographyEn.isAcceptableOrUnknown(
          data['biography_en']!,
          _biographyEnMeta,
        ),
      );
    }
    if (data.containsKey('source_reference')) {
      context.handle(
        _sourceReferenceMeta,
        sourceReference.isAcceptableOrUnknown(
          data['source_reference']!,
          _sourceReferenceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Author map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Author(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ar'],
      )!,
      nameEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_en'],
      )!,
      nameHi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_hi'],
      ),
      nationality: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nationality'],
      ),
      biographyAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biography_ar'],
      ),
      biographyEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}biography_en'],
      ),
      sourceReference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_reference'],
      ),
    );
  }

  @override
  $AuthorsTable createAlias(String alias) {
    return $AuthorsTable(attachedDatabase, alias);
  }
}

class Author extends DataClass implements Insertable<Author> {
  final int id;
  final String nameAr;
  final String nameEn;
  final String? nameHi;
  final String? nationality;
  final String? biographyAr;
  final String? biographyEn;
  final String? sourceReference;
  const Author({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    this.nameHi,
    this.nationality,
    this.biographyAr,
    this.biographyEn,
    this.sourceReference,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_ar'] = Variable<String>(nameAr);
    map['name_en'] = Variable<String>(nameEn);
    if (!nullToAbsent || nameHi != null) {
      map['name_hi'] = Variable<String>(nameHi);
    }
    if (!nullToAbsent || nationality != null) {
      map['nationality'] = Variable<String>(nationality);
    }
    if (!nullToAbsent || biographyAr != null) {
      map['biography_ar'] = Variable<String>(biographyAr);
    }
    if (!nullToAbsent || biographyEn != null) {
      map['biography_en'] = Variable<String>(biographyEn);
    }
    if (!nullToAbsent || sourceReference != null) {
      map['source_reference'] = Variable<String>(sourceReference);
    }
    return map;
  }

  AuthorsCompanion toCompanion(bool nullToAbsent) {
    return AuthorsCompanion(
      id: Value(id),
      nameAr: Value(nameAr),
      nameEn: Value(nameEn),
      nameHi: nameHi == null && nullToAbsent
          ? const Value.absent()
          : Value(nameHi),
      nationality: nationality == null && nullToAbsent
          ? const Value.absent()
          : Value(nationality),
      biographyAr: biographyAr == null && nullToAbsent
          ? const Value.absent()
          : Value(biographyAr),
      biographyEn: biographyEn == null && nullToAbsent
          ? const Value.absent()
          : Value(biographyEn),
      sourceReference: sourceReference == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceReference),
    );
  }

  factory Author.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Author(
      id: serializer.fromJson<int>(json['id']),
      nameAr: serializer.fromJson<String>(json['nameAr']),
      nameEn: serializer.fromJson<String>(json['nameEn']),
      nameHi: serializer.fromJson<String?>(json['nameHi']),
      nationality: serializer.fromJson<String?>(json['nationality']),
      biographyAr: serializer.fromJson<String?>(json['biographyAr']),
      biographyEn: serializer.fromJson<String?>(json['biographyEn']),
      sourceReference: serializer.fromJson<String?>(json['sourceReference']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameAr': serializer.toJson<String>(nameAr),
      'nameEn': serializer.toJson<String>(nameEn),
      'nameHi': serializer.toJson<String?>(nameHi),
      'nationality': serializer.toJson<String?>(nationality),
      'biographyAr': serializer.toJson<String?>(biographyAr),
      'biographyEn': serializer.toJson<String?>(biographyEn),
      'sourceReference': serializer.toJson<String?>(sourceReference),
    };
  }

  Author copyWith({
    int? id,
    String? nameAr,
    String? nameEn,
    Value<String?> nameHi = const Value.absent(),
    Value<String?> nationality = const Value.absent(),
    Value<String?> biographyAr = const Value.absent(),
    Value<String?> biographyEn = const Value.absent(),
    Value<String?> sourceReference = const Value.absent(),
  }) => Author(
    id: id ?? this.id,
    nameAr: nameAr ?? this.nameAr,
    nameEn: nameEn ?? this.nameEn,
    nameHi: nameHi.present ? nameHi.value : this.nameHi,
    nationality: nationality.present ? nationality.value : this.nationality,
    biographyAr: biographyAr.present ? biographyAr.value : this.biographyAr,
    biographyEn: biographyEn.present ? biographyEn.value : this.biographyEn,
    sourceReference: sourceReference.present
        ? sourceReference.value
        : this.sourceReference,
  );
  Author copyWithCompanion(AuthorsCompanion data) {
    return Author(
      id: data.id.present ? data.id.value : this.id,
      nameAr: data.nameAr.present ? data.nameAr.value : this.nameAr,
      nameEn: data.nameEn.present ? data.nameEn.value : this.nameEn,
      nameHi: data.nameHi.present ? data.nameHi.value : this.nameHi,
      nationality: data.nationality.present
          ? data.nationality.value
          : this.nationality,
      biographyAr: data.biographyAr.present
          ? data.biographyAr.value
          : this.biographyAr,
      biographyEn: data.biographyEn.present
          ? data.biographyEn.value
          : this.biographyEn,
      sourceReference: data.sourceReference.present
          ? data.sourceReference.value
          : this.sourceReference,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Author(')
          ..write('id: $id, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameHi: $nameHi, ')
          ..write('nationality: $nationality, ')
          ..write('biographyAr: $biographyAr, ')
          ..write('biographyEn: $biographyEn, ')
          ..write('sourceReference: $sourceReference')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameAr,
    nameEn,
    nameHi,
    nationality,
    biographyAr,
    biographyEn,
    sourceReference,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Author &&
          other.id == this.id &&
          other.nameAr == this.nameAr &&
          other.nameEn == this.nameEn &&
          other.nameHi == this.nameHi &&
          other.nationality == this.nationality &&
          other.biographyAr == this.biographyAr &&
          other.biographyEn == this.biographyEn &&
          other.sourceReference == this.sourceReference);
}

class AuthorsCompanion extends UpdateCompanion<Author> {
  final Value<int> id;
  final Value<String> nameAr;
  final Value<String> nameEn;
  final Value<String?> nameHi;
  final Value<String?> nationality;
  final Value<String?> biographyAr;
  final Value<String?> biographyEn;
  final Value<String?> sourceReference;
  const AuthorsCompanion({
    this.id = const Value.absent(),
    this.nameAr = const Value.absent(),
    this.nameEn = const Value.absent(),
    this.nameHi = const Value.absent(),
    this.nationality = const Value.absent(),
    this.biographyAr = const Value.absent(),
    this.biographyEn = const Value.absent(),
    this.sourceReference = const Value.absent(),
  });
  AuthorsCompanion.insert({
    this.id = const Value.absent(),
    required String nameAr,
    required String nameEn,
    this.nameHi = const Value.absent(),
    this.nationality = const Value.absent(),
    this.biographyAr = const Value.absent(),
    this.biographyEn = const Value.absent(),
    this.sourceReference = const Value.absent(),
  }) : nameAr = Value(nameAr),
       nameEn = Value(nameEn);
  static Insertable<Author> custom({
    Expression<int>? id,
    Expression<String>? nameAr,
    Expression<String>? nameEn,
    Expression<String>? nameHi,
    Expression<String>? nationality,
    Expression<String>? biographyAr,
    Expression<String>? biographyEn,
    Expression<String>? sourceReference,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameAr != null) 'name_ar': nameAr,
      if (nameEn != null) 'name_en': nameEn,
      if (nameHi != null) 'name_hi': nameHi,
      if (nationality != null) 'nationality': nationality,
      if (biographyAr != null) 'biography_ar': biographyAr,
      if (biographyEn != null) 'biography_en': biographyEn,
      if (sourceReference != null) 'source_reference': sourceReference,
    });
  }

  AuthorsCompanion copyWith({
    Value<int>? id,
    Value<String>? nameAr,
    Value<String>? nameEn,
    Value<String?>? nameHi,
    Value<String?>? nationality,
    Value<String?>? biographyAr,
    Value<String?>? biographyEn,
    Value<String?>? sourceReference,
  }) {
    return AuthorsCompanion(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      nameHi: nameHi ?? this.nameHi,
      nationality: nationality ?? this.nationality,
      biographyAr: biographyAr ?? this.biographyAr,
      biographyEn: biographyEn ?? this.biographyEn,
      sourceReference: sourceReference ?? this.sourceReference,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameAr.present) {
      map['name_ar'] = Variable<String>(nameAr.value);
    }
    if (nameEn.present) {
      map['name_en'] = Variable<String>(nameEn.value);
    }
    if (nameHi.present) {
      map['name_hi'] = Variable<String>(nameHi.value);
    }
    if (nationality.present) {
      map['nationality'] = Variable<String>(nationality.value);
    }
    if (biographyAr.present) {
      map['biography_ar'] = Variable<String>(biographyAr.value);
    }
    if (biographyEn.present) {
      map['biography_en'] = Variable<String>(biographyEn.value);
    }
    if (sourceReference.present) {
      map['source_reference'] = Variable<String>(sourceReference.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuthorsCompanion(')
          ..write('id: $id, ')
          ..write('nameAr: $nameAr, ')
          ..write('nameEn: $nameEn, ')
          ..write('nameHi: $nameHi, ')
          ..write('nationality: $nationality, ')
          ..write('biographyAr: $biographyAr, ')
          ..write('biographyEn: $biographyEn, ')
          ..write('sourceReference: $sourceReference')
          ..write(')'))
        .toString();
  }
}

class $QuotesTable extends Quotes with TableInfo<$QuotesTable, Quote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuotesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _originalTextMeta = const VerificationMeta(
    'originalText',
  );
  @override
  late final GeneratedColumn<String> originalText = GeneratedColumn<String>(
    'original_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalLanguageMeta = const VerificationMeta(
    'originalLanguage',
  );
  @override
  late final GeneratedColumn<String> originalLanguage = GeneratedColumn<String>(
    'original_language',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _arabicTranslationMeta = const VerificationMeta(
    'arabicTranslation',
  );
  @override
  late final GeneratedColumn<String> arabicTranslation =
      GeneratedColumn<String>(
        'arabic_translation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _englishTranslationMeta =
      const VerificationMeta('englishTranslation');
  @override
  late final GeneratedColumn<String> englishTranslation =
      GeneratedColumn<String>(
        'english_translation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _hindiTextMeta = const VerificationMeta(
    'hindiText',
  );
  @override
  late final GeneratedColumn<String> hindiText = GeneratedColumn<String>(
    'hindi_text',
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
        defaultValue: const Constant('reviewed'),
      );
  static const VerificationMeta _translatorAttributionMeta =
      const VerificationMeta('translatorAttribution');
  @override
  late final GeneratedColumn<String> translatorAttribution =
      GeneratedColumn<String>(
        'translator_attribution',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _authorIdMeta = const VerificationMeta(
    'authorId',
  );
  @override
  late final GeneratedColumn<int> authorId = GeneratedColumn<int>(
    'author_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES authors (id)',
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
      'REFERENCES categories (id)',
    ),
  );
  static const VerificationMeta _sourceIdMeta = const VerificationMeta(
    'sourceId',
  );
  @override
  late final GeneratedColumn<int> sourceId = GeneratedColumn<int>(
    'source_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sources (id)',
    ),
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
      'REFERENCES licenses (id)',
    ),
  );
  static const VerificationMeta _originalWorkRightsMeta =
      const VerificationMeta('originalWorkRights');
  @override
  late final GeneratedColumn<String> originalWorkRights =
      GeneratedColumn<String>(
        'original_work_rights',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _translationRightsMeta = const VerificationMeta(
    'translationRights',
  );
  @override
  late final GeneratedColumn<String> translationRights =
      GeneratedColumn<String>(
        'translation_rights',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _licenseEvidenceMeta = const VerificationMeta(
    'licenseEvidence',
  );
  @override
  late final GeneratedColumn<String> licenseEvidence = GeneratedColumn<String>(
    'license_evidence',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('editorial'),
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
  static const VerificationMeta _searchTextHiMeta = const VerificationMeta(
    'searchTextHi',
  );
  @override
  late final GeneratedColumn<String> searchTextHi = GeneratedColumn<String>(
    'search_text_hi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    originalText,
    originalLanguage,
    arabicTranslation,
    englishTranslation,
    hindiText,
    translationStatus,
    translatorAttribution,
    authorId,
    categoryId,
    sourceId,
    attributionStatus,
    licenseId,
    originalWorkRights,
    translationRights,
    licenseEvidence,
    origin,
    searchTextAr,
    searchTextEn,
    searchTextHi,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quotes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Quote> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('original_text')) {
      context.handle(
        _originalTextMeta,
        originalText.isAcceptableOrUnknown(
          data['original_text']!,
          _originalTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalTextMeta);
    }
    if (data.containsKey('original_language')) {
      context.handle(
        _originalLanguageMeta,
        originalLanguage.isAcceptableOrUnknown(
          data['original_language']!,
          _originalLanguageMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalLanguageMeta);
    }
    if (data.containsKey('arabic_translation')) {
      context.handle(
        _arabicTranslationMeta,
        arabicTranslation.isAcceptableOrUnknown(
          data['arabic_translation']!,
          _arabicTranslationMeta,
        ),
      );
    }
    if (data.containsKey('english_translation')) {
      context.handle(
        _englishTranslationMeta,
        englishTranslation.isAcceptableOrUnknown(
          data['english_translation']!,
          _englishTranslationMeta,
        ),
      );
    }
    if (data.containsKey('hindi_text')) {
      context.handle(
        _hindiTextMeta,
        hindiText.isAcceptableOrUnknown(data['hindi_text']!, _hindiTextMeta),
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
    if (data.containsKey('translator_attribution')) {
      context.handle(
        _translatorAttributionMeta,
        translatorAttribution.isAcceptableOrUnknown(
          data['translator_attribution']!,
          _translatorAttributionMeta,
        ),
      );
    }
    if (data.containsKey('author_id')) {
      context.handle(
        _authorIdMeta,
        authorId.isAcceptableOrUnknown(data['author_id']!, _authorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_authorIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('source_id')) {
      context.handle(
        _sourceIdMeta,
        sourceId.isAcceptableOrUnknown(data['source_id']!, _sourceIdMeta),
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
    if (data.containsKey('license_id')) {
      context.handle(
        _licenseIdMeta,
        licenseId.isAcceptableOrUnknown(data['license_id']!, _licenseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_licenseIdMeta);
    }
    if (data.containsKey('original_work_rights')) {
      context.handle(
        _originalWorkRightsMeta,
        originalWorkRights.isAcceptableOrUnknown(
          data['original_work_rights']!,
          _originalWorkRightsMeta,
        ),
      );
    }
    if (data.containsKey('translation_rights')) {
      context.handle(
        _translationRightsMeta,
        translationRights.isAcceptableOrUnknown(
          data['translation_rights']!,
          _translationRightsMeta,
        ),
      );
    }
    if (data.containsKey('license_evidence')) {
      context.handle(
        _licenseEvidenceMeta,
        licenseEvidence.isAcceptableOrUnknown(
          data['license_evidence']!,
          _licenseEvidenceMeta,
        ),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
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
    if (data.containsKey('search_text_hi')) {
      context.handle(
        _searchTextHiMeta,
        searchTextHi.isAcceptableOrUnknown(
          data['search_text_hi']!,
          _searchTextHiMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Quote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Quote(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      originalText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_text'],
      )!,
      originalLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_language'],
      )!,
      arabicTranslation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}arabic_translation'],
      ),
      englishTranslation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}english_translation'],
      ),
      hindiText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hindi_text'],
      ),
      translationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_status'],
      )!,
      translatorAttribution: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translator_attribution'],
      ),
      authorId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}author_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      sourceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_id'],
      ),
      attributionStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}attribution_status'],
      )!,
      licenseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}license_id'],
      )!,
      originalWorkRights: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}original_work_rights'],
      )!,
      translationRights: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}translation_rights'],
      )!,
      licenseEvidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}license_evidence'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      searchTextAr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_ar'],
      )!,
      searchTextEn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_en'],
      )!,
      searchTextHi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text_hi'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $QuotesTable createAlias(String alias) {
    return $QuotesTable(attachedDatabase, alias);
  }
}

class Quote extends DataClass implements Insertable<Quote> {
  final int id;
  final String originalText;
  final String originalLanguage;
  final String? arabicTranslation;
  final String? englishTranslation;
  final String? hindiText;
  final String translationStatus;
  final String? translatorAttribution;
  final int authorId;
  final int categoryId;
  final int? sourceId;
  final String attributionStatus;
  final int licenseId;
  final String originalWorkRights;
  final String translationRights;
  final String licenseEvidence;
  final String origin;
  final String searchTextAr;
  final String searchTextEn;
  final String searchTextHi;
  final DateTime createdAt;
  const Quote({
    required this.id,
    required this.originalText,
    required this.originalLanguage,
    this.arabicTranslation,
    this.englishTranslation,
    this.hindiText,
    required this.translationStatus,
    this.translatorAttribution,
    required this.authorId,
    required this.categoryId,
    this.sourceId,
    required this.attributionStatus,
    required this.licenseId,
    required this.originalWorkRights,
    required this.translationRights,
    required this.licenseEvidence,
    required this.origin,
    required this.searchTextAr,
    required this.searchTextEn,
    required this.searchTextHi,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['original_text'] = Variable<String>(originalText);
    map['original_language'] = Variable<String>(originalLanguage);
    if (!nullToAbsent || arabicTranslation != null) {
      map['arabic_translation'] = Variable<String>(arabicTranslation);
    }
    if (!nullToAbsent || englishTranslation != null) {
      map['english_translation'] = Variable<String>(englishTranslation);
    }
    if (!nullToAbsent || hindiText != null) {
      map['hindi_text'] = Variable<String>(hindiText);
    }
    map['translation_status'] = Variable<String>(translationStatus);
    if (!nullToAbsent || translatorAttribution != null) {
      map['translator_attribution'] = Variable<String>(translatorAttribution);
    }
    map['author_id'] = Variable<int>(authorId);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || sourceId != null) {
      map['source_id'] = Variable<int>(sourceId);
    }
    map['attribution_status'] = Variable<String>(attributionStatus);
    map['license_id'] = Variable<int>(licenseId);
    map['original_work_rights'] = Variable<String>(originalWorkRights);
    map['translation_rights'] = Variable<String>(translationRights);
    map['license_evidence'] = Variable<String>(licenseEvidence);
    map['origin'] = Variable<String>(origin);
    map['search_text_ar'] = Variable<String>(searchTextAr);
    map['search_text_en'] = Variable<String>(searchTextEn);
    map['search_text_hi'] = Variable<String>(searchTextHi);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  QuotesCompanion toCompanion(bool nullToAbsent) {
    return QuotesCompanion(
      id: Value(id),
      originalText: Value(originalText),
      originalLanguage: Value(originalLanguage),
      arabicTranslation: arabicTranslation == null && nullToAbsent
          ? const Value.absent()
          : Value(arabicTranslation),
      englishTranslation: englishTranslation == null && nullToAbsent
          ? const Value.absent()
          : Value(englishTranslation),
      hindiText: hindiText == null && nullToAbsent
          ? const Value.absent()
          : Value(hindiText),
      translationStatus: Value(translationStatus),
      translatorAttribution: translatorAttribution == null && nullToAbsent
          ? const Value.absent()
          : Value(translatorAttribution),
      authorId: Value(authorId),
      categoryId: Value(categoryId),
      sourceId: sourceId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceId),
      attributionStatus: Value(attributionStatus),
      licenseId: Value(licenseId),
      originalWorkRights: Value(originalWorkRights),
      translationRights: Value(translationRights),
      licenseEvidence: Value(licenseEvidence),
      origin: Value(origin),
      searchTextAr: Value(searchTextAr),
      searchTextEn: Value(searchTextEn),
      searchTextHi: Value(searchTextHi),
      createdAt: Value(createdAt),
    );
  }

  factory Quote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Quote(
      id: serializer.fromJson<int>(json['id']),
      originalText: serializer.fromJson<String>(json['originalText']),
      originalLanguage: serializer.fromJson<String>(json['originalLanguage']),
      arabicTranslation: serializer.fromJson<String?>(
        json['arabicTranslation'],
      ),
      englishTranslation: serializer.fromJson<String?>(
        json['englishTranslation'],
      ),
      hindiText: serializer.fromJson<String?>(json['hindiText']),
      translationStatus: serializer.fromJson<String>(json['translationStatus']),
      translatorAttribution: serializer.fromJson<String?>(
        json['translatorAttribution'],
      ),
      authorId: serializer.fromJson<int>(json['authorId']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      sourceId: serializer.fromJson<int?>(json['sourceId']),
      attributionStatus: serializer.fromJson<String>(json['attributionStatus']),
      licenseId: serializer.fromJson<int>(json['licenseId']),
      originalWorkRights: serializer.fromJson<String>(
        json['originalWorkRights'],
      ),
      translationRights: serializer.fromJson<String>(json['translationRights']),
      licenseEvidence: serializer.fromJson<String>(json['licenseEvidence']),
      origin: serializer.fromJson<String>(json['origin']),
      searchTextAr: serializer.fromJson<String>(json['searchTextAr']),
      searchTextEn: serializer.fromJson<String>(json['searchTextEn']),
      searchTextHi: serializer.fromJson<String>(json['searchTextHi']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'originalText': serializer.toJson<String>(originalText),
      'originalLanguage': serializer.toJson<String>(originalLanguage),
      'arabicTranslation': serializer.toJson<String?>(arabicTranslation),
      'englishTranslation': serializer.toJson<String?>(englishTranslation),
      'hindiText': serializer.toJson<String?>(hindiText),
      'translationStatus': serializer.toJson<String>(translationStatus),
      'translatorAttribution': serializer.toJson<String?>(
        translatorAttribution,
      ),
      'authorId': serializer.toJson<int>(authorId),
      'categoryId': serializer.toJson<int>(categoryId),
      'sourceId': serializer.toJson<int?>(sourceId),
      'attributionStatus': serializer.toJson<String>(attributionStatus),
      'licenseId': serializer.toJson<int>(licenseId),
      'originalWorkRights': serializer.toJson<String>(originalWorkRights),
      'translationRights': serializer.toJson<String>(translationRights),
      'licenseEvidence': serializer.toJson<String>(licenseEvidence),
      'origin': serializer.toJson<String>(origin),
      'searchTextAr': serializer.toJson<String>(searchTextAr),
      'searchTextEn': serializer.toJson<String>(searchTextEn),
      'searchTextHi': serializer.toJson<String>(searchTextHi),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Quote copyWith({
    int? id,
    String? originalText,
    String? originalLanguage,
    Value<String?> arabicTranslation = const Value.absent(),
    Value<String?> englishTranslation = const Value.absent(),
    Value<String?> hindiText = const Value.absent(),
    String? translationStatus,
    Value<String?> translatorAttribution = const Value.absent(),
    int? authorId,
    int? categoryId,
    Value<int?> sourceId = const Value.absent(),
    String? attributionStatus,
    int? licenseId,
    String? originalWorkRights,
    String? translationRights,
    String? licenseEvidence,
    String? origin,
    String? searchTextAr,
    String? searchTextEn,
    String? searchTextHi,
    DateTime? createdAt,
  }) => Quote(
    id: id ?? this.id,
    originalText: originalText ?? this.originalText,
    originalLanguage: originalLanguage ?? this.originalLanguage,
    arabicTranslation: arabicTranslation.present
        ? arabicTranslation.value
        : this.arabicTranslation,
    englishTranslation: englishTranslation.present
        ? englishTranslation.value
        : this.englishTranslation,
    hindiText: hindiText.present ? hindiText.value : this.hindiText,
    translationStatus: translationStatus ?? this.translationStatus,
    translatorAttribution: translatorAttribution.present
        ? translatorAttribution.value
        : this.translatorAttribution,
    authorId: authorId ?? this.authorId,
    categoryId: categoryId ?? this.categoryId,
    sourceId: sourceId.present ? sourceId.value : this.sourceId,
    attributionStatus: attributionStatus ?? this.attributionStatus,
    licenseId: licenseId ?? this.licenseId,
    originalWorkRights: originalWorkRights ?? this.originalWorkRights,
    translationRights: translationRights ?? this.translationRights,
    licenseEvidence: licenseEvidence ?? this.licenseEvidence,
    origin: origin ?? this.origin,
    searchTextAr: searchTextAr ?? this.searchTextAr,
    searchTextEn: searchTextEn ?? this.searchTextEn,
    searchTextHi: searchTextHi ?? this.searchTextHi,
    createdAt: createdAt ?? this.createdAt,
  );
  Quote copyWithCompanion(QuotesCompanion data) {
    return Quote(
      id: data.id.present ? data.id.value : this.id,
      originalText: data.originalText.present
          ? data.originalText.value
          : this.originalText,
      originalLanguage: data.originalLanguage.present
          ? data.originalLanguage.value
          : this.originalLanguage,
      arabicTranslation: data.arabicTranslation.present
          ? data.arabicTranslation.value
          : this.arabicTranslation,
      englishTranslation: data.englishTranslation.present
          ? data.englishTranslation.value
          : this.englishTranslation,
      hindiText: data.hindiText.present ? data.hindiText.value : this.hindiText,
      translationStatus: data.translationStatus.present
          ? data.translationStatus.value
          : this.translationStatus,
      translatorAttribution: data.translatorAttribution.present
          ? data.translatorAttribution.value
          : this.translatorAttribution,
      authorId: data.authorId.present ? data.authorId.value : this.authorId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      sourceId: data.sourceId.present ? data.sourceId.value : this.sourceId,
      attributionStatus: data.attributionStatus.present
          ? data.attributionStatus.value
          : this.attributionStatus,
      licenseId: data.licenseId.present ? data.licenseId.value : this.licenseId,
      originalWorkRights: data.originalWorkRights.present
          ? data.originalWorkRights.value
          : this.originalWorkRights,
      translationRights: data.translationRights.present
          ? data.translationRights.value
          : this.translationRights,
      licenseEvidence: data.licenseEvidence.present
          ? data.licenseEvidence.value
          : this.licenseEvidence,
      origin: data.origin.present ? data.origin.value : this.origin,
      searchTextAr: data.searchTextAr.present
          ? data.searchTextAr.value
          : this.searchTextAr,
      searchTextEn: data.searchTextEn.present
          ? data.searchTextEn.value
          : this.searchTextEn,
      searchTextHi: data.searchTextHi.present
          ? data.searchTextHi.value
          : this.searchTextHi,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Quote(')
          ..write('id: $id, ')
          ..write('originalText: $originalText, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('arabicTranslation: $arabicTranslation, ')
          ..write('englishTranslation: $englishTranslation, ')
          ..write('hindiText: $hindiText, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('translatorAttribution: $translatorAttribution, ')
          ..write('authorId: $authorId, ')
          ..write('categoryId: $categoryId, ')
          ..write('sourceId: $sourceId, ')
          ..write('attributionStatus: $attributionStatus, ')
          ..write('licenseId: $licenseId, ')
          ..write('originalWorkRights: $originalWorkRights, ')
          ..write('translationRights: $translationRights, ')
          ..write('licenseEvidence: $licenseEvidence, ')
          ..write('origin: $origin, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn, ')
          ..write('searchTextHi: $searchTextHi, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    originalText,
    originalLanguage,
    arabicTranslation,
    englishTranslation,
    hindiText,
    translationStatus,
    translatorAttribution,
    authorId,
    categoryId,
    sourceId,
    attributionStatus,
    licenseId,
    originalWorkRights,
    translationRights,
    licenseEvidence,
    origin,
    searchTextAr,
    searchTextEn,
    searchTextHi,
    createdAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Quote &&
          other.id == this.id &&
          other.originalText == this.originalText &&
          other.originalLanguage == this.originalLanguage &&
          other.arabicTranslation == this.arabicTranslation &&
          other.englishTranslation == this.englishTranslation &&
          other.hindiText == this.hindiText &&
          other.translationStatus == this.translationStatus &&
          other.translatorAttribution == this.translatorAttribution &&
          other.authorId == this.authorId &&
          other.categoryId == this.categoryId &&
          other.sourceId == this.sourceId &&
          other.attributionStatus == this.attributionStatus &&
          other.licenseId == this.licenseId &&
          other.originalWorkRights == this.originalWorkRights &&
          other.translationRights == this.translationRights &&
          other.licenseEvidence == this.licenseEvidence &&
          other.origin == this.origin &&
          other.searchTextAr == this.searchTextAr &&
          other.searchTextEn == this.searchTextEn &&
          other.searchTextHi == this.searchTextHi &&
          other.createdAt == this.createdAt);
}

class QuotesCompanion extends UpdateCompanion<Quote> {
  final Value<int> id;
  final Value<String> originalText;
  final Value<String> originalLanguage;
  final Value<String?> arabicTranslation;
  final Value<String?> englishTranslation;
  final Value<String?> hindiText;
  final Value<String> translationStatus;
  final Value<String?> translatorAttribution;
  final Value<int> authorId;
  final Value<int> categoryId;
  final Value<int?> sourceId;
  final Value<String> attributionStatus;
  final Value<int> licenseId;
  final Value<String> originalWorkRights;
  final Value<String> translationRights;
  final Value<String> licenseEvidence;
  final Value<String> origin;
  final Value<String> searchTextAr;
  final Value<String> searchTextEn;
  final Value<String> searchTextHi;
  final Value<DateTime> createdAt;
  const QuotesCompanion({
    this.id = const Value.absent(),
    this.originalText = const Value.absent(),
    this.originalLanguage = const Value.absent(),
    this.arabicTranslation = const Value.absent(),
    this.englishTranslation = const Value.absent(),
    this.hindiText = const Value.absent(),
    this.translationStatus = const Value.absent(),
    this.translatorAttribution = const Value.absent(),
    this.authorId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.sourceId = const Value.absent(),
    this.attributionStatus = const Value.absent(),
    this.licenseId = const Value.absent(),
    this.originalWorkRights = const Value.absent(),
    this.translationRights = const Value.absent(),
    this.licenseEvidence = const Value.absent(),
    this.origin = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
    this.searchTextHi = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  QuotesCompanion.insert({
    this.id = const Value.absent(),
    required String originalText,
    required String originalLanguage,
    this.arabicTranslation = const Value.absent(),
    this.englishTranslation = const Value.absent(),
    this.hindiText = const Value.absent(),
    this.translationStatus = const Value.absent(),
    this.translatorAttribution = const Value.absent(),
    required int authorId,
    required int categoryId,
    this.sourceId = const Value.absent(),
    this.attributionStatus = const Value.absent(),
    required int licenseId,
    this.originalWorkRights = const Value.absent(),
    this.translationRights = const Value.absent(),
    this.licenseEvidence = const Value.absent(),
    this.origin = const Value.absent(),
    this.searchTextAr = const Value.absent(),
    this.searchTextEn = const Value.absent(),
    this.searchTextHi = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : originalText = Value(originalText),
       originalLanguage = Value(originalLanguage),
       authorId = Value(authorId),
       categoryId = Value(categoryId),
       licenseId = Value(licenseId);
  static Insertable<Quote> custom({
    Expression<int>? id,
    Expression<String>? originalText,
    Expression<String>? originalLanguage,
    Expression<String>? arabicTranslation,
    Expression<String>? englishTranslation,
    Expression<String>? hindiText,
    Expression<String>? translationStatus,
    Expression<String>? translatorAttribution,
    Expression<int>? authorId,
    Expression<int>? categoryId,
    Expression<int>? sourceId,
    Expression<String>? attributionStatus,
    Expression<int>? licenseId,
    Expression<String>? originalWorkRights,
    Expression<String>? translationRights,
    Expression<String>? licenseEvidence,
    Expression<String>? origin,
    Expression<String>? searchTextAr,
    Expression<String>? searchTextEn,
    Expression<String>? searchTextHi,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (originalText != null) 'original_text': originalText,
      if (originalLanguage != null) 'original_language': originalLanguage,
      if (arabicTranslation != null) 'arabic_translation': arabicTranslation,
      if (englishTranslation != null) 'english_translation': englishTranslation,
      if (hindiText != null) 'hindi_text': hindiText,
      if (translationStatus != null) 'translation_status': translationStatus,
      if (translatorAttribution != null)
        'translator_attribution': translatorAttribution,
      if (authorId != null) 'author_id': authorId,
      if (categoryId != null) 'category_id': categoryId,
      if (sourceId != null) 'source_id': sourceId,
      if (attributionStatus != null) 'attribution_status': attributionStatus,
      if (licenseId != null) 'license_id': licenseId,
      if (originalWorkRights != null)
        'original_work_rights': originalWorkRights,
      if (translationRights != null) 'translation_rights': translationRights,
      if (licenseEvidence != null) 'license_evidence': licenseEvidence,
      if (origin != null) 'origin': origin,
      if (searchTextAr != null) 'search_text_ar': searchTextAr,
      if (searchTextEn != null) 'search_text_en': searchTextEn,
      if (searchTextHi != null) 'search_text_hi': searchTextHi,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  QuotesCompanion copyWith({
    Value<int>? id,
    Value<String>? originalText,
    Value<String>? originalLanguage,
    Value<String?>? arabicTranslation,
    Value<String?>? englishTranslation,
    Value<String?>? hindiText,
    Value<String>? translationStatus,
    Value<String?>? translatorAttribution,
    Value<int>? authorId,
    Value<int>? categoryId,
    Value<int?>? sourceId,
    Value<String>? attributionStatus,
    Value<int>? licenseId,
    Value<String>? originalWorkRights,
    Value<String>? translationRights,
    Value<String>? licenseEvidence,
    Value<String>? origin,
    Value<String>? searchTextAr,
    Value<String>? searchTextEn,
    Value<String>? searchTextHi,
    Value<DateTime>? createdAt,
  }) {
    return QuotesCompanion(
      id: id ?? this.id,
      originalText: originalText ?? this.originalText,
      originalLanguage: originalLanguage ?? this.originalLanguage,
      arabicTranslation: arabicTranslation ?? this.arabicTranslation,
      englishTranslation: englishTranslation ?? this.englishTranslation,
      hindiText: hindiText ?? this.hindiText,
      translationStatus: translationStatus ?? this.translationStatus,
      translatorAttribution:
          translatorAttribution ?? this.translatorAttribution,
      authorId: authorId ?? this.authorId,
      categoryId: categoryId ?? this.categoryId,
      sourceId: sourceId ?? this.sourceId,
      attributionStatus: attributionStatus ?? this.attributionStatus,
      licenseId: licenseId ?? this.licenseId,
      originalWorkRights: originalWorkRights ?? this.originalWorkRights,
      translationRights: translationRights ?? this.translationRights,
      licenseEvidence: licenseEvidence ?? this.licenseEvidence,
      origin: origin ?? this.origin,
      searchTextAr: searchTextAr ?? this.searchTextAr,
      searchTextEn: searchTextEn ?? this.searchTextEn,
      searchTextHi: searchTextHi ?? this.searchTextHi,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (originalText.present) {
      map['original_text'] = Variable<String>(originalText.value);
    }
    if (originalLanguage.present) {
      map['original_language'] = Variable<String>(originalLanguage.value);
    }
    if (arabicTranslation.present) {
      map['arabic_translation'] = Variable<String>(arabicTranslation.value);
    }
    if (englishTranslation.present) {
      map['english_translation'] = Variable<String>(englishTranslation.value);
    }
    if (hindiText.present) {
      map['hindi_text'] = Variable<String>(hindiText.value);
    }
    if (translationStatus.present) {
      map['translation_status'] = Variable<String>(translationStatus.value);
    }
    if (translatorAttribution.present) {
      map['translator_attribution'] = Variable<String>(
        translatorAttribution.value,
      );
    }
    if (authorId.present) {
      map['author_id'] = Variable<int>(authorId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (sourceId.present) {
      map['source_id'] = Variable<int>(sourceId.value);
    }
    if (attributionStatus.present) {
      map['attribution_status'] = Variable<String>(attributionStatus.value);
    }
    if (licenseId.present) {
      map['license_id'] = Variable<int>(licenseId.value);
    }
    if (originalWorkRights.present) {
      map['original_work_rights'] = Variable<String>(originalWorkRights.value);
    }
    if (translationRights.present) {
      map['translation_rights'] = Variable<String>(translationRights.value);
    }
    if (licenseEvidence.present) {
      map['license_evidence'] = Variable<String>(licenseEvidence.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (searchTextAr.present) {
      map['search_text_ar'] = Variable<String>(searchTextAr.value);
    }
    if (searchTextEn.present) {
      map['search_text_en'] = Variable<String>(searchTextEn.value);
    }
    if (searchTextHi.present) {
      map['search_text_hi'] = Variable<String>(searchTextHi.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuotesCompanion(')
          ..write('id: $id, ')
          ..write('originalText: $originalText, ')
          ..write('originalLanguage: $originalLanguage, ')
          ..write('arabicTranslation: $arabicTranslation, ')
          ..write('englishTranslation: $englishTranslation, ')
          ..write('hindiText: $hindiText, ')
          ..write('translationStatus: $translationStatus, ')
          ..write('translatorAttribution: $translatorAttribution, ')
          ..write('authorId: $authorId, ')
          ..write('categoryId: $categoryId, ')
          ..write('sourceId: $sourceId, ')
          ..write('attributionStatus: $attributionStatus, ')
          ..write('licenseId: $licenseId, ')
          ..write('originalWorkRights: $originalWorkRights, ')
          ..write('translationRights: $translationRights, ')
          ..write('licenseEvidence: $licenseEvidence, ')
          ..write('origin: $origin, ')
          ..write('searchTextAr: $searchTextAr, ')
          ..write('searchTextEn: $searchTextEn, ')
          ..write('searchTextHi: $searchTextHi, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $QuoteCategoriesTable extends QuoteCategories
    with TableInfo<$QuoteCategoriesTable, QuoteCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuoteCategoriesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _quoteIdMeta = const VerificationMeta(
    'quoteId',
  );
  @override
  late final GeneratedColumn<int> quoteId = GeneratedColumn<int>(
    'quote_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quotes (id) ON DELETE CASCADE',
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
      'REFERENCES categories (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<double> confidence = GeneratedColumn<double>(
    'confidence',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1.0),
  );
  static const VerificationMeta _assignmentMethodMeta = const VerificationMeta(
    'assignmentMethod',
  );
  @override
  late final GeneratedColumn<String> assignmentMethod = GeneratedColumn<String>(
    'assignment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('semantic_rules'),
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
    defaultValue: const Constant('approved'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    quoteId,
    categoryId,
    confidence,
    assignmentMethod,
    reviewStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quote_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuoteCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('quote_id')) {
      context.handle(
        _quoteIdMeta,
        quoteId.isAcceptableOrUnknown(data['quote_id']!, _quoteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_quoteIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('assignment_method')) {
      context.handle(
        _assignmentMethodMeta,
        assignmentMethod.isAcceptableOrUnknown(
          data['assignment_method']!,
          _assignmentMethodMeta,
        ),
      );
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
    {quoteId, categoryId},
  ];
  @override
  QuoteCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuoteCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      quoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quote_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}confidence'],
      )!,
      assignmentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}assignment_method'],
      )!,
      reviewStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}review_status'],
      )!,
    );
  }

  @override
  $QuoteCategoriesTable createAlias(String alias) {
    return $QuoteCategoriesTable(attachedDatabase, alias);
  }
}

class QuoteCategory extends DataClass implements Insertable<QuoteCategory> {
  final int id;
  final int quoteId;
  final int categoryId;
  final double confidence;
  final String assignmentMethod;
  final String reviewStatus;
  const QuoteCategory({
    required this.id,
    required this.quoteId,
    required this.categoryId,
    required this.confidence,
    required this.assignmentMethod,
    required this.reviewStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['quote_id'] = Variable<int>(quoteId);
    map['category_id'] = Variable<int>(categoryId);
    map['confidence'] = Variable<double>(confidence);
    map['assignment_method'] = Variable<String>(assignmentMethod);
    map['review_status'] = Variable<String>(reviewStatus);
    return map;
  }

  QuoteCategoriesCompanion toCompanion(bool nullToAbsent) {
    return QuoteCategoriesCompanion(
      id: Value(id),
      quoteId: Value(quoteId),
      categoryId: Value(categoryId),
      confidence: Value(confidence),
      assignmentMethod: Value(assignmentMethod),
      reviewStatus: Value(reviewStatus),
    );
  }

  factory QuoteCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuoteCategory(
      id: serializer.fromJson<int>(json['id']),
      quoteId: serializer.fromJson<int>(json['quoteId']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      confidence: serializer.fromJson<double>(json['confidence']),
      assignmentMethod: serializer.fromJson<String>(json['assignmentMethod']),
      reviewStatus: serializer.fromJson<String>(json['reviewStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'quoteId': serializer.toJson<int>(quoteId),
      'categoryId': serializer.toJson<int>(categoryId),
      'confidence': serializer.toJson<double>(confidence),
      'assignmentMethod': serializer.toJson<String>(assignmentMethod),
      'reviewStatus': serializer.toJson<String>(reviewStatus),
    };
  }

  QuoteCategory copyWith({
    int? id,
    int? quoteId,
    int? categoryId,
    double? confidence,
    String? assignmentMethod,
    String? reviewStatus,
  }) => QuoteCategory(
    id: id ?? this.id,
    quoteId: quoteId ?? this.quoteId,
    categoryId: categoryId ?? this.categoryId,
    confidence: confidence ?? this.confidence,
    assignmentMethod: assignmentMethod ?? this.assignmentMethod,
    reviewStatus: reviewStatus ?? this.reviewStatus,
  );
  QuoteCategory copyWithCompanion(QuoteCategoriesCompanion data) {
    return QuoteCategory(
      id: data.id.present ? data.id.value : this.id,
      quoteId: data.quoteId.present ? data.quoteId.value : this.quoteId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      assignmentMethod: data.assignmentMethod.present
          ? data.assignmentMethod.value
          : this.assignmentMethod,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuoteCategory(')
          ..write('id: $id, ')
          ..write('quoteId: $quoteId, ')
          ..write('categoryId: $categoryId, ')
          ..write('confidence: $confidence, ')
          ..write('assignmentMethod: $assignmentMethod, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    quoteId,
    categoryId,
    confidence,
    assignmentMethod,
    reviewStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuoteCategory &&
          other.id == this.id &&
          other.quoteId == this.quoteId &&
          other.categoryId == this.categoryId &&
          other.confidence == this.confidence &&
          other.assignmentMethod == this.assignmentMethod &&
          other.reviewStatus == this.reviewStatus);
}

class QuoteCategoriesCompanion extends UpdateCompanion<QuoteCategory> {
  final Value<int> id;
  final Value<int> quoteId;
  final Value<int> categoryId;
  final Value<double> confidence;
  final Value<String> assignmentMethod;
  final Value<String> reviewStatus;
  const QuoteCategoriesCompanion({
    this.id = const Value.absent(),
    this.quoteId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.confidence = const Value.absent(),
    this.assignmentMethod = const Value.absent(),
    this.reviewStatus = const Value.absent(),
  });
  QuoteCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required int quoteId,
    required int categoryId,
    this.confidence = const Value.absent(),
    this.assignmentMethod = const Value.absent(),
    this.reviewStatus = const Value.absent(),
  }) : quoteId = Value(quoteId),
       categoryId = Value(categoryId);
  static Insertable<QuoteCategory> custom({
    Expression<int>? id,
    Expression<int>? quoteId,
    Expression<int>? categoryId,
    Expression<double>? confidence,
    Expression<String>? assignmentMethod,
    Expression<String>? reviewStatus,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (quoteId != null) 'quote_id': quoteId,
      if (categoryId != null) 'category_id': categoryId,
      if (confidence != null) 'confidence': confidence,
      if (assignmentMethod != null) 'assignment_method': assignmentMethod,
      if (reviewStatus != null) 'review_status': reviewStatus,
    });
  }

  QuoteCategoriesCompanion copyWith({
    Value<int>? id,
    Value<int>? quoteId,
    Value<int>? categoryId,
    Value<double>? confidence,
    Value<String>? assignmentMethod,
    Value<String>? reviewStatus,
  }) {
    return QuoteCategoriesCompanion(
      id: id ?? this.id,
      quoteId: quoteId ?? this.quoteId,
      categoryId: categoryId ?? this.categoryId,
      confidence: confidence ?? this.confidence,
      assignmentMethod: assignmentMethod ?? this.assignmentMethod,
      reviewStatus: reviewStatus ?? this.reviewStatus,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (quoteId.present) {
      map['quote_id'] = Variable<int>(quoteId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<double>(confidence.value);
    }
    if (assignmentMethod.present) {
      map['assignment_method'] = Variable<String>(assignmentMethod.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(reviewStatus.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuoteCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('quoteId: $quoteId, ')
          ..write('categoryId: $categoryId, ')
          ..write('confidence: $confidence, ')
          ..write('assignmentMethod: $assignmentMethod, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }
}

class $FavoritesTable extends Favorites
    with TableInfo<$FavoritesTable, Favorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoritesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _quoteIdMeta = const VerificationMeta(
    'quoteId',
  );
  @override
  late final GeneratedColumn<int> quoteId = GeneratedColumn<int>(
    'quote_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES quotes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, quoteId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<Favorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('quote_id')) {
      context.handle(
        _quoteIdMeta,
        quoteId.isAcceptableOrUnknown(data['quote_id']!, _quoteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_quoteIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Favorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Favorite(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      quoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quote_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FavoritesTable createAlias(String alias) {
    return $FavoritesTable(attachedDatabase, alias);
  }
}

class Favorite extends DataClass implements Insertable<Favorite> {
  final int id;
  final int quoteId;
  final DateTime createdAt;
  const Favorite({
    required this.id,
    required this.quoteId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['quote_id'] = Variable<int>(quoteId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FavoritesCompanion toCompanion(bool nullToAbsent) {
    return FavoritesCompanion(
      id: Value(id),
      quoteId: Value(quoteId),
      createdAt: Value(createdAt),
    );
  }

  factory Favorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Favorite(
      id: serializer.fromJson<int>(json['id']),
      quoteId: serializer.fromJson<int>(json['quoteId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'quoteId': serializer.toJson<int>(quoteId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Favorite copyWith({int? id, int? quoteId, DateTime? createdAt}) => Favorite(
    id: id ?? this.id,
    quoteId: quoteId ?? this.quoteId,
    createdAt: createdAt ?? this.createdAt,
  );
  Favorite copyWithCompanion(FavoritesCompanion data) {
    return Favorite(
      id: data.id.present ? data.id.value : this.id,
      quoteId: data.quoteId.present ? data.quoteId.value : this.quoteId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Favorite(')
          ..write('id: $id, ')
          ..write('quoteId: $quoteId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, quoteId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Favorite &&
          other.id == this.id &&
          other.quoteId == this.quoteId &&
          other.createdAt == this.createdAt);
}

class FavoritesCompanion extends UpdateCompanion<Favorite> {
  final Value<int> id;
  final Value<int> quoteId;
  final Value<DateTime> createdAt;
  const FavoritesCompanion({
    this.id = const Value.absent(),
    this.quoteId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  FavoritesCompanion.insert({
    this.id = const Value.absent(),
    required int quoteId,
    this.createdAt = const Value.absent(),
  }) : quoteId = Value(quoteId);
  static Insertable<Favorite> custom({
    Expression<int>? id,
    Expression<int>? quoteId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (quoteId != null) 'quote_id': quoteId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  FavoritesCompanion copyWith({
    Value<int>? id,
    Value<int>? quoteId,
    Value<DateTime>? createdAt,
  }) {
    return FavoritesCompanion(
      id: id ?? this.id,
      quoteId: quoteId ?? this.quoteId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (quoteId.present) {
      map['quote_id'] = Variable<int>(quoteId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoritesCompanion(')
          ..write('id: $id, ')
          ..write('quoteId: $quoteId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $QuoteHistoryTable extends QuoteHistory
    with TableInfo<$QuoteHistoryTable, QuoteHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $QuoteHistoryTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _quoteIdMeta = const VerificationMeta(
    'quoteId',
  );
  @override
  late final GeneratedColumn<int> quoteId = GeneratedColumn<int>(
    'quote_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES quotes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _displayedAtMeta = const VerificationMeta(
    'displayedAt',
  );
  @override
  late final GeneratedColumn<DateTime> displayedAt = GeneratedColumn<DateTime>(
    'displayed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, quoteId, displayedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'quote_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<QuoteHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('quote_id')) {
      context.handle(
        _quoteIdMeta,
        quoteId.isAcceptableOrUnknown(data['quote_id']!, _quoteIdMeta),
      );
    } else if (isInserting) {
      context.missing(_quoteIdMeta);
    }
    if (data.containsKey('displayed_at')) {
      context.handle(
        _displayedAtMeta,
        displayedAt.isAcceptableOrUnknown(
          data['displayed_at']!,
          _displayedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  QuoteHistoryData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return QuoteHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      quoteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quote_id'],
      )!,
      displayedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}displayed_at'],
      )!,
    );
  }

  @override
  $QuoteHistoryTable createAlias(String alias) {
    return $QuoteHistoryTable(attachedDatabase, alias);
  }
}

class QuoteHistoryData extends DataClass
    implements Insertable<QuoteHistoryData> {
  final int id;
  final int quoteId;
  final DateTime displayedAt;
  const QuoteHistoryData({
    required this.id,
    required this.quoteId,
    required this.displayedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['quote_id'] = Variable<int>(quoteId);
    map['displayed_at'] = Variable<DateTime>(displayedAt);
    return map;
  }

  QuoteHistoryCompanion toCompanion(bool nullToAbsent) {
    return QuoteHistoryCompanion(
      id: Value(id),
      quoteId: Value(quoteId),
      displayedAt: Value(displayedAt),
    );
  }

  factory QuoteHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return QuoteHistoryData(
      id: serializer.fromJson<int>(json['id']),
      quoteId: serializer.fromJson<int>(json['quoteId']),
      displayedAt: serializer.fromJson<DateTime>(json['displayedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'quoteId': serializer.toJson<int>(quoteId),
      'displayedAt': serializer.toJson<DateTime>(displayedAt),
    };
  }

  QuoteHistoryData copyWith({int? id, int? quoteId, DateTime? displayedAt}) =>
      QuoteHistoryData(
        id: id ?? this.id,
        quoteId: quoteId ?? this.quoteId,
        displayedAt: displayedAt ?? this.displayedAt,
      );
  QuoteHistoryData copyWithCompanion(QuoteHistoryCompanion data) {
    return QuoteHistoryData(
      id: data.id.present ? data.id.value : this.id,
      quoteId: data.quoteId.present ? data.quoteId.value : this.quoteId,
      displayedAt: data.displayedAt.present
          ? data.displayedAt.value
          : this.displayedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('QuoteHistoryData(')
          ..write('id: $id, ')
          ..write('quoteId: $quoteId, ')
          ..write('displayedAt: $displayedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, quoteId, displayedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is QuoteHistoryData &&
          other.id == this.id &&
          other.quoteId == this.quoteId &&
          other.displayedAt == this.displayedAt);
}

class QuoteHistoryCompanion extends UpdateCompanion<QuoteHistoryData> {
  final Value<int> id;
  final Value<int> quoteId;
  final Value<DateTime> displayedAt;
  const QuoteHistoryCompanion({
    this.id = const Value.absent(),
    this.quoteId = const Value.absent(),
    this.displayedAt = const Value.absent(),
  });
  QuoteHistoryCompanion.insert({
    this.id = const Value.absent(),
    required int quoteId,
    this.displayedAt = const Value.absent(),
  }) : quoteId = Value(quoteId);
  static Insertable<QuoteHistoryData> custom({
    Expression<int>? id,
    Expression<int>? quoteId,
    Expression<DateTime>? displayedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (quoteId != null) 'quote_id': quoteId,
      if (displayedAt != null) 'displayed_at': displayedAt,
    });
  }

  QuoteHistoryCompanion copyWith({
    Value<int>? id,
    Value<int>? quoteId,
    Value<DateTime>? displayedAt,
  }) {
    return QuoteHistoryCompanion(
      id: id ?? this.id,
      quoteId: quoteId ?? this.quoteId,
      displayedAt: displayedAt ?? this.displayedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (quoteId.present) {
      map['quote_id'] = Variable<int>(quoteId.value);
    }
    if (displayedAt.present) {
      map['displayed_at'] = Variable<DateTime>(displayedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('QuoteHistoryCompanion(')
          ..write('id: $id, ')
          ..write('quoteId: $quoteId, ')
          ..write('displayedAt: $displayedAt')
          ..write(')'))
        .toString();
  }
}

class $ContentFavoritesTable extends ContentFavorites
    with TableInfo<$ContentFavoritesTable, ContentFavorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentFavoritesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _contentTypeMeta = const VerificationMeta(
    'contentType',
  );
  @override
  late final GeneratedColumn<String> contentType = GeneratedColumn<String>(
    'content_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentIdMeta = const VerificationMeta(
    'contentId',
  );
  @override
  late final GeneratedColumn<int> contentId = GeneratedColumn<int>(
    'content_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, contentType, contentId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentFavorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content_type')) {
      context.handle(
        _contentTypeMeta,
        contentType.isAcceptableOrUnknown(
          data['content_type']!,
          _contentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentTypeMeta);
    }
    if (data.containsKey('content_id')) {
      context.handle(
        _contentIdMeta,
        contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {contentType, contentId},
  ];
  @override
  ContentFavorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentFavorite(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_type'],
      )!,
      contentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ContentFavoritesTable createAlias(String alias) {
    return $ContentFavoritesTable(attachedDatabase, alias);
  }
}

class ContentFavorite extends DataClass implements Insertable<ContentFavorite> {
  final int id;
  final String contentType;
  final int contentId;
  final DateTime createdAt;
  const ContentFavorite({
    required this.id,
    required this.contentType,
    required this.contentId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content_type'] = Variable<String>(contentType);
    map['content_id'] = Variable<int>(contentId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ContentFavoritesCompanion toCompanion(bool nullToAbsent) {
    return ContentFavoritesCompanion(
      id: Value(id),
      contentType: Value(contentType),
      contentId: Value(contentId),
      createdAt: Value(createdAt),
    );
  }

  factory ContentFavorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentFavorite(
      id: serializer.fromJson<int>(json['id']),
      contentType: serializer.fromJson<String>(json['contentType']),
      contentId: serializer.fromJson<int>(json['contentId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contentType': serializer.toJson<String>(contentType),
      'contentId': serializer.toJson<int>(contentId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ContentFavorite copyWith({
    int? id,
    String? contentType,
    int? contentId,
    DateTime? createdAt,
  }) => ContentFavorite(
    id: id ?? this.id,
    contentType: contentType ?? this.contentType,
    contentId: contentId ?? this.contentId,
    createdAt: createdAt ?? this.createdAt,
  );
  ContentFavorite copyWithCompanion(ContentFavoritesCompanion data) {
    return ContentFavorite(
      id: data.id.present ? data.id.value : this.id,
      contentType: data.contentType.present
          ? data.contentType.value
          : this.contentType,
      contentId: data.contentId.present ? data.contentId.value : this.contentId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentFavorite(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentId: $contentId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, contentType, contentId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentFavorite &&
          other.id == this.id &&
          other.contentType == this.contentType &&
          other.contentId == this.contentId &&
          other.createdAt == this.createdAt);
}

class ContentFavoritesCompanion extends UpdateCompanion<ContentFavorite> {
  final Value<int> id;
  final Value<String> contentType;
  final Value<int> contentId;
  final Value<DateTime> createdAt;
  const ContentFavoritesCompanion({
    this.id = const Value.absent(),
    this.contentType = const Value.absent(),
    this.contentId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ContentFavoritesCompanion.insert({
    this.id = const Value.absent(),
    required String contentType,
    required int contentId,
    this.createdAt = const Value.absent(),
  }) : contentType = Value(contentType),
       contentId = Value(contentId);
  static Insertable<ContentFavorite> custom({
    Expression<int>? id,
    Expression<String>? contentType,
    Expression<int>? contentId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentType != null) 'content_type': contentType,
      if (contentId != null) 'content_id': contentId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ContentFavoritesCompanion copyWith({
    Value<int>? id,
    Value<String>? contentType,
    Value<int>? contentId,
    Value<DateTime>? createdAt,
  }) {
    return ContentFavoritesCompanion(
      id: id ?? this.id,
      contentType: contentType ?? this.contentType,
      contentId: contentId ?? this.contentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contentType.present) {
      map['content_type'] = Variable<String>(contentType.value);
    }
    if (contentId.present) {
      map['content_id'] = Variable<int>(contentId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentFavoritesCompanion(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentId: $contentId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ContentReadingHistoryTable extends ContentReadingHistory
    with TableInfo<$ContentReadingHistoryTable, ContentReadingHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentReadingHistoryTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _contentTypeMeta = const VerificationMeta(
    'contentType',
  );
  @override
  late final GeneratedColumn<String> contentType = GeneratedColumn<String>(
    'content_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _contentIdMeta = const VerificationMeta(
    'contentId',
  );
  @override
  late final GeneratedColumn<int> contentId = GeneratedColumn<int>(
    'content_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleSnapshotMeta = const VerificationMeta(
    'titleSnapshot',
  );
  @override
  late final GeneratedColumn<String> titleSnapshot = GeneratedColumn<String>(
    'title_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _displayedAtMeta = const VerificationMeta(
    'displayedAt',
  );
  @override
  late final GeneratedColumn<DateTime> displayedAt = GeneratedColumn<DateTime>(
    'displayed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    contentType,
    contentId,
    titleSnapshot,
    displayedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_reading_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContentReadingHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content_type')) {
      context.handle(
        _contentTypeMeta,
        contentType.isAcceptableOrUnknown(
          data['content_type']!,
          _contentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_contentTypeMeta);
    }
    if (data.containsKey('content_id')) {
      context.handle(
        _contentIdMeta,
        contentId.isAcceptableOrUnknown(data['content_id']!, _contentIdMeta),
      );
    } else if (isInserting) {
      context.missing(_contentIdMeta);
    }
    if (data.containsKey('title_snapshot')) {
      context.handle(
        _titleSnapshotMeta,
        titleSnapshot.isAcceptableOrUnknown(
          data['title_snapshot']!,
          _titleSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('displayed_at')) {
      context.handle(
        _displayedAtMeta,
        displayedAt.isAcceptableOrUnknown(
          data['displayed_at']!,
          _displayedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContentReadingHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentReadingHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      contentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content_type'],
      )!,
      contentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}content_id'],
      )!,
      titleSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title_snapshot'],
      )!,
      displayedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}displayed_at'],
      )!,
    );
  }

  @override
  $ContentReadingHistoryTable createAlias(String alias) {
    return $ContentReadingHistoryTable(attachedDatabase, alias);
  }
}

class ContentReadingHistoryData extends DataClass
    implements Insertable<ContentReadingHistoryData> {
  final int id;
  final String contentType;
  final int contentId;
  final String titleSnapshot;
  final DateTime displayedAt;
  const ContentReadingHistoryData({
    required this.id,
    required this.contentType,
    required this.contentId,
    required this.titleSnapshot,
    required this.displayedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content_type'] = Variable<String>(contentType);
    map['content_id'] = Variable<int>(contentId);
    map['title_snapshot'] = Variable<String>(titleSnapshot);
    map['displayed_at'] = Variable<DateTime>(displayedAt);
    return map;
  }

  ContentReadingHistoryCompanion toCompanion(bool nullToAbsent) {
    return ContentReadingHistoryCompanion(
      id: Value(id),
      contentType: Value(contentType),
      contentId: Value(contentId),
      titleSnapshot: Value(titleSnapshot),
      displayedAt: Value(displayedAt),
    );
  }

  factory ContentReadingHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentReadingHistoryData(
      id: serializer.fromJson<int>(json['id']),
      contentType: serializer.fromJson<String>(json['contentType']),
      contentId: serializer.fromJson<int>(json['contentId']),
      titleSnapshot: serializer.fromJson<String>(json['titleSnapshot']),
      displayedAt: serializer.fromJson<DateTime>(json['displayedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'contentType': serializer.toJson<String>(contentType),
      'contentId': serializer.toJson<int>(contentId),
      'titleSnapshot': serializer.toJson<String>(titleSnapshot),
      'displayedAt': serializer.toJson<DateTime>(displayedAt),
    };
  }

  ContentReadingHistoryData copyWith({
    int? id,
    String? contentType,
    int? contentId,
    String? titleSnapshot,
    DateTime? displayedAt,
  }) => ContentReadingHistoryData(
    id: id ?? this.id,
    contentType: contentType ?? this.contentType,
    contentId: contentId ?? this.contentId,
    titleSnapshot: titleSnapshot ?? this.titleSnapshot,
    displayedAt: displayedAt ?? this.displayedAt,
  );
  ContentReadingHistoryData copyWithCompanion(
    ContentReadingHistoryCompanion data,
  ) {
    return ContentReadingHistoryData(
      id: data.id.present ? data.id.value : this.id,
      contentType: data.contentType.present
          ? data.contentType.value
          : this.contentType,
      contentId: data.contentId.present ? data.contentId.value : this.contentId,
      titleSnapshot: data.titleSnapshot.present
          ? data.titleSnapshot.value
          : this.titleSnapshot,
      displayedAt: data.displayedAt.present
          ? data.displayedAt.value
          : this.displayedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentReadingHistoryData(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentId: $contentId, ')
          ..write('titleSnapshot: $titleSnapshot, ')
          ..write('displayedAt: $displayedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, contentType, contentId, titleSnapshot, displayedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentReadingHistoryData &&
          other.id == this.id &&
          other.contentType == this.contentType &&
          other.contentId == this.contentId &&
          other.titleSnapshot == this.titleSnapshot &&
          other.displayedAt == this.displayedAt);
}

class ContentReadingHistoryCompanion
    extends UpdateCompanion<ContentReadingHistoryData> {
  final Value<int> id;
  final Value<String> contentType;
  final Value<int> contentId;
  final Value<String> titleSnapshot;
  final Value<DateTime> displayedAt;
  const ContentReadingHistoryCompanion({
    this.id = const Value.absent(),
    this.contentType = const Value.absent(),
    this.contentId = const Value.absent(),
    this.titleSnapshot = const Value.absent(),
    this.displayedAt = const Value.absent(),
  });
  ContentReadingHistoryCompanion.insert({
    this.id = const Value.absent(),
    required String contentType,
    required int contentId,
    this.titleSnapshot = const Value.absent(),
    this.displayedAt = const Value.absent(),
  }) : contentType = Value(contentType),
       contentId = Value(contentId);
  static Insertable<ContentReadingHistoryData> custom({
    Expression<int>? id,
    Expression<String>? contentType,
    Expression<int>? contentId,
    Expression<String>? titleSnapshot,
    Expression<DateTime>? displayedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (contentType != null) 'content_type': contentType,
      if (contentId != null) 'content_id': contentId,
      if (titleSnapshot != null) 'title_snapshot': titleSnapshot,
      if (displayedAt != null) 'displayed_at': displayedAt,
    });
  }

  ContentReadingHistoryCompanion copyWith({
    Value<int>? id,
    Value<String>? contentType,
    Value<int>? contentId,
    Value<String>? titleSnapshot,
    Value<DateTime>? displayedAt,
  }) {
    return ContentReadingHistoryCompanion(
      id: id ?? this.id,
      contentType: contentType ?? this.contentType,
      contentId: contentId ?? this.contentId,
      titleSnapshot: titleSnapshot ?? this.titleSnapshot,
      displayedAt: displayedAt ?? this.displayedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (contentType.present) {
      map['content_type'] = Variable<String>(contentType.value);
    }
    if (contentId.present) {
      map['content_id'] = Variable<int>(contentId.value);
    }
    if (titleSnapshot.present) {
      map['title_snapshot'] = Variable<String>(titleSnapshot.value);
    }
    if (displayedAt.present) {
      map['displayed_at'] = Variable<DateTime>(displayedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentReadingHistoryCompanion(')
          ..write('id: $id, ')
          ..write('contentType: $contentType, ')
          ..write('contentId: $contentId, ')
          ..write('titleSnapshot: $titleSnapshot, ')
          ..write('displayedAt: $displayedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LicensesTable licenses = $LicensesTable(this);
  late final $SourcesTable sources = $SourcesTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $AuthorsTable authors = $AuthorsTable(this);
  late final $QuotesTable quotes = $QuotesTable(this);
  late final $QuoteCategoriesTable quoteCategories = $QuoteCategoriesTable(
    this,
  );
  late final $FavoritesTable favorites = $FavoritesTable(this);
  late final $QuoteHistoryTable quoteHistory = $QuoteHistoryTable(this);
  late final $ContentFavoritesTable contentFavorites = $ContentFavoritesTable(
    this,
  );
  late final $ContentReadingHistoryTable contentReadingHistory =
      $ContentReadingHistoryTable(this);
  late final Index idxQuotesOriginalLanguage = Index(
    'idx_quotes_original_language',
    'CREATE INDEX idx_quotes_original_language ON quotes (original_language)',
  );
  late final Index idxQuotesCategoryId = Index(
    'idx_quotes_category_id',
    'CREATE INDEX idx_quotes_category_id ON quotes (category_id)',
  );
  late final Index idxQuotesAuthorId = Index(
    'idx_quotes_author_id',
    'CREATE INDEX idx_quotes_author_id ON quotes (author_id)',
  );
  late final Index idxQuotesOrigin = Index(
    'idx_quotes_origin',
    'CREATE INDEX idx_quotes_origin ON quotes (origin)',
  );
  late final Index idxQuotesAttributionStatus = Index(
    'idx_quotes_attribution_status',
    'CREATE INDEX idx_quotes_attribution_status ON quotes (attribution_status)',
  );
  late final Index idxQuoteCategoriesQuoteId = Index(
    'idx_quote_categories_quote_id',
    'CREATE INDEX idx_quote_categories_quote_id ON quote_categories (quote_id)',
  );
  late final Index idxQuoteCategoriesCategoryId = Index(
    'idx_quote_categories_category_id',
    'CREATE INDEX idx_quote_categories_category_id ON quote_categories (category_id)',
  );
  late final Index idxFavoritesCreatedAt = Index(
    'idx_favorites_created_at',
    'CREATE INDEX idx_favorites_created_at ON favorites (created_at)',
  );
  late final Index idxQuoteHistoryQuoteId = Index(
    'idx_quote_history_quote_id',
    'CREATE INDEX idx_quote_history_quote_id ON quote_history (quote_id)',
  );
  late final Index idxQuoteHistoryDisplayedAt = Index(
    'idx_quote_history_displayed_at',
    'CREATE INDEX idx_quote_history_displayed_at ON quote_history (displayed_at)',
  );
  late final Index idxContentFavoritesType = Index(
    'idx_content_favorites_type',
    'CREATE INDEX idx_content_favorites_type ON content_favorites (content_type)',
  );
  late final Index idxContentFavoritesCreatedAt = Index(
    'idx_content_favorites_created_at',
    'CREATE INDEX idx_content_favorites_created_at ON content_favorites (created_at)',
  );
  late final Index idxContentHistoryTypeId = Index(
    'idx_content_history_type_id',
    'CREATE INDEX idx_content_history_type_id ON content_reading_history (content_type, content_id)',
  );
  late final Index idxContentHistoryDisplayedAt = Index(
    'idx_content_history_displayed_at',
    'CREATE INDEX idx_content_history_displayed_at ON content_reading_history (displayed_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    licenses,
    sources,
    categories,
    authors,
    quotes,
    quoteCategories,
    favorites,
    quoteHistory,
    contentFavorites,
    contentReadingHistory,
    idxQuotesOriginalLanguage,
    idxQuotesCategoryId,
    idxQuotesAuthorId,
    idxQuotesOrigin,
    idxQuotesAttributionStatus,
    idxQuoteCategoriesQuoteId,
    idxQuoteCategoriesCategoryId,
    idxFavoritesCreatedAt,
    idxQuoteHistoryQuoteId,
    idxQuoteHistoryDisplayedAt,
    idxContentFavoritesType,
    idxContentFavoritesCreatedAt,
    idxContentHistoryTypeId,
    idxContentHistoryDisplayedAt,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'quotes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('quote_categories', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('quote_categories', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'quotes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('favorites', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'quotes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('quote_history', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$LicensesTableCreateCompanionBuilder =
    LicensesCompanion Function({
      Value<int> id,
      required String code,
      required String name,
      Value<String?> url,
      Value<bool> allowsRedistribution,
      Value<bool> requiresAttribution,
    });
typedef $$LicensesTableUpdateCompanionBuilder =
    LicensesCompanion Function({
      Value<int> id,
      Value<String> code,
      Value<String> name,
      Value<String?> url,
      Value<bool> allowsRedistribution,
      Value<bool> requiresAttribution,
    });

final class $$LicensesTableReferences
    extends BaseReferences<_$AppDatabase, $LicensesTable, License> {
  $$LicensesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SourcesTable, List<Source>> _sourcesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sources,
    aliasName: $_aliasNameGenerator(db.licenses.id, db.sources.licenseId),
  );

  $$SourcesTableProcessedTableManager get sourcesRefs {
    final manager = $$SourcesTableTableManager(
      $_db,
      $_db.sources,
    ).filter((f) => f.licenseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sourcesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuotesTable, List<Quote>> _quotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.quotes,
    aliasName: $_aliasNameGenerator(db.licenses.id, db.quotes.licenseId),
  );

  $$QuotesTableProcessedTableManager get quotesRefs {
    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.licenseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LicensesTableFilterComposer
    extends Composer<_$AppDatabase, $LicensesTable> {
  $$LicensesTableFilterComposer({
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

  Expression<bool> sourcesRefs(
    Expression<bool> Function($$SourcesTableFilterComposer f) f,
  ) {
    final $$SourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.licenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableFilterComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quotesRefs(
    Expression<bool> Function($$QuotesTableFilterComposer f) f,
  ) {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.licenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LicensesTableOrderingComposer
    extends Composer<_$AppDatabase, $LicensesTable> {
  $$LicensesTableOrderingComposer({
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
}

class $$LicensesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LicensesTable> {
  $$LicensesTableAnnotationComposer({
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

  Expression<T> sourcesRefs<T extends Object>(
    Expression<T> Function($$SourcesTableAnnotationComposer a) f,
  ) {
    final $$SourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.licenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> quotesRefs<T extends Object>(
    Expression<T> Function($$QuotesTableAnnotationComposer a) f,
  ) {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.licenseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LicensesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LicensesTable,
          License,
          $$LicensesTableFilterComposer,
          $$LicensesTableOrderingComposer,
          $$LicensesTableAnnotationComposer,
          $$LicensesTableCreateCompanionBuilder,
          $$LicensesTableUpdateCompanionBuilder,
          (License, $$LicensesTableReferences),
          License,
          PrefetchHooks Function({bool sourcesRefs, bool quotesRefs})
        > {
  $$LicensesTableTableManager(_$AppDatabase db, $LicensesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LicensesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LicensesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LicensesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> url = const Value.absent(),
                Value<bool> allowsRedistribution = const Value.absent(),
                Value<bool> requiresAttribution = const Value.absent(),
              }) => LicensesCompanion(
                id: id,
                code: code,
                name: name,
                url: url,
                allowsRedistribution: allowsRedistribution,
                requiresAttribution: requiresAttribution,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String code,
                required String name,
                Value<String?> url = const Value.absent(),
                Value<bool> allowsRedistribution = const Value.absent(),
                Value<bool> requiresAttribution = const Value.absent(),
              }) => LicensesCompanion.insert(
                id: id,
                code: code,
                name: name,
                url: url,
                allowsRedistribution: allowsRedistribution,
                requiresAttribution: requiresAttribution,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LicensesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourcesRefs = false, quotesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (sourcesRefs) db.sources,
                if (quotesRefs) db.quotes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (sourcesRefs)
                    await $_getPrefetchedData<License, $LicensesTable, Source>(
                      currentTable: table,
                      referencedTable: $$LicensesTableReferences
                          ._sourcesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LicensesTableReferences(db, table, p0).sourcesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.licenseId == item.id),
                      typedResults: items,
                    ),
                  if (quotesRefs)
                    await $_getPrefetchedData<License, $LicensesTable, Quote>(
                      currentTable: table,
                      referencedTable: $$LicensesTableReferences
                          ._quotesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$LicensesTableReferences(db, table, p0).quotesRefs,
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

typedef $$LicensesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LicensesTable,
      License,
      $$LicensesTableFilterComposer,
      $$LicensesTableOrderingComposer,
      $$LicensesTableAnnotationComposer,
      $$LicensesTableCreateCompanionBuilder,
      $$LicensesTableUpdateCompanionBuilder,
      (License, $$LicensesTableReferences),
      License,
      PrefetchHooks Function({bool sourcesRefs, bool quotesRefs})
    >;
typedef $$SourcesTableCreateCompanionBuilder =
    SourcesCompanion Function({
      Value<int> id,
      required String sourceName,
      Value<String?> sourceNameAr,
      Value<String?> sourceUrl,
      Value<String?> bibliographicReference,
      required int licenseId,
    });
typedef $$SourcesTableUpdateCompanionBuilder =
    SourcesCompanion Function({
      Value<int> id,
      Value<String> sourceName,
      Value<String?> sourceNameAr,
      Value<String?> sourceUrl,
      Value<String?> bibliographicReference,
      Value<int> licenseId,
    });

final class $$SourcesTableReferences
    extends BaseReferences<_$AppDatabase, $SourcesTable, Source> {
  $$SourcesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LicensesTable _licenseIdTable(_$AppDatabase db) => db.licenses
      .createAlias($_aliasNameGenerator(db.sources.licenseId, db.licenses.id));

  $$LicensesTableProcessedTableManager get licenseId {
    final $_column = $_itemColumn<int>('license_id')!;

    final manager = $$LicensesTableTableManager(
      $_db,
      $_db.licenses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_licenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuotesTable, List<Quote>> _quotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.quotes,
    aliasName: $_aliasNameGenerator(db.sources.id, db.quotes.sourceId),
  );

  $$QuotesTableProcessedTableManager get quotesRefs {
    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.sourceId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SourcesTableFilterComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableFilterComposer({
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

  ColumnFilters<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceNameAr => $composableBuilder(
    column: $table.sourceNameAr,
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

  $$LicensesTableFilterComposer get licenseId {
    final $$LicensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.licenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LicensesTableFilterComposer(
            $db: $db,
            $table: $db.licenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> quotesRefs(
    Expression<bool> Function($$QuotesTableFilterComposer f) f,
  ) {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourcesTableOrderingComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableOrderingComposer({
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

  ColumnOrderings<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceNameAr => $composableBuilder(
    column: $table.sourceNameAr,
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

  $$LicensesTableOrderingComposer get licenseId {
    final $$LicensesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.licenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LicensesTableOrderingComposer(
            $db: $db,
            $table: $db.licenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SourcesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SourcesTable> {
  $$SourcesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourceName => $composableBuilder(
    column: $table.sourceName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceNameAr => $composableBuilder(
    column: $table.sourceNameAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceUrl =>
      $composableBuilder(column: $table.sourceUrl, builder: (column) => column);

  GeneratedColumn<String> get bibliographicReference => $composableBuilder(
    column: $table.bibliographicReference,
    builder: (column) => column,
  );

  $$LicensesTableAnnotationComposer get licenseId {
    final $$LicensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.licenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LicensesTableAnnotationComposer(
            $db: $db,
            $table: $db.licenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> quotesRefs<T extends Object>(
    Expression<T> Function($$QuotesTableAnnotationComposer a) f,
  ) {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.sourceId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourcesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SourcesTable,
          Source,
          $$SourcesTableFilterComposer,
          $$SourcesTableOrderingComposer,
          $$SourcesTableAnnotationComposer,
          $$SourcesTableCreateCompanionBuilder,
          $$SourcesTableUpdateCompanionBuilder,
          (Source, $$SourcesTableReferences),
          Source,
          PrefetchHooks Function({bool licenseId, bool quotesRefs})
        > {
  $$SourcesTableTableManager(_$AppDatabase db, $SourcesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourcesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourcesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourcesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> sourceName = const Value.absent(),
                Value<String?> sourceNameAr = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> bibliographicReference = const Value.absent(),
                Value<int> licenseId = const Value.absent(),
              }) => SourcesCompanion(
                id: id,
                sourceName: sourceName,
                sourceNameAr: sourceNameAr,
                sourceUrl: sourceUrl,
                bibliographicReference: bibliographicReference,
                licenseId: licenseId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String sourceName,
                Value<String?> sourceNameAr = const Value.absent(),
                Value<String?> sourceUrl = const Value.absent(),
                Value<String?> bibliographicReference = const Value.absent(),
                required int licenseId,
              }) => SourcesCompanion.insert(
                id: id,
                sourceName: sourceName,
                sourceNameAr: sourceNameAr,
                sourceUrl: sourceUrl,
                bibliographicReference: bibliographicReference,
                licenseId: licenseId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SourcesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({licenseId = false, quotesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (quotesRefs) db.quotes],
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
                                referencedTable: $$SourcesTableReferences
                                    ._licenseIdTable(db),
                                referencedColumn: $$SourcesTableReferences
                                    ._licenseIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (quotesRefs)
                    await $_getPrefetchedData<Source, $SourcesTable, Quote>(
                      currentTable: table,
                      referencedTable: $$SourcesTableReferences
                          ._quotesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SourcesTableReferences(db, table, p0).quotesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sourceId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SourcesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SourcesTable,
      Source,
      $$SourcesTableFilterComposer,
      $$SourcesTableOrderingComposer,
      $$SourcesTableAnnotationComposer,
      $$SourcesTableCreateCompanionBuilder,
      $$SourcesTableUpdateCompanionBuilder,
      (Source, $$SourcesTableReferences),
      Source,
      PrefetchHooks Function({bool licenseId, bool quotesRefs})
    >;
typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      required String slug,
      required String nameAr,
      required String nameEn,
      Value<String?> nameHi,
      Value<String?> descriptionAr,
      Value<String?> descriptionEn,
      Value<String?> descriptionHi,
      required String icon,
      Value<int?> parentId,
      Value<bool> isActive,
      Value<int> sortOrder,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      Value<String> slug,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String?> nameHi,
      Value<String?> descriptionAr,
      Value<String?> descriptionEn,
      Value<String?> descriptionHi,
      Value<String> icon,
      Value<int?> parentId,
      Value<bool> isActive,
      Value<int> sortOrder,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$QuotesTable, List<Quote>> _quotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.quotes,
    aliasName: $_aliasNameGenerator(db.categories.id, db.quotes.categoryId),
  );

  $$QuotesTableProcessedTableManager get quotesRefs {
    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuoteCategoriesTable, List<QuoteCategory>>
  _quoteCategoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.quoteCategories,
    aliasName: $_aliasNameGenerator(
      db.categories.id,
      db.quoteCategories.categoryId,
    ),
  );

  $$QuoteCategoriesTableProcessedTableManager get quoteCategoriesRefs {
    final manager = $$QuoteCategoriesTableTableManager(
      $_db,
      $_db.quoteCategories,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quoteCategoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<String> get nameHi => $composableBuilder(
    column: $table.nameHi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionAr => $composableBuilder(
    column: $table.descriptionAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descriptionHi => $composableBuilder(
    column: $table.descriptionHi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> quotesRefs(
    Expression<bool> Function($$QuotesTableFilterComposer f) f,
  ) {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quoteCategoriesRefs(
    Expression<bool> Function($$QuoteCategoriesTableFilterComposer f) f,
  ) {
    final $$QuoteCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quoteCategories,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuoteCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.quoteCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get nameHi => $composableBuilder(
    column: $table.nameHi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionAr => $composableBuilder(
    column: $table.descriptionAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionHi => $composableBuilder(
    column: $table.descriptionHi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icon => $composableBuilder(
    column: $table.icon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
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

  GeneratedColumn<String> get nameHi =>
      $composableBuilder(column: $table.nameHi, builder: (column) => column);

  GeneratedColumn<String> get descriptionAr => $composableBuilder(
    column: $table.descriptionAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionEn => $composableBuilder(
    column: $table.descriptionEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get descriptionHi => $composableBuilder(
    column: $table.descriptionHi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get icon =>
      $composableBuilder(column: $table.icon, builder: (column) => column);

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> quotesRefs<T extends Object>(
    Expression<T> Function($$QuotesTableAnnotationComposer a) f,
  ) {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> quoteCategoriesRefs<T extends Object>(
    Expression<T> Function($$QuoteCategoriesTableAnnotationComposer a) f,
  ) {
    final $$QuoteCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quoteCategories,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuoteCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.quoteCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({bool quotesRefs, bool quoteCategoriesRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> slug = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String?> nameHi = const Value.absent(),
                Value<String?> descriptionAr = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> descriptionHi = const Value.absent(),
                Value<String> icon = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                nameHi: nameHi,
                descriptionAr: descriptionAr,
                descriptionEn: descriptionEn,
                descriptionHi: descriptionHi,
                icon: icon,
                parentId: parentId,
                isActive: isActive,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String slug,
                required String nameAr,
                required String nameEn,
                Value<String?> nameHi = const Value.absent(),
                Value<String?> descriptionAr = const Value.absent(),
                Value<String?> descriptionEn = const Value.absent(),
                Value<String?> descriptionHi = const Value.absent(),
                required String icon,
                Value<int?> parentId = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                slug: slug,
                nameAr: nameAr,
                nameEn: nameEn,
                nameHi: nameHi,
                descriptionAr: descriptionAr,
                descriptionEn: descriptionEn,
                descriptionHi: descriptionHi,
                icon: icon,
                parentId: parentId,
                isActive: isActive,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({quotesRefs = false, quoteCategoriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (quotesRefs) db.quotes,
                    if (quoteCategoriesRefs) db.quoteCategories,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (quotesRefs)
                        await $_getPrefetchedData<
                          Category,
                          $CategoriesTable,
                          Quote
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._quotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).quotesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quoteCategoriesRefs)
                        await $_getPrefetchedData<
                          Category,
                          $CategoriesTable,
                          QuoteCategory
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._quoteCategoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).quoteCategoriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoryId == item.id,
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

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({bool quotesRefs, bool quoteCategoriesRefs})
    >;
typedef $$AuthorsTableCreateCompanionBuilder =
    AuthorsCompanion Function({
      Value<int> id,
      required String nameAr,
      required String nameEn,
      Value<String?> nameHi,
      Value<String?> nationality,
      Value<String?> biographyAr,
      Value<String?> biographyEn,
      Value<String?> sourceReference,
    });
typedef $$AuthorsTableUpdateCompanionBuilder =
    AuthorsCompanion Function({
      Value<int> id,
      Value<String> nameAr,
      Value<String> nameEn,
      Value<String?> nameHi,
      Value<String?> nationality,
      Value<String?> biographyAr,
      Value<String?> biographyEn,
      Value<String?> sourceReference,
    });

final class $$AuthorsTableReferences
    extends BaseReferences<_$AppDatabase, $AuthorsTable, Author> {
  $$AuthorsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$QuotesTable, List<Quote>> _quotesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.quotes,
    aliasName: $_aliasNameGenerator(db.authors.id, db.quotes.authorId),
  );

  $$QuotesTableProcessedTableManager get quotesRefs {
    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.authorId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AuthorsTableFilterComposer
    extends Composer<_$AppDatabase, $AuthorsTable> {
  $$AuthorsTableFilterComposer({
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

  ColumnFilters<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameHi => $composableBuilder(
    column: $table.nameHi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biographyAr => $composableBuilder(
    column: $table.biographyAr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get biographyEn => $composableBuilder(
    column: $table.biographyEn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceReference => $composableBuilder(
    column: $table.sourceReference,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> quotesRefs(
    Expression<bool> Function($$QuotesTableFilterComposer f) f,
  ) {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.authorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AuthorsTableOrderingComposer
    extends Composer<_$AppDatabase, $AuthorsTable> {
  $$AuthorsTableOrderingComposer({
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

  ColumnOrderings<String> get nameAr => $composableBuilder(
    column: $table.nameAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameEn => $composableBuilder(
    column: $table.nameEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameHi => $composableBuilder(
    column: $table.nameHi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biographyAr => $composableBuilder(
    column: $table.biographyAr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get biographyEn => $composableBuilder(
    column: $table.biographyEn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceReference => $composableBuilder(
    column: $table.sourceReference,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuthorsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuthorsTable> {
  $$AuthorsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameAr =>
      $composableBuilder(column: $table.nameAr, builder: (column) => column);

  GeneratedColumn<String> get nameEn =>
      $composableBuilder(column: $table.nameEn, builder: (column) => column);

  GeneratedColumn<String> get nameHi =>
      $composableBuilder(column: $table.nameHi, builder: (column) => column);

  GeneratedColumn<String> get nationality => $composableBuilder(
    column: $table.nationality,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biographyAr => $composableBuilder(
    column: $table.biographyAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get biographyEn => $composableBuilder(
    column: $table.biographyEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceReference => $composableBuilder(
    column: $table.sourceReference,
    builder: (column) => column,
  );

  Expression<T> quotesRefs<T extends Object>(
    Expression<T> Function($$QuotesTableAnnotationComposer a) f,
  ) {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.authorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AuthorsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuthorsTable,
          Author,
          $$AuthorsTableFilterComposer,
          $$AuthorsTableOrderingComposer,
          $$AuthorsTableAnnotationComposer,
          $$AuthorsTableCreateCompanionBuilder,
          $$AuthorsTableUpdateCompanionBuilder,
          (Author, $$AuthorsTableReferences),
          Author,
          PrefetchHooks Function({bool quotesRefs})
        > {
  $$AuthorsTableTableManager(_$AppDatabase db, $AuthorsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuthorsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuthorsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuthorsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameAr = const Value.absent(),
                Value<String> nameEn = const Value.absent(),
                Value<String?> nameHi = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<String?> biographyAr = const Value.absent(),
                Value<String?> biographyEn = const Value.absent(),
                Value<String?> sourceReference = const Value.absent(),
              }) => AuthorsCompanion(
                id: id,
                nameAr: nameAr,
                nameEn: nameEn,
                nameHi: nameHi,
                nationality: nationality,
                biographyAr: biographyAr,
                biographyEn: biographyEn,
                sourceReference: sourceReference,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameAr,
                required String nameEn,
                Value<String?> nameHi = const Value.absent(),
                Value<String?> nationality = const Value.absent(),
                Value<String?> biographyAr = const Value.absent(),
                Value<String?> biographyEn = const Value.absent(),
                Value<String?> sourceReference = const Value.absent(),
              }) => AuthorsCompanion.insert(
                id: id,
                nameAr: nameAr,
                nameEn: nameEn,
                nameHi: nameHi,
                nationality: nationality,
                biographyAr: biographyAr,
                biographyEn: biographyEn,
                sourceReference: sourceReference,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AuthorsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quotesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (quotesRefs) db.quotes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (quotesRefs)
                    await $_getPrefetchedData<Author, $AuthorsTable, Quote>(
                      currentTable: table,
                      referencedTable: $$AuthorsTableReferences
                          ._quotesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AuthorsTableReferences(db, table, p0).quotesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.authorId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AuthorsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuthorsTable,
      Author,
      $$AuthorsTableFilterComposer,
      $$AuthorsTableOrderingComposer,
      $$AuthorsTableAnnotationComposer,
      $$AuthorsTableCreateCompanionBuilder,
      $$AuthorsTableUpdateCompanionBuilder,
      (Author, $$AuthorsTableReferences),
      Author,
      PrefetchHooks Function({bool quotesRefs})
    >;
typedef $$QuotesTableCreateCompanionBuilder =
    QuotesCompanion Function({
      Value<int> id,
      required String originalText,
      required String originalLanguage,
      Value<String?> arabicTranslation,
      Value<String?> englishTranslation,
      Value<String?> hindiText,
      Value<String> translationStatus,
      Value<String?> translatorAttribution,
      required int authorId,
      required int categoryId,
      Value<int?> sourceId,
      Value<String> attributionStatus,
      required int licenseId,
      Value<String> originalWorkRights,
      Value<String> translationRights,
      Value<String> licenseEvidence,
      Value<String> origin,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
      Value<String> searchTextHi,
      Value<DateTime> createdAt,
    });
typedef $$QuotesTableUpdateCompanionBuilder =
    QuotesCompanion Function({
      Value<int> id,
      Value<String> originalText,
      Value<String> originalLanguage,
      Value<String?> arabicTranslation,
      Value<String?> englishTranslation,
      Value<String?> hindiText,
      Value<String> translationStatus,
      Value<String?> translatorAttribution,
      Value<int> authorId,
      Value<int> categoryId,
      Value<int?> sourceId,
      Value<String> attributionStatus,
      Value<int> licenseId,
      Value<String> originalWorkRights,
      Value<String> translationRights,
      Value<String> licenseEvidence,
      Value<String> origin,
      Value<String> searchTextAr,
      Value<String> searchTextEn,
      Value<String> searchTextHi,
      Value<DateTime> createdAt,
    });

final class $$QuotesTableReferences
    extends BaseReferences<_$AppDatabase, $QuotesTable, Quote> {
  $$QuotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $AuthorsTable _authorIdTable(_$AppDatabase db) => db.authors
      .createAlias($_aliasNameGenerator(db.quotes.authorId, db.authors.id));

  $$AuthorsTableProcessedTableManager get authorId {
    final $_column = $_itemColumn<int>('author_id')!;

    final manager = $$AuthorsTableTableManager(
      $_db,
      $_db.authors,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_authorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias(
        $_aliasNameGenerator(db.quotes.categoryId, db.categories.id),
      );

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SourcesTable _sourceIdTable(_$AppDatabase db) => db.sources
      .createAlias($_aliasNameGenerator(db.quotes.sourceId, db.sources.id));

  $$SourcesTableProcessedTableManager? get sourceId {
    final $_column = $_itemColumn<int>('source_id');
    if ($_column == null) return null;
    final manager = $$SourcesTableTableManager(
      $_db,
      $_db.sources,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LicensesTable _licenseIdTable(_$AppDatabase db) => db.licenses
      .createAlias($_aliasNameGenerator(db.quotes.licenseId, db.licenses.id));

  $$LicensesTableProcessedTableManager get licenseId {
    final $_column = $_itemColumn<int>('license_id')!;

    final manager = $$LicensesTableTableManager(
      $_db,
      $_db.licenses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_licenseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$QuoteCategoriesTable, List<QuoteCategory>>
  _quoteCategoriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.quoteCategories,
    aliasName: $_aliasNameGenerator(db.quotes.id, db.quoteCategories.quoteId),
  );

  $$QuoteCategoriesTableProcessedTableManager get quoteCategoriesRefs {
    final manager = $$QuoteCategoriesTableTableManager(
      $_db,
      $_db.quoteCategories,
    ).filter((f) => f.quoteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _quoteCategoriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FavoritesTable, List<Favorite>>
  _favoritesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.favorites,
    aliasName: $_aliasNameGenerator(db.quotes.id, db.favorites.quoteId),
  );

  $$FavoritesTableProcessedTableManager get favoritesRefs {
    final manager = $$FavoritesTableTableManager(
      $_db,
      $_db.favorites,
    ).filter((f) => f.quoteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_favoritesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$QuoteHistoryTable, List<QuoteHistoryData>>
  _quoteHistoryRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.quoteHistory,
    aliasName: $_aliasNameGenerator(db.quotes.id, db.quoteHistory.quoteId),
  );

  $$QuoteHistoryTableProcessedTableManager get quoteHistoryRefs {
    final manager = $$QuoteHistoryTableTableManager(
      $_db,
      $_db.quoteHistory,
    ).filter((f) => f.quoteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_quoteHistoryRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$QuotesTableFilterComposer
    extends Composer<_$AppDatabase, $QuotesTable> {
  $$QuotesTableFilterComposer({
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

  ColumnFilters<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get arabicTranslation => $composableBuilder(
    column: $table.arabicTranslation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get englishTranslation => $composableBuilder(
    column: $table.englishTranslation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hindiText => $composableBuilder(
    column: $table.hindiText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translatorAttribution => $composableBuilder(
    column: $table.translatorAttribution,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get attributionStatus => $composableBuilder(
    column: $table.attributionStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get originalWorkRights => $composableBuilder(
    column: $table.originalWorkRights,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get translationRights => $composableBuilder(
    column: $table.translationRights,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get licenseEvidence => $composableBuilder(
    column: $table.licenseEvidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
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

  ColumnFilters<String> get searchTextHi => $composableBuilder(
    column: $table.searchTextHi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$AuthorsTableFilterComposer get authorId {
    final $$AuthorsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.authorId,
      referencedTable: $db.authors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuthorsTableFilterComposer(
            $db: $db,
            $table: $db.authors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableFilterComposer get sourceId {
    final $$SourcesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableFilterComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LicensesTableFilterComposer get licenseId {
    final $$LicensesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.licenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LicensesTableFilterComposer(
            $db: $db,
            $table: $db.licenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> quoteCategoriesRefs(
    Expression<bool> Function($$QuoteCategoriesTableFilterComposer f) f,
  ) {
    final $$QuoteCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quoteCategories,
      getReferencedColumn: (t) => t.quoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuoteCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.quoteCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> favoritesRefs(
    Expression<bool> Function($$FavoritesTableFilterComposer f) f,
  ) {
    final $$FavoritesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorites,
      getReferencedColumn: (t) => t.quoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableFilterComposer(
            $db: $db,
            $table: $db.favorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> quoteHistoryRefs(
    Expression<bool> Function($$QuoteHistoryTableFilterComposer f) f,
  ) {
    final $$QuoteHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quoteHistory,
      getReferencedColumn: (t) => t.quoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuoteHistoryTableFilterComposer(
            $db: $db,
            $table: $db.quoteHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuotesTableOrderingComposer
    extends Composer<_$AppDatabase, $QuotesTable> {
  $$QuotesTableOrderingComposer({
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

  ColumnOrderings<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get arabicTranslation => $composableBuilder(
    column: $table.arabicTranslation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get englishTranslation => $composableBuilder(
    column: $table.englishTranslation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hindiText => $composableBuilder(
    column: $table.hindiText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translatorAttribution => $composableBuilder(
    column: $table.translatorAttribution,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attributionStatus => $composableBuilder(
    column: $table.attributionStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get originalWorkRights => $composableBuilder(
    column: $table.originalWorkRights,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get translationRights => $composableBuilder(
    column: $table.translationRights,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get licenseEvidence => $composableBuilder(
    column: $table.licenseEvidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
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

  ColumnOrderings<String> get searchTextHi => $composableBuilder(
    column: $table.searchTextHi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$AuthorsTableOrderingComposer get authorId {
    final $$AuthorsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.authorId,
      referencedTable: $db.authors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuthorsTableOrderingComposer(
            $db: $db,
            $table: $db.authors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableOrderingComposer get sourceId {
    final $$SourcesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableOrderingComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LicensesTableOrderingComposer get licenseId {
    final $$LicensesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.licenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LicensesTableOrderingComposer(
            $db: $db,
            $table: $db.licenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuotesTable> {
  $$QuotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get originalText => $composableBuilder(
    column: $table.originalText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalLanguage => $composableBuilder(
    column: $table.originalLanguage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get arabicTranslation => $composableBuilder(
    column: $table.arabicTranslation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get englishTranslation => $composableBuilder(
    column: $table.englishTranslation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get hindiText =>
      $composableBuilder(column: $table.hindiText, builder: (column) => column);

  GeneratedColumn<String> get translationStatus => $composableBuilder(
    column: $table.translationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translatorAttribution => $composableBuilder(
    column: $table.translatorAttribution,
    builder: (column) => column,
  );

  GeneratedColumn<String> get attributionStatus => $composableBuilder(
    column: $table.attributionStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get originalWorkRights => $composableBuilder(
    column: $table.originalWorkRights,
    builder: (column) => column,
  );

  GeneratedColumn<String> get translationRights => $composableBuilder(
    column: $table.translationRights,
    builder: (column) => column,
  );

  GeneratedColumn<String> get licenseEvidence => $composableBuilder(
    column: $table.licenseEvidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get searchTextAr => $composableBuilder(
    column: $table.searchTextAr,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextEn => $composableBuilder(
    column: $table.searchTextEn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchTextHi => $composableBuilder(
    column: $table.searchTextHi,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$AuthorsTableAnnotationComposer get authorId {
    final $$AuthorsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.authorId,
      referencedTable: $db.authors,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AuthorsTableAnnotationComposer(
            $db: $db,
            $table: $db.authors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SourcesTableAnnotationComposer get sourceId {
    final $$SourcesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceId,
      referencedTable: $db.sources,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourcesTableAnnotationComposer(
            $db: $db,
            $table: $db.sources,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LicensesTableAnnotationComposer get licenseId {
    final $$LicensesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.licenseId,
      referencedTable: $db.licenses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LicensesTableAnnotationComposer(
            $db: $db,
            $table: $db.licenses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> quoteCategoriesRefs<T extends Object>(
    Expression<T> Function($$QuoteCategoriesTableAnnotationComposer a) f,
  ) {
    final $$QuoteCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quoteCategories,
      getReferencedColumn: (t) => t.quoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuoteCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.quoteCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> favoritesRefs<T extends Object>(
    Expression<T> Function($$FavoritesTableAnnotationComposer a) f,
  ) {
    final $$FavoritesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.favorites,
      getReferencedColumn: (t) => t.quoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FavoritesTableAnnotationComposer(
            $db: $db,
            $table: $db.favorites,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> quoteHistoryRefs<T extends Object>(
    Expression<T> Function($$QuoteHistoryTableAnnotationComposer a) f,
  ) {
    final $$QuoteHistoryTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.quoteHistory,
      getReferencedColumn: (t) => t.quoteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuoteHistoryTableAnnotationComposer(
            $db: $db,
            $table: $db.quoteHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$QuotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuotesTable,
          Quote,
          $$QuotesTableFilterComposer,
          $$QuotesTableOrderingComposer,
          $$QuotesTableAnnotationComposer,
          $$QuotesTableCreateCompanionBuilder,
          $$QuotesTableUpdateCompanionBuilder,
          (Quote, $$QuotesTableReferences),
          Quote,
          PrefetchHooks Function({
            bool authorId,
            bool categoryId,
            bool sourceId,
            bool licenseId,
            bool quoteCategoriesRefs,
            bool favoritesRefs,
            bool quoteHistoryRefs,
          })
        > {
  $$QuotesTableTableManager(_$AppDatabase db, $QuotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> originalText = const Value.absent(),
                Value<String> originalLanguage = const Value.absent(),
                Value<String?> arabicTranslation = const Value.absent(),
                Value<String?> englishTranslation = const Value.absent(),
                Value<String?> hindiText = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                Value<String?> translatorAttribution = const Value.absent(),
                Value<int> authorId = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<int?> sourceId = const Value.absent(),
                Value<String> attributionStatus = const Value.absent(),
                Value<int> licenseId = const Value.absent(),
                Value<String> originalWorkRights = const Value.absent(),
                Value<String> translationRights = const Value.absent(),
                Value<String> licenseEvidence = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
                Value<String> searchTextHi = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => QuotesCompanion(
                id: id,
                originalText: originalText,
                originalLanguage: originalLanguage,
                arabicTranslation: arabicTranslation,
                englishTranslation: englishTranslation,
                hindiText: hindiText,
                translationStatus: translationStatus,
                translatorAttribution: translatorAttribution,
                authorId: authorId,
                categoryId: categoryId,
                sourceId: sourceId,
                attributionStatus: attributionStatus,
                licenseId: licenseId,
                originalWorkRights: originalWorkRights,
                translationRights: translationRights,
                licenseEvidence: licenseEvidence,
                origin: origin,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
                searchTextHi: searchTextHi,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String originalText,
                required String originalLanguage,
                Value<String?> arabicTranslation = const Value.absent(),
                Value<String?> englishTranslation = const Value.absent(),
                Value<String?> hindiText = const Value.absent(),
                Value<String> translationStatus = const Value.absent(),
                Value<String?> translatorAttribution = const Value.absent(),
                required int authorId,
                required int categoryId,
                Value<int?> sourceId = const Value.absent(),
                Value<String> attributionStatus = const Value.absent(),
                required int licenseId,
                Value<String> originalWorkRights = const Value.absent(),
                Value<String> translationRights = const Value.absent(),
                Value<String> licenseEvidence = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String> searchTextAr = const Value.absent(),
                Value<String> searchTextEn = const Value.absent(),
                Value<String> searchTextHi = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => QuotesCompanion.insert(
                id: id,
                originalText: originalText,
                originalLanguage: originalLanguage,
                arabicTranslation: arabicTranslation,
                englishTranslation: englishTranslation,
                hindiText: hindiText,
                translationStatus: translationStatus,
                translatorAttribution: translatorAttribution,
                authorId: authorId,
                categoryId: categoryId,
                sourceId: sourceId,
                attributionStatus: attributionStatus,
                licenseId: licenseId,
                originalWorkRights: originalWorkRights,
                translationRights: translationRights,
                licenseEvidence: licenseEvidence,
                origin: origin,
                searchTextAr: searchTextAr,
                searchTextEn: searchTextEn,
                searchTextHi: searchTextHi,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$QuotesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                authorId = false,
                categoryId = false,
                sourceId = false,
                licenseId = false,
                quoteCategoriesRefs = false,
                favoritesRefs = false,
                quoteHistoryRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (quoteCategoriesRefs) db.quoteCategories,
                    if (favoritesRefs) db.favorites,
                    if (quoteHistoryRefs) db.quoteHistory,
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
                        if (authorId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.authorId,
                                    referencedTable: $$QuotesTableReferences
                                        ._authorIdTable(db),
                                    referencedColumn: $$QuotesTableReferences
                                        ._authorIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (categoryId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoryId,
                                    referencedTable: $$QuotesTableReferences
                                        ._categoryIdTable(db),
                                    referencedColumn: $$QuotesTableReferences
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
                                    referencedTable: $$QuotesTableReferences
                                        ._sourceIdTable(db),
                                    referencedColumn: $$QuotesTableReferences
                                        ._sourceIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (licenseId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.licenseId,
                                    referencedTable: $$QuotesTableReferences
                                        ._licenseIdTable(db),
                                    referencedColumn: $$QuotesTableReferences
                                        ._licenseIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (quoteCategoriesRefs)
                        await $_getPrefetchedData<
                          Quote,
                          $QuotesTable,
                          QuoteCategory
                        >(
                          currentTable: table,
                          referencedTable: $$QuotesTableReferences
                              ._quoteCategoriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuotesTableReferences(
                                db,
                                table,
                                p0,
                              ).quoteCategoriesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.quoteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (favoritesRefs)
                        await $_getPrefetchedData<
                          Quote,
                          $QuotesTable,
                          Favorite
                        >(
                          currentTable: table,
                          referencedTable: $$QuotesTableReferences
                              ._favoritesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuotesTableReferences(
                                db,
                                table,
                                p0,
                              ).favoritesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.quoteId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (quoteHistoryRefs)
                        await $_getPrefetchedData<
                          Quote,
                          $QuotesTable,
                          QuoteHistoryData
                        >(
                          currentTable: table,
                          referencedTable: $$QuotesTableReferences
                              ._quoteHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$QuotesTableReferences(
                                db,
                                table,
                                p0,
                              ).quoteHistoryRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.quoteId == item.id,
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

typedef $$QuotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuotesTable,
      Quote,
      $$QuotesTableFilterComposer,
      $$QuotesTableOrderingComposer,
      $$QuotesTableAnnotationComposer,
      $$QuotesTableCreateCompanionBuilder,
      $$QuotesTableUpdateCompanionBuilder,
      (Quote, $$QuotesTableReferences),
      Quote,
      PrefetchHooks Function({
        bool authorId,
        bool categoryId,
        bool sourceId,
        bool licenseId,
        bool quoteCategoriesRefs,
        bool favoritesRefs,
        bool quoteHistoryRefs,
      })
    >;
typedef $$QuoteCategoriesTableCreateCompanionBuilder =
    QuoteCategoriesCompanion Function({
      Value<int> id,
      required int quoteId,
      required int categoryId,
      Value<double> confidence,
      Value<String> assignmentMethod,
      Value<String> reviewStatus,
    });
typedef $$QuoteCategoriesTableUpdateCompanionBuilder =
    QuoteCategoriesCompanion Function({
      Value<int> id,
      Value<int> quoteId,
      Value<int> categoryId,
      Value<double> confidence,
      Value<String> assignmentMethod,
      Value<String> reviewStatus,
    });

final class $$QuoteCategoriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $QuoteCategoriesTable, QuoteCategory> {
  $$QuoteCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $QuotesTable _quoteIdTable(_$AppDatabase db) => db.quotes.createAlias(
    $_aliasNameGenerator(db.quoteCategories.quoteId, db.quotes.id),
  );

  $$QuotesTableProcessedTableManager get quoteId {
    final $_column = $_itemColumn<int>('quote_id')!;

    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_quoteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias(
        $_aliasNameGenerator(db.quoteCategories.categoryId, db.categories.id),
      );

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuoteCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $QuoteCategoriesTable> {
  $$QuoteCategoriesTableFilterComposer({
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

  ColumnFilters<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get assignmentMethod => $composableBuilder(
    column: $table.assignmentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnFilters(column),
  );

  $$QuotesTableFilterComposer get quoteId {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuoteCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $QuoteCategoriesTable> {
  $$QuoteCategoriesTableOrderingComposer({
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

  ColumnOrderings<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get assignmentMethod => $composableBuilder(
    column: $table.assignmentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuotesTableOrderingComposer get quoteId {
    final $$QuotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableOrderingComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuoteCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuoteCategoriesTable> {
  $$QuoteCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get assignmentMethod => $composableBuilder(
    column: $table.assignmentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reviewStatus => $composableBuilder(
    column: $table.reviewStatus,
    builder: (column) => column,
  );

  $$QuotesTableAnnotationComposer get quoteId {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuoteCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuoteCategoriesTable,
          QuoteCategory,
          $$QuoteCategoriesTableFilterComposer,
          $$QuoteCategoriesTableOrderingComposer,
          $$QuoteCategoriesTableAnnotationComposer,
          $$QuoteCategoriesTableCreateCompanionBuilder,
          $$QuoteCategoriesTableUpdateCompanionBuilder,
          (QuoteCategory, $$QuoteCategoriesTableReferences),
          QuoteCategory,
          PrefetchHooks Function({bool quoteId, bool categoryId})
        > {
  $$QuoteCategoriesTableTableManager(
    _$AppDatabase db,
    $QuoteCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuoteCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuoteCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuoteCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> quoteId = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<double> confidence = const Value.absent(),
                Value<String> assignmentMethod = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
              }) => QuoteCategoriesCompanion(
                id: id,
                quoteId: quoteId,
                categoryId: categoryId,
                confidence: confidence,
                assignmentMethod: assignmentMethod,
                reviewStatus: reviewStatus,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int quoteId,
                required int categoryId,
                Value<double> confidence = const Value.absent(),
                Value<String> assignmentMethod = const Value.absent(),
                Value<String> reviewStatus = const Value.absent(),
              }) => QuoteCategoriesCompanion.insert(
                id: id,
                quoteId: quoteId,
                categoryId: categoryId,
                confidence: confidence,
                assignmentMethod: assignmentMethod,
                reviewStatus: reviewStatus,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuoteCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quoteId = false, categoryId = false}) {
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
                    if (quoteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.quoteId,
                                referencedTable:
                                    $$QuoteCategoriesTableReferences
                                        ._quoteIdTable(db),
                                referencedColumn:
                                    $$QuoteCategoriesTableReferences
                                        ._quoteIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable:
                                    $$QuoteCategoriesTableReferences
                                        ._categoryIdTable(db),
                                referencedColumn:
                                    $$QuoteCategoriesTableReferences
                                        ._categoryIdTable(db)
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

typedef $$QuoteCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuoteCategoriesTable,
      QuoteCategory,
      $$QuoteCategoriesTableFilterComposer,
      $$QuoteCategoriesTableOrderingComposer,
      $$QuoteCategoriesTableAnnotationComposer,
      $$QuoteCategoriesTableCreateCompanionBuilder,
      $$QuoteCategoriesTableUpdateCompanionBuilder,
      (QuoteCategory, $$QuoteCategoriesTableReferences),
      QuoteCategory,
      PrefetchHooks Function({bool quoteId, bool categoryId})
    >;
typedef $$FavoritesTableCreateCompanionBuilder =
    FavoritesCompanion Function({
      Value<int> id,
      required int quoteId,
      Value<DateTime> createdAt,
    });
typedef $$FavoritesTableUpdateCompanionBuilder =
    FavoritesCompanion Function({
      Value<int> id,
      Value<int> quoteId,
      Value<DateTime> createdAt,
    });

final class $$FavoritesTableReferences
    extends BaseReferences<_$AppDatabase, $FavoritesTable, Favorite> {
  $$FavoritesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $QuotesTable _quoteIdTable(_$AppDatabase db) => db.quotes.createAlias(
    $_aliasNameGenerator(db.favorites.quoteId, db.quotes.id),
  );

  $$QuotesTableProcessedTableManager get quoteId {
    final $_column = $_itemColumn<int>('quote_id')!;

    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_quoteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableFilterComposer({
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

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$QuotesTableFilterComposer get quoteId {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableOrderingComposer({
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

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuotesTableOrderingComposer get quoteId {
    final $$QuotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableOrderingComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoritesTable> {
  $$FavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$QuotesTableAnnotationComposer get quoteId {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoritesTable,
          Favorite,
          $$FavoritesTableFilterComposer,
          $$FavoritesTableOrderingComposer,
          $$FavoritesTableAnnotationComposer,
          $$FavoritesTableCreateCompanionBuilder,
          $$FavoritesTableUpdateCompanionBuilder,
          (Favorite, $$FavoritesTableReferences),
          Favorite,
          PrefetchHooks Function({bool quoteId})
        > {
  $$FavoritesTableTableManager(_$AppDatabase db, $FavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> quoteId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => FavoritesCompanion(
                id: id,
                quoteId: quoteId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int quoteId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => FavoritesCompanion.insert(
                id: id,
                quoteId: quoteId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FavoritesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quoteId = false}) {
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
                    if (quoteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.quoteId,
                                referencedTable: $$FavoritesTableReferences
                                    ._quoteIdTable(db),
                                referencedColumn: $$FavoritesTableReferences
                                    ._quoteIdTable(db)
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

typedef $$FavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoritesTable,
      Favorite,
      $$FavoritesTableFilterComposer,
      $$FavoritesTableOrderingComposer,
      $$FavoritesTableAnnotationComposer,
      $$FavoritesTableCreateCompanionBuilder,
      $$FavoritesTableUpdateCompanionBuilder,
      (Favorite, $$FavoritesTableReferences),
      Favorite,
      PrefetchHooks Function({bool quoteId})
    >;
typedef $$QuoteHistoryTableCreateCompanionBuilder =
    QuoteHistoryCompanion Function({
      Value<int> id,
      required int quoteId,
      Value<DateTime> displayedAt,
    });
typedef $$QuoteHistoryTableUpdateCompanionBuilder =
    QuoteHistoryCompanion Function({
      Value<int> id,
      Value<int> quoteId,
      Value<DateTime> displayedAt,
    });

final class $$QuoteHistoryTableReferences
    extends
        BaseReferences<_$AppDatabase, $QuoteHistoryTable, QuoteHistoryData> {
  $$QuoteHistoryTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $QuotesTable _quoteIdTable(_$AppDatabase db) => db.quotes.createAlias(
    $_aliasNameGenerator(db.quoteHistory.quoteId, db.quotes.id),
  );

  $$QuotesTableProcessedTableManager get quoteId {
    final $_column = $_itemColumn<int>('quote_id')!;

    final manager = $$QuotesTableTableManager(
      $_db,
      $_db.quotes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_quoteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$QuoteHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $QuoteHistoryTable> {
  $$QuoteHistoryTableFilterComposer({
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

  ColumnFilters<DateTime> get displayedAt => $composableBuilder(
    column: $table.displayedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$QuotesTableFilterComposer get quoteId {
    final $$QuotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableFilterComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuoteHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $QuoteHistoryTable> {
  $$QuoteHistoryTableOrderingComposer({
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

  ColumnOrderings<DateTime> get displayedAt => $composableBuilder(
    column: $table.displayedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$QuotesTableOrderingComposer get quoteId {
    final $$QuotesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableOrderingComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuoteHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $QuoteHistoryTable> {
  $$QuoteHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get displayedAt => $composableBuilder(
    column: $table.displayedAt,
    builder: (column) => column,
  );

  $$QuotesTableAnnotationComposer get quoteId {
    final $$QuotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.quoteId,
      referencedTable: $db.quotes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$QuotesTableAnnotationComposer(
            $db: $db,
            $table: $db.quotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$QuoteHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $QuoteHistoryTable,
          QuoteHistoryData,
          $$QuoteHistoryTableFilterComposer,
          $$QuoteHistoryTableOrderingComposer,
          $$QuoteHistoryTableAnnotationComposer,
          $$QuoteHistoryTableCreateCompanionBuilder,
          $$QuoteHistoryTableUpdateCompanionBuilder,
          (QuoteHistoryData, $$QuoteHistoryTableReferences),
          QuoteHistoryData,
          PrefetchHooks Function({bool quoteId})
        > {
  $$QuoteHistoryTableTableManager(_$AppDatabase db, $QuoteHistoryTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$QuoteHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$QuoteHistoryTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$QuoteHistoryTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> quoteId = const Value.absent(),
                Value<DateTime> displayedAt = const Value.absent(),
              }) => QuoteHistoryCompanion(
                id: id,
                quoteId: quoteId,
                displayedAt: displayedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int quoteId,
                Value<DateTime> displayedAt = const Value.absent(),
              }) => QuoteHistoryCompanion.insert(
                id: id,
                quoteId: quoteId,
                displayedAt: displayedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$QuoteHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({quoteId = false}) {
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
                    if (quoteId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.quoteId,
                                referencedTable: $$QuoteHistoryTableReferences
                                    ._quoteIdTable(db),
                                referencedColumn: $$QuoteHistoryTableReferences
                                    ._quoteIdTable(db)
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

typedef $$QuoteHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $QuoteHistoryTable,
      QuoteHistoryData,
      $$QuoteHistoryTableFilterComposer,
      $$QuoteHistoryTableOrderingComposer,
      $$QuoteHistoryTableAnnotationComposer,
      $$QuoteHistoryTableCreateCompanionBuilder,
      $$QuoteHistoryTableUpdateCompanionBuilder,
      (QuoteHistoryData, $$QuoteHistoryTableReferences),
      QuoteHistoryData,
      PrefetchHooks Function({bool quoteId})
    >;
typedef $$ContentFavoritesTableCreateCompanionBuilder =
    ContentFavoritesCompanion Function({
      Value<int> id,
      required String contentType,
      required int contentId,
      Value<DateTime> createdAt,
    });
typedef $$ContentFavoritesTableUpdateCompanionBuilder =
    ContentFavoritesCompanion Function({
      Value<int> id,
      Value<String> contentType,
      Value<int> contentId,
      Value<DateTime> createdAt,
    });

class $$ContentFavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $ContentFavoritesTable> {
  $$ContentFavoritesTableFilterComposer({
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

  ColumnFilters<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentFavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentFavoritesTable> {
  $$ContentFavoritesTableOrderingComposer({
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

  ColumnOrderings<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentFavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentFavoritesTable> {
  $$ContentFavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contentId =>
      $composableBuilder(column: $table.contentId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ContentFavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentFavoritesTable,
          ContentFavorite,
          $$ContentFavoritesTableFilterComposer,
          $$ContentFavoritesTableOrderingComposer,
          $$ContentFavoritesTableAnnotationComposer,
          $$ContentFavoritesTableCreateCompanionBuilder,
          $$ContentFavoritesTableUpdateCompanionBuilder,
          (
            ContentFavorite,
            BaseReferences<
              _$AppDatabase,
              $ContentFavoritesTable,
              ContentFavorite
            >,
          ),
          ContentFavorite,
          PrefetchHooks Function()
        > {
  $$ContentFavoritesTableTableManager(
    _$AppDatabase db,
    $ContentFavoritesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentFavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentFavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentFavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contentType = const Value.absent(),
                Value<int> contentId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ContentFavoritesCompanion(
                id: id,
                contentType: contentType,
                contentId: contentId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contentType,
                required int contentId,
                Value<DateTime> createdAt = const Value.absent(),
              }) => ContentFavoritesCompanion.insert(
                id: id,
                contentType: contentType,
                contentId: contentId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentFavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentFavoritesTable,
      ContentFavorite,
      $$ContentFavoritesTableFilterComposer,
      $$ContentFavoritesTableOrderingComposer,
      $$ContentFavoritesTableAnnotationComposer,
      $$ContentFavoritesTableCreateCompanionBuilder,
      $$ContentFavoritesTableUpdateCompanionBuilder,
      (
        ContentFavorite,
        BaseReferences<_$AppDatabase, $ContentFavoritesTable, ContentFavorite>,
      ),
      ContentFavorite,
      PrefetchHooks Function()
    >;
typedef $$ContentReadingHistoryTableCreateCompanionBuilder =
    ContentReadingHistoryCompanion Function({
      Value<int> id,
      required String contentType,
      required int contentId,
      Value<String> titleSnapshot,
      Value<DateTime> displayedAt,
    });
typedef $$ContentReadingHistoryTableUpdateCompanionBuilder =
    ContentReadingHistoryCompanion Function({
      Value<int> id,
      Value<String> contentType,
      Value<int> contentId,
      Value<String> titleSnapshot,
      Value<DateTime> displayedAt,
    });

class $$ContentReadingHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $ContentReadingHistoryTable> {
  $$ContentReadingHistoryTableFilterComposer({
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

  ColumnFilters<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get titleSnapshot => $composableBuilder(
    column: $table.titleSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get displayedAt => $composableBuilder(
    column: $table.displayedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ContentReadingHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentReadingHistoryTable> {
  $$ContentReadingHistoryTableOrderingComposer({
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

  ColumnOrderings<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get contentId => $composableBuilder(
    column: $table.contentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get titleSnapshot => $composableBuilder(
    column: $table.titleSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get displayedAt => $composableBuilder(
    column: $table.displayedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ContentReadingHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentReadingHistoryTable> {
  $$ContentReadingHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get contentType => $composableBuilder(
    column: $table.contentType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get contentId =>
      $composableBuilder(column: $table.contentId, builder: (column) => column);

  GeneratedColumn<String> get titleSnapshot => $composableBuilder(
    column: $table.titleSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get displayedAt => $composableBuilder(
    column: $table.displayedAt,
    builder: (column) => column,
  );
}

class $$ContentReadingHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContentReadingHistoryTable,
          ContentReadingHistoryData,
          $$ContentReadingHistoryTableFilterComposer,
          $$ContentReadingHistoryTableOrderingComposer,
          $$ContentReadingHistoryTableAnnotationComposer,
          $$ContentReadingHistoryTableCreateCompanionBuilder,
          $$ContentReadingHistoryTableUpdateCompanionBuilder,
          (
            ContentReadingHistoryData,
            BaseReferences<
              _$AppDatabase,
              $ContentReadingHistoryTable,
              ContentReadingHistoryData
            >,
          ),
          ContentReadingHistoryData,
          PrefetchHooks Function()
        > {
  $$ContentReadingHistoryTableTableManager(
    _$AppDatabase db,
    $ContentReadingHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentReadingHistoryTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ContentReadingHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ContentReadingHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> contentType = const Value.absent(),
                Value<int> contentId = const Value.absent(),
                Value<String> titleSnapshot = const Value.absent(),
                Value<DateTime> displayedAt = const Value.absent(),
              }) => ContentReadingHistoryCompanion(
                id: id,
                contentType: contentType,
                contentId: contentId,
                titleSnapshot: titleSnapshot,
                displayedAt: displayedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String contentType,
                required int contentId,
                Value<String> titleSnapshot = const Value.absent(),
                Value<DateTime> displayedAt = const Value.absent(),
              }) => ContentReadingHistoryCompanion.insert(
                id: id,
                contentType: contentType,
                contentId: contentId,
                titleSnapshot: titleSnapshot,
                displayedAt: displayedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ContentReadingHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContentReadingHistoryTable,
      ContentReadingHistoryData,
      $$ContentReadingHistoryTableFilterComposer,
      $$ContentReadingHistoryTableOrderingComposer,
      $$ContentReadingHistoryTableAnnotationComposer,
      $$ContentReadingHistoryTableCreateCompanionBuilder,
      $$ContentReadingHistoryTableUpdateCompanionBuilder,
      (
        ContentReadingHistoryData,
        BaseReferences<
          _$AppDatabase,
          $ContentReadingHistoryTable,
          ContentReadingHistoryData
        >,
      ),
      ContentReadingHistoryData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LicensesTableTableManager get licenses =>
      $$LicensesTableTableManager(_db, _db.licenses);
  $$SourcesTableTableManager get sources =>
      $$SourcesTableTableManager(_db, _db.sources);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$AuthorsTableTableManager get authors =>
      $$AuthorsTableTableManager(_db, _db.authors);
  $$QuotesTableTableManager get quotes =>
      $$QuotesTableTableManager(_db, _db.quotes);
  $$QuoteCategoriesTableTableManager get quoteCategories =>
      $$QuoteCategoriesTableTableManager(_db, _db.quoteCategories);
  $$FavoritesTableTableManager get favorites =>
      $$FavoritesTableTableManager(_db, _db.favorites);
  $$QuoteHistoryTableTableManager get quoteHistory =>
      $$QuoteHistoryTableTableManager(_db, _db.quoteHistory);
  $$ContentFavoritesTableTableManager get contentFavorites =>
      $$ContentFavoritesTableTableManager(_db, _db.contentFavorites);
  $$ContentReadingHistoryTableTableManager get contentReadingHistory =>
      $$ContentReadingHistoryTableTableManager(_db, _db.contentReadingHistory);
}
