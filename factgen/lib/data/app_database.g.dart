// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FacturesTable extends Factures with TableInfo<$FacturesTable, Facture> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FacturesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clientIdMeta = const VerificationMeta(
    'clientId',
  );
  @override
  late final GeneratedColumn<String> clientId = GeneratedColumn<String>(
    'client_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _montantTotalMeta = const VerificationMeta(
    'montantTotal',
  );
  @override
  late final GeneratedColumn<double> montantTotal = GeneratedColumn<double>(
    'montant_total',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<dynamic>, String> produits =
      GeneratedColumn<String>(
        'produits',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<dynamic>>($FacturesTable.$converterproduits);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  clientData = GeneratedColumn<String>(
    'client_data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Map<String, dynamic>>($FacturesTable.$converterclientData);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String>
  reduction = GeneratedColumn<String>(
    'reduction',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($FacturesTable.$converterreductionn);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String>
  suplement = GeneratedColumn<String>(
    'suplement',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($FacturesTable.$convertersuplementn);
  static const VerificationMeta _numeroMeta = const VerificationMeta('numero');
  @override
  late final GeneratedColumn<String> numero = GeneratedColumn<String>(
    'numero',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateEmissionMeta = const VerificationMeta(
    'dateEmission',
  );
  @override
  late final GeneratedColumn<DateTime> dateEmission = GeneratedColumn<DateTime>(
    'date_emission',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _dateEcheanceMeta = const VerificationMeta(
    'dateEcheance',
  );
  @override
  late final GeneratedColumn<DateTime> dateEcheance = GeneratedColumn<DateTime>(
    'date_echeance',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _templateMeta = const VerificationMeta(
    'template',
  );
  @override
  late final GeneratedColumn<String> template = GeneratedColumn<String>(
    'template',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('classique'),
  );
  static const VerificationMeta _statutMeta = const VerificationMeta('statut');
  @override
  late final GeneratedColumn<String> statut = GeneratedColumn<String>(
    'statut',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deviseMeta = const VerificationMeta('devise');
  @override
  late final GeneratedColumn<String> devise = GeneratedColumn<String>(
    'devise',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('XAF'),
  );
  static const VerificationMeta _tauxChangeMeta = const VerificationMeta(
    'tauxChange',
  );
  @override
  late final GeneratedColumn<double> tauxChange = GeneratedColumn<double>(
    'taux_change',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _montantXafMeta = const VerificationMeta(
    'montantXaf',
  );
  @override
  late final GeneratedColumn<double> montantXaf = GeneratedColumn<double>(
    'montant_xaf',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    clientId,
    montantTotal,
    createdAt,
    userId,
    produits,
    clientData,
    reduction,
    suplement,
    numero,
    dateEmission,
    dateEcheance,
    template,
    statut,
    devise,
    tauxChange,
    montantXaf,
    isSynced,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'factures';
  @override
  VerificationContext validateIntegrity(
    Insertable<Facture> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('client_id')) {
      context.handle(
        _clientIdMeta,
        clientId.isAcceptableOrUnknown(data['client_id']!, _clientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_clientIdMeta);
    }
    if (data.containsKey('montant_total')) {
      context.handle(
        _montantTotalMeta,
        montantTotal.isAcceptableOrUnknown(
          data['montant_total']!,
          _montantTotalMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('numero')) {
      context.handle(
        _numeroMeta,
        numero.isAcceptableOrUnknown(data['numero']!, _numeroMeta),
      );
    }
    if (data.containsKey('date_emission')) {
      context.handle(
        _dateEmissionMeta,
        dateEmission.isAcceptableOrUnknown(
          data['date_emission']!,
          _dateEmissionMeta,
        ),
      );
    }
    if (data.containsKey('date_echeance')) {
      context.handle(
        _dateEcheanceMeta,
        dateEcheance.isAcceptableOrUnknown(
          data['date_echeance']!,
          _dateEcheanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateEcheanceMeta);
    }
    if (data.containsKey('template')) {
      context.handle(
        _templateMeta,
        template.isAcceptableOrUnknown(data['template']!, _templateMeta),
      );
    }
    if (data.containsKey('statut')) {
      context.handle(
        _statutMeta,
        statut.isAcceptableOrUnknown(data['statut']!, _statutMeta),
      );
    }
    if (data.containsKey('devise')) {
      context.handle(
        _deviseMeta,
        devise.isAcceptableOrUnknown(data['devise']!, _deviseMeta),
      );
    }
    if (data.containsKey('taux_change')) {
      context.handle(
        _tauxChangeMeta,
        tauxChange.isAcceptableOrUnknown(data['taux_change']!, _tauxChangeMeta),
      );
    }
    if (data.containsKey('montant_xaf')) {
      context.handle(
        _montantXafMeta,
        montantXaf.isAcceptableOrUnknown(data['montant_xaf']!, _montantXafMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Facture map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Facture(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      clientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_id'],
      )!,
      montantTotal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}montant_total'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      produits: $FacturesTable.$converterproduits.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}produits'],
        )!,
      ),
      clientData: $FacturesTable.$converterclientData.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}client_data'],
        )!,
      ),
      reduction: $FacturesTable.$converterreductionn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}reduction'],
        ),
      ),
      suplement: $FacturesTable.$convertersuplementn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}suplement'],
        ),
      ),
      numero: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}numero'],
      ),
      dateEmission: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_emission'],
      )!,
      dateEcheance: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_echeance'],
      )!,
      template: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template'],
      ),
      statut: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}statut'],
      ),
      devise: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}devise'],
      ),
      tauxChange: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}taux_change'],
      ),
      montantXaf: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}montant_xaf'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $FacturesTable createAlias(String alias) {
    return $FacturesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<dynamic>, String> $converterproduits =
      const JsonListConverter();
  static TypeConverter<Map<String, dynamic>, String> $converterclientData =
      const JsonConverter();
  static TypeConverter<Map<String, dynamic>, String> $converterreduction =
      const JsonConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $converterreductionn =
      NullAwareTypeConverter.wrap($converterreduction);
  static TypeConverter<Map<String, dynamic>, String> $convertersuplement =
      const JsonConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertersuplementn =
      NullAwareTypeConverter.wrap($convertersuplement);
}

class Facture extends DataClass implements Insertable<Facture> {
  final String id;
  final String clientId;
  final double? montantTotal;
  final DateTime? createdAt;
  final String? userId;
  final List<dynamic> produits;
  final Map<String, dynamic> clientData;
  final Map<String, dynamic>? reduction;
  final Map<String, dynamic>? suplement;
  final String? numero;
  final DateTime dateEmission;
  final DateTime dateEcheance;
  final String? template;
  final String? statut;
  final String? devise;
  final double? tauxChange;
  final double? montantXaf;
  final bool isSynced;
  final bool isDeleted;
  const Facture({
    required this.id,
    required this.clientId,
    this.montantTotal,
    this.createdAt,
    this.userId,
    required this.produits,
    required this.clientData,
    this.reduction,
    this.suplement,
    this.numero,
    required this.dateEmission,
    required this.dateEcheance,
    this.template,
    this.statut,
    this.devise,
    this.tauxChange,
    this.montantXaf,
    required this.isSynced,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['client_id'] = Variable<String>(clientId);
    if (!nullToAbsent || montantTotal != null) {
      map['montant_total'] = Variable<double>(montantTotal);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    {
      map['produits'] = Variable<String>(
        $FacturesTable.$converterproduits.toSql(produits),
      );
    }
    {
      map['client_data'] = Variable<String>(
        $FacturesTable.$converterclientData.toSql(clientData),
      );
    }
    if (!nullToAbsent || reduction != null) {
      map['reduction'] = Variable<String>(
        $FacturesTable.$converterreductionn.toSql(reduction),
      );
    }
    if (!nullToAbsent || suplement != null) {
      map['suplement'] = Variable<String>(
        $FacturesTable.$convertersuplementn.toSql(suplement),
      );
    }
    if (!nullToAbsent || numero != null) {
      map['numero'] = Variable<String>(numero);
    }
    map['date_emission'] = Variable<DateTime>(dateEmission);
    map['date_echeance'] = Variable<DateTime>(dateEcheance);
    if (!nullToAbsent || template != null) {
      map['template'] = Variable<String>(template);
    }
    if (!nullToAbsent || statut != null) {
      map['statut'] = Variable<String>(statut);
    }
    if (!nullToAbsent || devise != null) {
      map['devise'] = Variable<String>(devise);
    }
    if (!nullToAbsent || tauxChange != null) {
      map['taux_change'] = Variable<double>(tauxChange);
    }
    if (!nullToAbsent || montantXaf != null) {
      map['montant_xaf'] = Variable<double>(montantXaf);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  FacturesCompanion toCompanion(bool nullToAbsent) {
    return FacturesCompanion(
      id: Value(id),
      clientId: Value(clientId),
      montantTotal: montantTotal == null && nullToAbsent
          ? const Value.absent()
          : Value(montantTotal),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      produits: Value(produits),
      clientData: Value(clientData),
      reduction: reduction == null && nullToAbsent
          ? const Value.absent()
          : Value(reduction),
      suplement: suplement == null && nullToAbsent
          ? const Value.absent()
          : Value(suplement),
      numero: numero == null && nullToAbsent
          ? const Value.absent()
          : Value(numero),
      dateEmission: Value(dateEmission),
      dateEcheance: Value(dateEcheance),
      template: template == null && nullToAbsent
          ? const Value.absent()
          : Value(template),
      statut: statut == null && nullToAbsent
          ? const Value.absent()
          : Value(statut),
      devise: devise == null && nullToAbsent
          ? const Value.absent()
          : Value(devise),
      tauxChange: tauxChange == null && nullToAbsent
          ? const Value.absent()
          : Value(tauxChange),
      montantXaf: montantXaf == null && nullToAbsent
          ? const Value.absent()
          : Value(montantXaf),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
    );
  }

  factory Facture.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Facture(
      id: serializer.fromJson<String>(json['id']),
      clientId: serializer.fromJson<String>(json['clientId']),
      montantTotal: serializer.fromJson<double?>(json['montantTotal']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      userId: serializer.fromJson<String?>(json['userId']),
      produits: serializer.fromJson<List<dynamic>>(json['produits']),
      clientData: serializer.fromJson<Map<String, dynamic>>(json['clientData']),
      reduction: serializer.fromJson<Map<String, dynamic>?>(json['reduction']),
      suplement: serializer.fromJson<Map<String, dynamic>?>(json['suplement']),
      numero: serializer.fromJson<String?>(json['numero']),
      dateEmission: serializer.fromJson<DateTime>(json['dateEmission']),
      dateEcheance: serializer.fromJson<DateTime>(json['dateEcheance']),
      template: serializer.fromJson<String?>(json['template']),
      statut: serializer.fromJson<String?>(json['statut']),
      devise: serializer.fromJson<String?>(json['devise']),
      tauxChange: serializer.fromJson<double?>(json['tauxChange']),
      montantXaf: serializer.fromJson<double?>(json['montantXaf']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'clientId': serializer.toJson<String>(clientId),
      'montantTotal': serializer.toJson<double?>(montantTotal),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'userId': serializer.toJson<String?>(userId),
      'produits': serializer.toJson<List<dynamic>>(produits),
      'clientData': serializer.toJson<Map<String, dynamic>>(clientData),
      'reduction': serializer.toJson<Map<String, dynamic>?>(reduction),
      'suplement': serializer.toJson<Map<String, dynamic>?>(suplement),
      'numero': serializer.toJson<String?>(numero),
      'dateEmission': serializer.toJson<DateTime>(dateEmission),
      'dateEcheance': serializer.toJson<DateTime>(dateEcheance),
      'template': serializer.toJson<String?>(template),
      'statut': serializer.toJson<String?>(statut),
      'devise': serializer.toJson<String?>(devise),
      'tauxChange': serializer.toJson<double?>(tauxChange),
      'montantXaf': serializer.toJson<double?>(montantXaf),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  Facture copyWith({
    String? id,
    String? clientId,
    Value<double?> montantTotal = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    List<dynamic>? produits,
    Map<String, dynamic>? clientData,
    Value<Map<String, dynamic>?> reduction = const Value.absent(),
    Value<Map<String, dynamic>?> suplement = const Value.absent(),
    Value<String?> numero = const Value.absent(),
    DateTime? dateEmission,
    DateTime? dateEcheance,
    Value<String?> template = const Value.absent(),
    Value<String?> statut = const Value.absent(),
    Value<String?> devise = const Value.absent(),
    Value<double?> tauxChange = const Value.absent(),
    Value<double?> montantXaf = const Value.absent(),
    bool? isSynced,
    bool? isDeleted,
  }) => Facture(
    id: id ?? this.id,
    clientId: clientId ?? this.clientId,
    montantTotal: montantTotal.present ? montantTotal.value : this.montantTotal,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    userId: userId.present ? userId.value : this.userId,
    produits: produits ?? this.produits,
    clientData: clientData ?? this.clientData,
    reduction: reduction.present ? reduction.value : this.reduction,
    suplement: suplement.present ? suplement.value : this.suplement,
    numero: numero.present ? numero.value : this.numero,
    dateEmission: dateEmission ?? this.dateEmission,
    dateEcheance: dateEcheance ?? this.dateEcheance,
    template: template.present ? template.value : this.template,
    statut: statut.present ? statut.value : this.statut,
    devise: devise.present ? devise.value : this.devise,
    tauxChange: tauxChange.present ? tauxChange.value : this.tauxChange,
    montantXaf: montantXaf.present ? montantXaf.value : this.montantXaf,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  Facture copyWithCompanion(FacturesCompanion data) {
    return Facture(
      id: data.id.present ? data.id.value : this.id,
      clientId: data.clientId.present ? data.clientId.value : this.clientId,
      montantTotal: data.montantTotal.present
          ? data.montantTotal.value
          : this.montantTotal,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      userId: data.userId.present ? data.userId.value : this.userId,
      produits: data.produits.present ? data.produits.value : this.produits,
      clientData: data.clientData.present
          ? data.clientData.value
          : this.clientData,
      reduction: data.reduction.present ? data.reduction.value : this.reduction,
      suplement: data.suplement.present ? data.suplement.value : this.suplement,
      numero: data.numero.present ? data.numero.value : this.numero,
      dateEmission: data.dateEmission.present
          ? data.dateEmission.value
          : this.dateEmission,
      dateEcheance: data.dateEcheance.present
          ? data.dateEcheance.value
          : this.dateEcheance,
      template: data.template.present ? data.template.value : this.template,
      statut: data.statut.present ? data.statut.value : this.statut,
      devise: data.devise.present ? data.devise.value : this.devise,
      tauxChange: data.tauxChange.present
          ? data.tauxChange.value
          : this.tauxChange,
      montantXaf: data.montantXaf.present
          ? data.montantXaf.value
          : this.montantXaf,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Facture(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('montantTotal: $montantTotal, ')
          ..write('createdAt: $createdAt, ')
          ..write('userId: $userId, ')
          ..write('produits: $produits, ')
          ..write('clientData: $clientData, ')
          ..write('reduction: $reduction, ')
          ..write('suplement: $suplement, ')
          ..write('numero: $numero, ')
          ..write('dateEmission: $dateEmission, ')
          ..write('dateEcheance: $dateEcheance, ')
          ..write('template: $template, ')
          ..write('statut: $statut, ')
          ..write('devise: $devise, ')
          ..write('tauxChange: $tauxChange, ')
          ..write('montantXaf: $montantXaf, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    clientId,
    montantTotal,
    createdAt,
    userId,
    produits,
    clientData,
    reduction,
    suplement,
    numero,
    dateEmission,
    dateEcheance,
    template,
    statut,
    devise,
    tauxChange,
    montantXaf,
    isSynced,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Facture &&
          other.id == this.id &&
          other.clientId == this.clientId &&
          other.montantTotal == this.montantTotal &&
          other.createdAt == this.createdAt &&
          other.userId == this.userId &&
          other.produits == this.produits &&
          other.clientData == this.clientData &&
          other.reduction == this.reduction &&
          other.suplement == this.suplement &&
          other.numero == this.numero &&
          other.dateEmission == this.dateEmission &&
          other.dateEcheance == this.dateEcheance &&
          other.template == this.template &&
          other.statut == this.statut &&
          other.devise == this.devise &&
          other.tauxChange == this.tauxChange &&
          other.montantXaf == this.montantXaf &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted);
}

class FacturesCompanion extends UpdateCompanion<Facture> {
  final Value<String> id;
  final Value<String> clientId;
  final Value<double?> montantTotal;
  final Value<DateTime?> createdAt;
  final Value<String?> userId;
  final Value<List<dynamic>> produits;
  final Value<Map<String, dynamic>> clientData;
  final Value<Map<String, dynamic>?> reduction;
  final Value<Map<String, dynamic>?> suplement;
  final Value<String?> numero;
  final Value<DateTime> dateEmission;
  final Value<DateTime> dateEcheance;
  final Value<String?> template;
  final Value<String?> statut;
  final Value<String?> devise;
  final Value<double?> tauxChange;
  final Value<double?> montantXaf;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const FacturesCompanion({
    this.id = const Value.absent(),
    this.clientId = const Value.absent(),
    this.montantTotal = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.produits = const Value.absent(),
    this.clientData = const Value.absent(),
    this.reduction = const Value.absent(),
    this.suplement = const Value.absent(),
    this.numero = const Value.absent(),
    this.dateEmission = const Value.absent(),
    this.dateEcheance = const Value.absent(),
    this.template = const Value.absent(),
    this.statut = const Value.absent(),
    this.devise = const Value.absent(),
    this.tauxChange = const Value.absent(),
    this.montantXaf = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FacturesCompanion.insert({
    required String id,
    required String clientId,
    this.montantTotal = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.userId = const Value.absent(),
    required List<dynamic> produits,
    required Map<String, dynamic> clientData,
    this.reduction = const Value.absent(),
    this.suplement = const Value.absent(),
    this.numero = const Value.absent(),
    this.dateEmission = const Value.absent(),
    required DateTime dateEcheance,
    this.template = const Value.absent(),
    this.statut = const Value.absent(),
    this.devise = const Value.absent(),
    this.tauxChange = const Value.absent(),
    this.montantXaf = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       clientId = Value(clientId),
       produits = Value(produits),
       clientData = Value(clientData),
       dateEcheance = Value(dateEcheance);
  static Insertable<Facture> custom({
    Expression<String>? id,
    Expression<String>? clientId,
    Expression<double>? montantTotal,
    Expression<DateTime>? createdAt,
    Expression<String>? userId,
    Expression<String>? produits,
    Expression<String>? clientData,
    Expression<String>? reduction,
    Expression<String>? suplement,
    Expression<String>? numero,
    Expression<DateTime>? dateEmission,
    Expression<DateTime>? dateEcheance,
    Expression<String>? template,
    Expression<String>? statut,
    Expression<String>? devise,
    Expression<double>? tauxChange,
    Expression<double>? montantXaf,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (clientId != null) 'client_id': clientId,
      if (montantTotal != null) 'montant_total': montantTotal,
      if (createdAt != null) 'created_at': createdAt,
      if (userId != null) 'user_id': userId,
      if (produits != null) 'produits': produits,
      if (clientData != null) 'client_data': clientData,
      if (reduction != null) 'reduction': reduction,
      if (suplement != null) 'suplement': suplement,
      if (numero != null) 'numero': numero,
      if (dateEmission != null) 'date_emission': dateEmission,
      if (dateEcheance != null) 'date_echeance': dateEcheance,
      if (template != null) 'template': template,
      if (statut != null) 'statut': statut,
      if (devise != null) 'devise': devise,
      if (tauxChange != null) 'taux_change': tauxChange,
      if (montantXaf != null) 'montant_xaf': montantXaf,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FacturesCompanion copyWith({
    Value<String>? id,
    Value<String>? clientId,
    Value<double?>? montantTotal,
    Value<DateTime?>? createdAt,
    Value<String?>? userId,
    Value<List<dynamic>>? produits,
    Value<Map<String, dynamic>>? clientData,
    Value<Map<String, dynamic>?>? reduction,
    Value<Map<String, dynamic>?>? suplement,
    Value<String?>? numero,
    Value<DateTime>? dateEmission,
    Value<DateTime>? dateEcheance,
    Value<String?>? template,
    Value<String?>? statut,
    Value<String?>? devise,
    Value<double?>? tauxChange,
    Value<double?>? montantXaf,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return FacturesCompanion(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      montantTotal: montantTotal ?? this.montantTotal,
      createdAt: createdAt ?? this.createdAt,
      userId: userId ?? this.userId,
      produits: produits ?? this.produits,
      clientData: clientData ?? this.clientData,
      reduction: reduction ?? this.reduction,
      suplement: suplement ?? this.suplement,
      numero: numero ?? this.numero,
      dateEmission: dateEmission ?? this.dateEmission,
      dateEcheance: dateEcheance ?? this.dateEcheance,
      template: template ?? this.template,
      statut: statut ?? this.statut,
      devise: devise ?? this.devise,
      tauxChange: tauxChange ?? this.tauxChange,
      montantXaf: montantXaf ?? this.montantXaf,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (clientId.present) {
      map['client_id'] = Variable<String>(clientId.value);
    }
    if (montantTotal.present) {
      map['montant_total'] = Variable<double>(montantTotal.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (produits.present) {
      map['produits'] = Variable<String>(
        $FacturesTable.$converterproduits.toSql(produits.value),
      );
    }
    if (clientData.present) {
      map['client_data'] = Variable<String>(
        $FacturesTable.$converterclientData.toSql(clientData.value),
      );
    }
    if (reduction.present) {
      map['reduction'] = Variable<String>(
        $FacturesTable.$converterreductionn.toSql(reduction.value),
      );
    }
    if (suplement.present) {
      map['suplement'] = Variable<String>(
        $FacturesTable.$convertersuplementn.toSql(suplement.value),
      );
    }
    if (numero.present) {
      map['numero'] = Variable<String>(numero.value);
    }
    if (dateEmission.present) {
      map['date_emission'] = Variable<DateTime>(dateEmission.value);
    }
    if (dateEcheance.present) {
      map['date_echeance'] = Variable<DateTime>(dateEcheance.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(template.value);
    }
    if (statut.present) {
      map['statut'] = Variable<String>(statut.value);
    }
    if (devise.present) {
      map['devise'] = Variable<String>(devise.value);
    }
    if (tauxChange.present) {
      map['taux_change'] = Variable<double>(tauxChange.value);
    }
    if (montantXaf.present) {
      map['montant_xaf'] = Variable<double>(montantXaf.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FacturesCompanion(')
          ..write('id: $id, ')
          ..write('clientId: $clientId, ')
          ..write('montantTotal: $montantTotal, ')
          ..write('createdAt: $createdAt, ')
          ..write('userId: $userId, ')
          ..write('produits: $produits, ')
          ..write('clientData: $clientData, ')
          ..write('reduction: $reduction, ')
          ..write('suplement: $suplement, ')
          ..write('numero: $numero, ')
          ..write('dateEmission: $dateEmission, ')
          ..write('dateEcheance: $dateEcheance, ')
          ..write('template: $template, ')
          ..write('statut: $statut, ')
          ..write('devise: $devise, ')
          ..write('tauxChange: $tauxChange, ')
          ..write('montantXaf: $montantXaf, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ClientsTable extends Clients with TableInfo<$ClientsTable, Client> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomMeta = const VerificationMeta('nom');
  @override
  late final GeneratedColumn<String> nom = GeneratedColumn<String>(
    'nom',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _telephoneMeta = const VerificationMeta(
    'telephone',
  );
  @override
  late final GeneratedColumn<String> telephone = GeneratedColumn<String>(
    'telephone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nom,
    email,
    address,
    telephone,
    userId,
    createdAt,
    updatedAt,
    isSynced,
    isDeleted,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'clients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Client> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nom')) {
      context.handle(
        _nomMeta,
        nom.isAcceptableOrUnknown(data['nom']!, _nomMeta),
      );
    } else if (isInserting) {
      context.missing(_nomMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('telephone')) {
      context.handle(
        _telephoneMeta,
        telephone.isAcceptableOrUnknown(data['telephone']!, _telephoneMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Client map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Client(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nom: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nom'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      telephone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telephone'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
    );
  }

  @override
  $ClientsTable createAlias(String alias) {
    return $ClientsTable(attachedDatabase, alias);
  }
}

class Client extends DataClass implements Insertable<Client> {
  final String id;
  final String nom;
  final String email;
  final String? address;
  final String? telephone;
  final String userId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final bool isSynced;
  final bool isDeleted;
  const Client({
    required this.id,
    required this.nom,
    required this.email,
    this.address,
    this.telephone,
    required this.userId,
    this.createdAt,
    this.updatedAt,
    required this.isSynced,
    required this.isDeleted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nom'] = Variable<String>(nom);
    map['email'] = Variable<String>(email);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || telephone != null) {
      map['telephone'] = Variable<String>(telephone);
    }
    map['user_id'] = Variable<String>(userId);
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    map['is_deleted'] = Variable<bool>(isDeleted);
    return map;
  }

  ClientsCompanion toCompanion(bool nullToAbsent) {
    return ClientsCompanion(
      id: Value(id),
      nom: Value(nom),
      email: Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      telephone: telephone == null && nullToAbsent
          ? const Value.absent()
          : Value(telephone),
      userId: Value(userId),
      createdAt: createdAt == null && nullToAbsent
          ? const Value.absent()
          : Value(createdAt),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      isSynced: Value(isSynced),
      isDeleted: Value(isDeleted),
    );
  }

  factory Client.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Client(
      id: serializer.fromJson<String>(json['id']),
      nom: serializer.fromJson<String>(json['nom']),
      email: serializer.fromJson<String>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      telephone: serializer.fromJson<String?>(json['telephone']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nom': serializer.toJson<String>(nom),
      'email': serializer.toJson<String>(email),
      'address': serializer.toJson<String?>(address),
      'telephone': serializer.toJson<String?>(telephone),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'isSynced': serializer.toJson<bool>(isSynced),
      'isDeleted': serializer.toJson<bool>(isDeleted),
    };
  }

  Client copyWith({
    String? id,
    String? nom,
    String? email,
    Value<String?> address = const Value.absent(),
    Value<String?> telephone = const Value.absent(),
    String? userId,
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    bool? isSynced,
    bool? isDeleted,
  }) => Client(
    id: id ?? this.id,
    nom: nom ?? this.nom,
    email: email ?? this.email,
    address: address.present ? address.value : this.address,
    telephone: telephone.present ? telephone.value : this.telephone,
    userId: userId ?? this.userId,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    isSynced: isSynced ?? this.isSynced,
    isDeleted: isDeleted ?? this.isDeleted,
  );
  Client copyWithCompanion(ClientsCompanion data) {
    return Client(
      id: data.id.present ? data.id.value : this.id,
      nom: data.nom.present ? data.nom.value : this.nom,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      telephone: data.telephone.present ? data.telephone.value : this.telephone,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Client(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('telephone: $telephone, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nom,
    email,
    address,
    telephone,
    userId,
    createdAt,
    updatedAt,
    isSynced,
    isDeleted,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Client &&
          other.id == this.id &&
          other.nom == this.nom &&
          other.email == this.email &&
          other.address == this.address &&
          other.telephone == this.telephone &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.isSynced == this.isSynced &&
          other.isDeleted == this.isDeleted);
}

class ClientsCompanion extends UpdateCompanion<Client> {
  final Value<String> id;
  final Value<String> nom;
  final Value<String> email;
  final Value<String?> address;
  final Value<String?> telephone;
  final Value<String> userId;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<bool> isSynced;
  final Value<bool> isDeleted;
  final Value<int> rowid;
  const ClientsCompanion({
    this.id = const Value.absent(),
    this.nom = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.telephone = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClientsCompanion.insert({
    required String id,
    required String nom,
    required String email,
    this.address = const Value.absent(),
    this.telephone = const Value.absent(),
    required String userId,
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isSynced = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nom = Value(nom),
       email = Value(email),
       userId = Value(userId);
  static Insertable<Client> custom({
    Expression<String>? id,
    Expression<String>? nom,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? telephone,
    Expression<String>? userId,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isSynced,
    Expression<bool>? isDeleted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nom != null) 'nom': nom,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (telephone != null) 'telephone': telephone,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isSynced != null) 'is_synced': isSynced,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClientsCompanion copyWith({
    Value<String>? id,
    Value<String>? nom,
    Value<String>? email,
    Value<String?>? address,
    Value<String?>? telephone,
    Value<String>? userId,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<bool>? isSynced,
    Value<bool>? isDeleted,
    Value<int>? rowid,
  }) {
    return ClientsCompanion(
      id: id ?? this.id,
      nom: nom ?? this.nom,
      email: email ?? this.email,
      address: address ?? this.address,
      telephone: telephone ?? this.telephone,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
      isDeleted: isDeleted ?? this.isDeleted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nom.present) {
      map['nom'] = Variable<String>(nom.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (telephone.present) {
      map['telephone'] = Variable<String>(telephone.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClientsCompanion(')
          ..write('id: $id, ')
          ..write('nom: $nom, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('telephone: $telephone, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isSynced: $isSynced, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FacturesTable factures = $FacturesTable(this);
  late final $ClientsTable clients = $ClientsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [factures, clients];
}

typedef $$FacturesTableCreateCompanionBuilder =
    FacturesCompanion Function({
      required String id,
      required String clientId,
      Value<double?> montantTotal,
      Value<DateTime?> createdAt,
      Value<String?> userId,
      required List<dynamic> produits,
      required Map<String, dynamic> clientData,
      Value<Map<String, dynamic>?> reduction,
      Value<Map<String, dynamic>?> suplement,
      Value<String?> numero,
      Value<DateTime> dateEmission,
      required DateTime dateEcheance,
      Value<String?> template,
      Value<String?> statut,
      Value<String?> devise,
      Value<double?> tauxChange,
      Value<double?> montantXaf,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$FacturesTableUpdateCompanionBuilder =
    FacturesCompanion Function({
      Value<String> id,
      Value<String> clientId,
      Value<double?> montantTotal,
      Value<DateTime?> createdAt,
      Value<String?> userId,
      Value<List<dynamic>> produits,
      Value<Map<String, dynamic>> clientData,
      Value<Map<String, dynamic>?> reduction,
      Value<Map<String, dynamic>?> suplement,
      Value<String?> numero,
      Value<DateTime> dateEmission,
      Value<DateTime> dateEcheance,
      Value<String?> template,
      Value<String?> statut,
      Value<String?> devise,
      Value<double?> tauxChange,
      Value<double?> montantXaf,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$FacturesTableFilterComposer
    extends Composer<_$AppDatabase, $FacturesTable> {
  $$FacturesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montantTotal => $composableBuilder(
    column: $table.montantTotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<dynamic>, List<dynamic>, String>
  get produits => $composableBuilder(
    column: $table.produits,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>,
    Map<String, dynamic>,
    String
  >
  get clientData => $composableBuilder(
    column: $table.clientData,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>?,
    Map<String, dynamic>,
    String
  >
  get reduction => $composableBuilder(
    column: $table.reduction,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<
    Map<String, dynamic>?,
    Map<String, dynamic>,
    String
  >
  get suplement => $composableBuilder(
    column: $table.suplement,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateEmission => $composableBuilder(
    column: $table.dateEmission,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateEcheance => $composableBuilder(
    column: $table.dateEcheance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get template => $composableBuilder(
    column: $table.template,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statut => $composableBuilder(
    column: $table.statut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get devise => $composableBuilder(
    column: $table.devise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tauxChange => $composableBuilder(
    column: $table.tauxChange,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get montantXaf => $composableBuilder(
    column: $table.montantXaf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FacturesTableOrderingComposer
    extends Composer<_$AppDatabase, $FacturesTable> {
  $$FacturesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientId => $composableBuilder(
    column: $table.clientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montantTotal => $composableBuilder(
    column: $table.montantTotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get produits => $composableBuilder(
    column: $table.produits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clientData => $composableBuilder(
    column: $table.clientData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reduction => $composableBuilder(
    column: $table.reduction,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get suplement => $composableBuilder(
    column: $table.suplement,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get numero => $composableBuilder(
    column: $table.numero,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateEmission => $composableBuilder(
    column: $table.dateEmission,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateEcheance => $composableBuilder(
    column: $table.dateEcheance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get template => $composableBuilder(
    column: $table.template,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statut => $composableBuilder(
    column: $table.statut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get devise => $composableBuilder(
    column: $table.devise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tauxChange => $composableBuilder(
    column: $table.tauxChange,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get montantXaf => $composableBuilder(
    column: $table.montantXaf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FacturesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FacturesTable> {
  $$FacturesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get clientId =>
      $composableBuilder(column: $table.clientId, builder: (column) => column);

  GeneratedColumn<double> get montantTotal => $composableBuilder(
    column: $table.montantTotal,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<dynamic>, String> get produits =>
      $composableBuilder(column: $table.produits, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>, String>
  get clientData => $composableBuilder(
    column: $table.clientData,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String>
  get reduction =>
      $composableBuilder(column: $table.reduction, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String>
  get suplement =>
      $composableBuilder(column: $table.suplement, builder: (column) => column);

  GeneratedColumn<String> get numero =>
      $composableBuilder(column: $table.numero, builder: (column) => column);

  GeneratedColumn<DateTime> get dateEmission => $composableBuilder(
    column: $table.dateEmission,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateEcheance => $composableBuilder(
    column: $table.dateEcheance,
    builder: (column) => column,
  );

  GeneratedColumn<String> get template =>
      $composableBuilder(column: $table.template, builder: (column) => column);

  GeneratedColumn<String> get statut =>
      $composableBuilder(column: $table.statut, builder: (column) => column);

  GeneratedColumn<String> get devise =>
      $composableBuilder(column: $table.devise, builder: (column) => column);

  GeneratedColumn<double> get tauxChange => $composableBuilder(
    column: $table.tauxChange,
    builder: (column) => column,
  );

  GeneratedColumn<double> get montantXaf => $composableBuilder(
    column: $table.montantXaf,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$FacturesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FacturesTable,
          Facture,
          $$FacturesTableFilterComposer,
          $$FacturesTableOrderingComposer,
          $$FacturesTableAnnotationComposer,
          $$FacturesTableCreateCompanionBuilder,
          $$FacturesTableUpdateCompanionBuilder,
          (Facture, BaseReferences<_$AppDatabase, $FacturesTable, Facture>),
          Facture,
          PrefetchHooks Function()
        > {
  $$FacturesTableTableManager(_$AppDatabase db, $FacturesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FacturesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FacturesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FacturesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> clientId = const Value.absent(),
                Value<double?> montantTotal = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<List<dynamic>> produits = const Value.absent(),
                Value<Map<String, dynamic>> clientData = const Value.absent(),
                Value<Map<String, dynamic>?> reduction = const Value.absent(),
                Value<Map<String, dynamic>?> suplement = const Value.absent(),
                Value<String?> numero = const Value.absent(),
                Value<DateTime> dateEmission = const Value.absent(),
                Value<DateTime> dateEcheance = const Value.absent(),
                Value<String?> template = const Value.absent(),
                Value<String?> statut = const Value.absent(),
                Value<String?> devise = const Value.absent(),
                Value<double?> tauxChange = const Value.absent(),
                Value<double?> montantXaf = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FacturesCompanion(
                id: id,
                clientId: clientId,
                montantTotal: montantTotal,
                createdAt: createdAt,
                userId: userId,
                produits: produits,
                clientData: clientData,
                reduction: reduction,
                suplement: suplement,
                numero: numero,
                dateEmission: dateEmission,
                dateEcheance: dateEcheance,
                template: template,
                statut: statut,
                devise: devise,
                tauxChange: tauxChange,
                montantXaf: montantXaf,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String clientId,
                Value<double?> montantTotal = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required List<dynamic> produits,
                required Map<String, dynamic> clientData,
                Value<Map<String, dynamic>?> reduction = const Value.absent(),
                Value<Map<String, dynamic>?> suplement = const Value.absent(),
                Value<String?> numero = const Value.absent(),
                Value<DateTime> dateEmission = const Value.absent(),
                required DateTime dateEcheance,
                Value<String?> template = const Value.absent(),
                Value<String?> statut = const Value.absent(),
                Value<String?> devise = const Value.absent(),
                Value<double?> tauxChange = const Value.absent(),
                Value<double?> montantXaf = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FacturesCompanion.insert(
                id: id,
                clientId: clientId,
                montantTotal: montantTotal,
                createdAt: createdAt,
                userId: userId,
                produits: produits,
                clientData: clientData,
                reduction: reduction,
                suplement: suplement,
                numero: numero,
                dateEmission: dateEmission,
                dateEcheance: dateEcheance,
                template: template,
                statut: statut,
                devise: devise,
                tauxChange: tauxChange,
                montantXaf: montantXaf,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FacturesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FacturesTable,
      Facture,
      $$FacturesTableFilterComposer,
      $$FacturesTableOrderingComposer,
      $$FacturesTableAnnotationComposer,
      $$FacturesTableCreateCompanionBuilder,
      $$FacturesTableUpdateCompanionBuilder,
      (Facture, BaseReferences<_$AppDatabase, $FacturesTable, Facture>),
      Facture,
      PrefetchHooks Function()
    >;
typedef $$ClientsTableCreateCompanionBuilder =
    ClientsCompanion Function({
      required String id,
      required String nom,
      required String email,
      Value<String?> address,
      Value<String?> telephone,
      required String userId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });
typedef $$ClientsTableUpdateCompanionBuilder =
    ClientsCompanion Function({
      Value<String> id,
      Value<String> nom,
      Value<String> email,
      Value<String?> address,
      Value<String?> telephone,
      Value<String> userId,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<bool> isSynced,
      Value<bool> isDeleted,
      Value<int> rowid,
    });

class $$ClientsTableFilterComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get telephone => $composableBuilder(
    column: $table.telephone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ClientsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nom => $composableBuilder(
    column: $table.nom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get telephone => $composableBuilder(
    column: $table.telephone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ClientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClientsTable> {
  $$ClientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nom =>
      $composableBuilder(column: $table.nom, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get telephone =>
      $composableBuilder(column: $table.telephone, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);
}

class $$ClientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ClientsTable,
          Client,
          $$ClientsTableFilterComposer,
          $$ClientsTableOrderingComposer,
          $$ClientsTableAnnotationComposer,
          $$ClientsTableCreateCompanionBuilder,
          $$ClientsTableUpdateCompanionBuilder,
          (Client, BaseReferences<_$AppDatabase, $ClientsTable, Client>),
          Client,
          PrefetchHooks Function()
        > {
  $$ClientsTableTableManager(_$AppDatabase db, $ClientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nom = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> telephone = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientsCompanion(
                id: id,
                nom: nom,
                email: email,
                address: address,
                telephone: telephone,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nom,
                required String email,
                Value<String?> address = const Value.absent(),
                Value<String?> telephone = const Value.absent(),
                required String userId,
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClientsCompanion.insert(
                id: id,
                nom: nom,
                email: email,
                address: address,
                telephone: telephone,
                userId: userId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                isSynced: isSynced,
                isDeleted: isDeleted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ClientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ClientsTable,
      Client,
      $$ClientsTableFilterComposer,
      $$ClientsTableOrderingComposer,
      $$ClientsTableAnnotationComposer,
      $$ClientsTableCreateCompanionBuilder,
      $$ClientsTableUpdateCompanionBuilder,
      (Client, BaseReferences<_$AppDatabase, $ClientsTable, Client>),
      Client,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FacturesTableTableManager get factures =>
      $$FacturesTableTableManager(_db, _db.factures);
  $$ClientsTableTableManager get clients =>
      $$ClientsTableTableManager(_db, _db.clients);
}
