// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CampanhasTable extends Campanhas with TableInfo<$CampanhasTable, Campanha> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampanhasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mestreMeta = const VerificationMeta('mestre');
  @override
  late final GeneratedColumn<String> mestre = GeneratedColumn<String>(
    'mestre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, mestre, descricao, userId, updatedAt, deletedAt, syncStatus];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campanhas';
  @override
  VerificationContext validateIntegrity(Insertable<Campanha> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('mestre')) {
      context.handle(_mestreMeta, mestre.isAcceptableOrUnknown(data['mestre']!, _mestreMeta));
    } else if (isInserting) {
      context.missing(_mestreMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta, descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta, deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(_syncStatusMeta, syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Campanha map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Campanha(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      mestre: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}mestre'])!,
      descricao: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $CampanhasTable createAlias(String alias) {
    return $CampanhasTable(attachedDatabase, alias);
  }
}

class Campanha extends DataClass implements Insertable<Campanha> {
  final String id;
  final String nome;
  final String mestre;
  final String descricao;
  final String? userId;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  const Campanha({
    required this.id,
    required this.nome,
    required this.mestre,
    required this.descricao,
    this.userId,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    map['mestre'] = Variable<String>(mestre);
    map['descricao'] = Variable<String>(descricao);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  CampanhasCompanion toCompanion(bool nullToAbsent) {
    return CampanhasCompanion(
      id: Value(id),
      nome: Value(nome),
      mestre: Value(mestre),
      descricao: Value(descricao),
      userId: userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent ? const Value.absent() : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory Campanha.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Campanha(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      mestre: serializer.fromJson<String>(json['mestre']),
      descricao: serializer.fromJson<String>(json['descricao']),
      userId: serializer.fromJson<String?>(json['userId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'mestre': serializer.toJson<String>(mestre),
      'descricao': serializer.toJson<String>(descricao),
      'userId': serializer.toJson<String?>(userId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  Campanha copyWith({
    String? id,
    String? nome,
    String? mestre,
    String? descricao,
    Value<String?> userId = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
  }) => Campanha(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    mestre: mestre ?? this.mestre,
    descricao: descricao ?? this.descricao,
    userId: userId.present ? userId.value : this.userId,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  Campanha copyWithCompanion(CampanhasCompanion data) {
    return Campanha(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      mestre: data.mestre.present ? data.mestre.value : this.mestre,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      userId: data.userId.present ? data.userId.value : this.userId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Campanha(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('mestre: $mestre, ')
          ..write('descricao: $descricao, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, mestre, descricao, userId, updatedAt, deletedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Campanha &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.mestre == this.mestre &&
          other.descricao == this.descricao &&
          other.userId == this.userId &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class CampanhasCompanion extends UpdateCompanion<Campanha> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String> mestre;
  final Value<String> descricao;
  final Value<String?> userId;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const CampanhasCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.mestre = const Value.absent(),
    this.descricao = const Value.absent(),
    this.userId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CampanhasCompanion.insert({
    required String id,
    required String nome,
    required String mestre,
    this.descricao = const Value.absent(),
    this.userId = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nome = Value(nome),
       mestre = Value(mestre),
       updatedAt = Value(updatedAt);
  static Insertable<Campanha> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? mestre,
    Expression<String>? descricao,
    Expression<String>? userId,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (mestre != null) 'mestre': mestre,
      if (descricao != null) 'descricao': descricao,
      if (userId != null) 'user_id': userId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CampanhasCompanion copyWith({
    Value<String>? id,
    Value<String>? nome,
    Value<String>? mestre,
    Value<String>? descricao,
    Value<String?>? userId,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return CampanhasCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      mestre: mestre ?? this.mestre,
      descricao: descricao ?? this.descricao,
      userId: userId ?? this.userId,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (mestre.present) {
      map['mestre'] = Variable<String>(mestre.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampanhasCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('mestre: $mestre, ')
          ..write('descricao: $descricao, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonagensTable extends Personagens with TableInfo<$PersonagensTable, Personagem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonagensTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _campanhaIdMeta = const VerificationMeta('campanhaId');
  @override
  late final GeneratedColumn<String> campanhaId = GeneratedColumn<String>(
    'campanha_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conceitoMeta = const VerificationMeta('conceito');
  @override
  late final GeneratedColumn<String> conceito = GeneratedColumn<String>(
    'conceito',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tipoNenMeta = const VerificationMeta('tipoNen');
  @override
  late final GeneratedColumn<String> tipoNen = GeneratedColumn<String>(
    'tipo_nen',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atributo1Meta = const VerificationMeta('atributo1');
  @override
  late final GeneratedColumn<int> atributo1 = GeneratedColumn<int>(
    'atributo_1',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _atributo2Meta = const VerificationMeta('atributo2');
  @override
  late final GeneratedColumn<int> atributo2 = GeneratedColumn<int>(
    'atributo_2',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _atributo3Meta = const VerificationMeta('atributo3');
  @override
  late final GeneratedColumn<int> atributo3 = GeneratedColumn<int>(
    'atributo_3',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _atributo4Meta = const VerificationMeta('atributo4');
  @override
  late final GeneratedColumn<int> atributo4 = GeneratedColumn<int>(
    'atributo_4',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pontosDesenvolvimentoMeta = const VerificationMeta('pontosDesenvolvimento');
  @override
  late final GeneratedColumn<int> pontosDesenvolvimento = GeneratedColumn<int>(
    'pontos_desenvolvimento',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fotoPathMeta = const VerificationMeta('fotoPath');
  @override
  late final GeneratedColumn<String> fotoPath = GeneratedColumn<String>(
    'foto_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoUrlMeta = const VerificationMeta('fotoUrl');
  @override
  late final GeneratedColumn<String> fotoUrl = GeneratedColumn<String>(
    'foto_url',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    campanhaId,
    nome,
    conceito,
    tipoNen,
    atributo1,
    atributo2,
    atributo3,
    atributo4,
    pontosDesenvolvimento,
    fotoPath,
    fotoUrl,
    userId,
    updatedAt,
    deletedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personagens';
  @override
  VerificationContext validateIntegrity(Insertable<Personagem> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('campanha_id')) {
      context.handle(_campanhaIdMeta, campanhaId.isAcceptableOrUnknown(data['campanha_id']!, _campanhaIdMeta));
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('conceito')) {
      context.handle(_conceitoMeta, conceito.isAcceptableOrUnknown(data['conceito']!, _conceitoMeta));
    }
    if (data.containsKey('tipo_nen')) {
      context.handle(_tipoNenMeta, tipoNen.isAcceptableOrUnknown(data['tipo_nen']!, _tipoNenMeta));
    } else if (isInserting) {
      context.missing(_tipoNenMeta);
    }
    if (data.containsKey('atributo_1')) {
      context.handle(_atributo1Meta, atributo1.isAcceptableOrUnknown(data['atributo_1']!, _atributo1Meta));
    }
    if (data.containsKey('atributo_2')) {
      context.handle(_atributo2Meta, atributo2.isAcceptableOrUnknown(data['atributo_2']!, _atributo2Meta));
    }
    if (data.containsKey('atributo_3')) {
      context.handle(_atributo3Meta, atributo3.isAcceptableOrUnknown(data['atributo_3']!, _atributo3Meta));
    }
    if (data.containsKey('atributo_4')) {
      context.handle(_atributo4Meta, atributo4.isAcceptableOrUnknown(data['atributo_4']!, _atributo4Meta));
    }
    if (data.containsKey('pontos_desenvolvimento')) {
      context.handle(
        _pontosDesenvolvimentoMeta,
        pontosDesenvolvimento.isAcceptableOrUnknown(data['pontos_desenvolvimento']!, _pontosDesenvolvimentoMeta),
      );
    }
    if (data.containsKey('foto_path')) {
      context.handle(_fotoPathMeta, fotoPath.isAcceptableOrUnknown(data['foto_path']!, _fotoPathMeta));
    }
    if (data.containsKey('foto_url')) {
      context.handle(_fotoUrlMeta, fotoUrl.isAcceptableOrUnknown(data['foto_url']!, _fotoUrlMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta, deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(_syncStatusMeta, syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Personagem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Personagem(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      campanhaId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}campanha_id']),
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      conceito: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}conceito'])!,
      tipoNen: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}tipo_nen'])!,
      atributo1: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}atributo_1'])!,
      atributo2: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}atributo_2'])!,
      atributo3: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}atributo_3'])!,
      atributo4: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}atributo_4'])!,
      pontosDesenvolvimento: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pontos_desenvolvimento'],
      )!,
      fotoPath: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}foto_path']),
      fotoUrl: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}foto_url']),
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $PersonagensTable createAlias(String alias) {
    return $PersonagensTable(attachedDatabase, alias);
  }
}

class Personagem extends DataClass implements Insertable<Personagem> {
  final String id;
  final String? campanhaId;
  final String nome;
  final String conceito;
  final String tipoNen;
  final int atributo1;
  final int atributo2;
  final int atributo3;
  final int atributo4;
  final int pontosDesenvolvimento;
  final String? fotoPath;
  final String? fotoUrl;
  final String? userId;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  const Personagem({
    required this.id,
    this.campanhaId,
    required this.nome,
    required this.conceito,
    required this.tipoNen,
    required this.atributo1,
    required this.atributo2,
    required this.atributo3,
    required this.atributo4,
    required this.pontosDesenvolvimento,
    this.fotoPath,
    this.fotoUrl,
    this.userId,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || campanhaId != null) {
      map['campanha_id'] = Variable<String>(campanhaId);
    }
    map['nome'] = Variable<String>(nome);
    map['conceito'] = Variable<String>(conceito);
    map['tipo_nen'] = Variable<String>(tipoNen);
    map['atributo_1'] = Variable<int>(atributo1);
    map['atributo_2'] = Variable<int>(atributo2);
    map['atributo_3'] = Variable<int>(atributo3);
    map['atributo_4'] = Variable<int>(atributo4);
    map['pontos_desenvolvimento'] = Variable<int>(pontosDesenvolvimento);
    if (!nullToAbsent || fotoPath != null) {
      map['foto_path'] = Variable<String>(fotoPath);
    }
    if (!nullToAbsent || fotoUrl != null) {
      map['foto_url'] = Variable<String>(fotoUrl);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  PersonagensCompanion toCompanion(bool nullToAbsent) {
    return PersonagensCompanion(
      id: Value(id),
      campanhaId: campanhaId == null && nullToAbsent ? const Value.absent() : Value(campanhaId),
      nome: Value(nome),
      conceito: Value(conceito),
      tipoNen: Value(tipoNen),
      atributo1: Value(atributo1),
      atributo2: Value(atributo2),
      atributo3: Value(atributo3),
      atributo4: Value(atributo4),
      pontosDesenvolvimento: Value(pontosDesenvolvimento),
      fotoPath: fotoPath == null && nullToAbsent ? const Value.absent() : Value(fotoPath),
      fotoUrl: fotoUrl == null && nullToAbsent ? const Value.absent() : Value(fotoUrl),
      userId: userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent ? const Value.absent() : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory Personagem.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Personagem(
      id: serializer.fromJson<String>(json['id']),
      campanhaId: serializer.fromJson<String?>(json['campanhaId']),
      nome: serializer.fromJson<String>(json['nome']),
      conceito: serializer.fromJson<String>(json['conceito']),
      tipoNen: serializer.fromJson<String>(json['tipoNen']),
      atributo1: serializer.fromJson<int>(json['atributo1']),
      atributo2: serializer.fromJson<int>(json['atributo2']),
      atributo3: serializer.fromJson<int>(json['atributo3']),
      atributo4: serializer.fromJson<int>(json['atributo4']),
      pontosDesenvolvimento: serializer.fromJson<int>(json['pontosDesenvolvimento']),
      fotoPath: serializer.fromJson<String?>(json['fotoPath']),
      fotoUrl: serializer.fromJson<String?>(json['fotoUrl']),
      userId: serializer.fromJson<String?>(json['userId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'campanhaId': serializer.toJson<String?>(campanhaId),
      'nome': serializer.toJson<String>(nome),
      'conceito': serializer.toJson<String>(conceito),
      'tipoNen': serializer.toJson<String>(tipoNen),
      'atributo1': serializer.toJson<int>(atributo1),
      'atributo2': serializer.toJson<int>(atributo2),
      'atributo3': serializer.toJson<int>(atributo3),
      'atributo4': serializer.toJson<int>(atributo4),
      'pontosDesenvolvimento': serializer.toJson<int>(pontosDesenvolvimento),
      'fotoPath': serializer.toJson<String?>(fotoPath),
      'fotoUrl': serializer.toJson<String?>(fotoUrl),
      'userId': serializer.toJson<String?>(userId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  Personagem copyWith({
    String? id,
    Value<String?> campanhaId = const Value.absent(),
    String? nome,
    String? conceito,
    String? tipoNen,
    int? atributo1,
    int? atributo2,
    int? atributo3,
    int? atributo4,
    int? pontosDesenvolvimento,
    Value<String?> fotoPath = const Value.absent(),
    Value<String?> fotoUrl = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
  }) => Personagem(
    id: id ?? this.id,
    campanhaId: campanhaId.present ? campanhaId.value : this.campanhaId,
    nome: nome ?? this.nome,
    conceito: conceito ?? this.conceito,
    tipoNen: tipoNen ?? this.tipoNen,
    atributo1: atributo1 ?? this.atributo1,
    atributo2: atributo2 ?? this.atributo2,
    atributo3: atributo3 ?? this.atributo3,
    atributo4: atributo4 ?? this.atributo4,
    pontosDesenvolvimento: pontosDesenvolvimento ?? this.pontosDesenvolvimento,
    fotoPath: fotoPath.present ? fotoPath.value : this.fotoPath,
    fotoUrl: fotoUrl.present ? fotoUrl.value : this.fotoUrl,
    userId: userId.present ? userId.value : this.userId,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  Personagem copyWithCompanion(PersonagensCompanion data) {
    return Personagem(
      id: data.id.present ? data.id.value : this.id,
      campanhaId: data.campanhaId.present ? data.campanhaId.value : this.campanhaId,
      nome: data.nome.present ? data.nome.value : this.nome,
      conceito: data.conceito.present ? data.conceito.value : this.conceito,
      tipoNen: data.tipoNen.present ? data.tipoNen.value : this.tipoNen,
      atributo1: data.atributo1.present ? data.atributo1.value : this.atributo1,
      atributo2: data.atributo2.present ? data.atributo2.value : this.atributo2,
      atributo3: data.atributo3.present ? data.atributo3.value : this.atributo3,
      atributo4: data.atributo4.present ? data.atributo4.value : this.atributo4,
      pontosDesenvolvimento: data.pontosDesenvolvimento.present
          ? data.pontosDesenvolvimento.value
          : this.pontosDesenvolvimento,
      fotoPath: data.fotoPath.present ? data.fotoPath.value : this.fotoPath,
      fotoUrl: data.fotoUrl.present ? data.fotoUrl.value : this.fotoUrl,
      userId: data.userId.present ? data.userId.value : this.userId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Personagem(')
          ..write('id: $id, ')
          ..write('campanhaId: $campanhaId, ')
          ..write('nome: $nome, ')
          ..write('conceito: $conceito, ')
          ..write('tipoNen: $tipoNen, ')
          ..write('atributo1: $atributo1, ')
          ..write('atributo2: $atributo2, ')
          ..write('atributo3: $atributo3, ')
          ..write('atributo4: $atributo4, ')
          ..write('pontosDesenvolvimento: $pontosDesenvolvimento, ')
          ..write('fotoPath: $fotoPath, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    campanhaId,
    nome,
    conceito,
    tipoNen,
    atributo1,
    atributo2,
    atributo3,
    atributo4,
    pontosDesenvolvimento,
    fotoPath,
    fotoUrl,
    userId,
    updatedAt,
    deletedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Personagem &&
          other.id == this.id &&
          other.campanhaId == this.campanhaId &&
          other.nome == this.nome &&
          other.conceito == this.conceito &&
          other.tipoNen == this.tipoNen &&
          other.atributo1 == this.atributo1 &&
          other.atributo2 == this.atributo2 &&
          other.atributo3 == this.atributo3 &&
          other.atributo4 == this.atributo4 &&
          other.pontosDesenvolvimento == this.pontosDesenvolvimento &&
          other.fotoPath == this.fotoPath &&
          other.fotoUrl == this.fotoUrl &&
          other.userId == this.userId &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class PersonagensCompanion extends UpdateCompanion<Personagem> {
  final Value<String> id;
  final Value<String?> campanhaId;
  final Value<String> nome;
  final Value<String> conceito;
  final Value<String> tipoNen;
  final Value<int> atributo1;
  final Value<int> atributo2;
  final Value<int> atributo3;
  final Value<int> atributo4;
  final Value<int> pontosDesenvolvimento;
  final Value<String?> fotoPath;
  final Value<String?> fotoUrl;
  final Value<String?> userId;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const PersonagensCompanion({
    this.id = const Value.absent(),
    this.campanhaId = const Value.absent(),
    this.nome = const Value.absent(),
    this.conceito = const Value.absent(),
    this.tipoNen = const Value.absent(),
    this.atributo1 = const Value.absent(),
    this.atributo2 = const Value.absent(),
    this.atributo3 = const Value.absent(),
    this.atributo4 = const Value.absent(),
    this.pontosDesenvolvimento = const Value.absent(),
    this.fotoPath = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.userId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonagensCompanion.insert({
    required String id,
    this.campanhaId = const Value.absent(),
    required String nome,
    this.conceito = const Value.absent(),
    required String tipoNen,
    this.atributo1 = const Value.absent(),
    this.atributo2 = const Value.absent(),
    this.atributo3 = const Value.absent(),
    this.atributo4 = const Value.absent(),
    this.pontosDesenvolvimento = const Value.absent(),
    this.fotoPath = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.userId = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nome = Value(nome),
       tipoNen = Value(tipoNen),
       updatedAt = Value(updatedAt);
  static Insertable<Personagem> custom({
    Expression<String>? id,
    Expression<String>? campanhaId,
    Expression<String>? nome,
    Expression<String>? conceito,
    Expression<String>? tipoNen,
    Expression<int>? atributo1,
    Expression<int>? atributo2,
    Expression<int>? atributo3,
    Expression<int>? atributo4,
    Expression<int>? pontosDesenvolvimento,
    Expression<String>? fotoPath,
    Expression<String>? fotoUrl,
    Expression<String>? userId,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (campanhaId != null) 'campanha_id': campanhaId,
      if (nome != null) 'nome': nome,
      if (conceito != null) 'conceito': conceito,
      if (tipoNen != null) 'tipo_nen': tipoNen,
      if (atributo1 != null) 'atributo_1': atributo1,
      if (atributo2 != null) 'atributo_2': atributo2,
      if (atributo3 != null) 'atributo_3': atributo3,
      if (atributo4 != null) 'atributo_4': atributo4,
      if (pontosDesenvolvimento != null) 'pontos_desenvolvimento': pontosDesenvolvimento,
      if (fotoPath != null) 'foto_path': fotoPath,
      if (fotoUrl != null) 'foto_url': fotoUrl,
      if (userId != null) 'user_id': userId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonagensCompanion copyWith({
    Value<String>? id,
    Value<String?>? campanhaId,
    Value<String>? nome,
    Value<String>? conceito,
    Value<String>? tipoNen,
    Value<int>? atributo1,
    Value<int>? atributo2,
    Value<int>? atributo3,
    Value<int>? atributo4,
    Value<int>? pontosDesenvolvimento,
    Value<String?>? fotoPath,
    Value<String?>? fotoUrl,
    Value<String?>? userId,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return PersonagensCompanion(
      id: id ?? this.id,
      campanhaId: campanhaId ?? this.campanhaId,
      nome: nome ?? this.nome,
      conceito: conceito ?? this.conceito,
      tipoNen: tipoNen ?? this.tipoNen,
      atributo1: atributo1 ?? this.atributo1,
      atributo2: atributo2 ?? this.atributo2,
      atributo3: atributo3 ?? this.atributo3,
      atributo4: atributo4 ?? this.atributo4,
      pontosDesenvolvimento: pontosDesenvolvimento ?? this.pontosDesenvolvimento,
      fotoPath: fotoPath ?? this.fotoPath,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      userId: userId ?? this.userId,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (campanhaId.present) {
      map['campanha_id'] = Variable<String>(campanhaId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (conceito.present) {
      map['conceito'] = Variable<String>(conceito.value);
    }
    if (tipoNen.present) {
      map['tipo_nen'] = Variable<String>(tipoNen.value);
    }
    if (atributo1.present) {
      map['atributo_1'] = Variable<int>(atributo1.value);
    }
    if (atributo2.present) {
      map['atributo_2'] = Variable<int>(atributo2.value);
    }
    if (atributo3.present) {
      map['atributo_3'] = Variable<int>(atributo3.value);
    }
    if (atributo4.present) {
      map['atributo_4'] = Variable<int>(atributo4.value);
    }
    if (pontosDesenvolvimento.present) {
      map['pontos_desenvolvimento'] = Variable<int>(pontosDesenvolvimento.value);
    }
    if (fotoPath.present) {
      map['foto_path'] = Variable<String>(fotoPath.value);
    }
    if (fotoUrl.present) {
      map['foto_url'] = Variable<String>(fotoUrl.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonagensCompanion(')
          ..write('id: $id, ')
          ..write('campanhaId: $campanhaId, ')
          ..write('nome: $nome, ')
          ..write('conceito: $conceito, ')
          ..write('tipoNen: $tipoNen, ')
          ..write('atributo1: $atributo1, ')
          ..write('atributo2: $atributo2, ')
          ..write('atributo3: $atributo3, ')
          ..write('atributo4: $atributo4, ')
          ..write('pontosDesenvolvimento: $pontosDesenvolvimento, ')
          ..write('fotoPath: $fotoPath, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TecnicasNenTable extends TecnicasNen with TableInfo<$TecnicasNenTable, TecnicaNen> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TecnicasNenTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personagemIdMeta = const VerificationMeta('personagemId');
  @override
  late final GeneratedColumn<String> personagemId = GeneratedColumn<String>(
    'personagem_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _grauMeta = const VerificationMeta('grau');
  @override
  late final GeneratedColumn<int> grau = GeneratedColumn<int>(
    'grau',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _custoMeta = const VerificationMeta('custo');
  @override
  late final GeneratedColumn<int> custo = GeneratedColumn<int>(
    'custo',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    personagemId,
    nome,
    descricao,
    grau,
    custo,
    userId,
    updatedAt,
    deletedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tecnicas_nen';
  @override
  VerificationContext validateIntegrity(Insertable<TecnicaNen> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('personagem_id')) {
      context.handle(_personagemIdMeta, personagemId.isAcceptableOrUnknown(data['personagem_id']!, _personagemIdMeta));
    } else if (isInserting) {
      context.missing(_personagemIdMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta, descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('grau')) {
      context.handle(_grauMeta, grau.isAcceptableOrUnknown(data['grau']!, _grauMeta));
    }
    if (data.containsKey('custo')) {
      context.handle(_custoMeta, custo.isAcceptableOrUnknown(data['custo']!, _custoMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta, deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(_syncStatusMeta, syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TecnicaNen map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TecnicaNen(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      personagemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}personagem_id'])!,
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      descricao: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      grau: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}grau'])!,
      custo: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}custo'])!,
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $TecnicasNenTable createAlias(String alias) {
    return $TecnicasNenTable(attachedDatabase, alias);
  }
}

class TecnicaNen extends DataClass implements Insertable<TecnicaNen> {
  final String id;
  final String personagemId;
  final String nome;
  final String descricao;
  final int grau;
  final int custo;
  final String? userId;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  const TecnicaNen({
    required this.id,
    required this.personagemId,
    required this.nome,
    required this.descricao,
    required this.grau,
    required this.custo,
    this.userId,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['personagem_id'] = Variable<String>(personagemId);
    map['nome'] = Variable<String>(nome);
    map['descricao'] = Variable<String>(descricao);
    map['grau'] = Variable<int>(grau);
    map['custo'] = Variable<int>(custo);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  TecnicasNenCompanion toCompanion(bool nullToAbsent) {
    return TecnicasNenCompanion(
      id: Value(id),
      personagemId: Value(personagemId),
      nome: Value(nome),
      descricao: Value(descricao),
      grau: Value(grau),
      custo: Value(custo),
      userId: userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent ? const Value.absent() : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory TecnicaNen.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TecnicaNen(
      id: serializer.fromJson<String>(json['id']),
      personagemId: serializer.fromJson<String>(json['personagemId']),
      nome: serializer.fromJson<String>(json['nome']),
      descricao: serializer.fromJson<String>(json['descricao']),
      grau: serializer.fromJson<int>(json['grau']),
      custo: serializer.fromJson<int>(json['custo']),
      userId: serializer.fromJson<String?>(json['userId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personagemId': serializer.toJson<String>(personagemId),
      'nome': serializer.toJson<String>(nome),
      'descricao': serializer.toJson<String>(descricao),
      'grau': serializer.toJson<int>(grau),
      'custo': serializer.toJson<int>(custo),
      'userId': serializer.toJson<String?>(userId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  TecnicaNen copyWith({
    String? id,
    String? personagemId,
    String? nome,
    String? descricao,
    int? grau,
    int? custo,
    Value<String?> userId = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
  }) => TecnicaNen(
    id: id ?? this.id,
    personagemId: personagemId ?? this.personagemId,
    nome: nome ?? this.nome,
    descricao: descricao ?? this.descricao,
    grau: grau ?? this.grau,
    custo: custo ?? this.custo,
    userId: userId.present ? userId.value : this.userId,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  TecnicaNen copyWithCompanion(TecnicasNenCompanion data) {
    return TecnicaNen(
      id: data.id.present ? data.id.value : this.id,
      personagemId: data.personagemId.present ? data.personagemId.value : this.personagemId,
      nome: data.nome.present ? data.nome.value : this.nome,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      grau: data.grau.present ? data.grau.value : this.grau,
      custo: data.custo.present ? data.custo.value : this.custo,
      userId: data.userId.present ? data.userId.value : this.userId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TecnicaNen(')
          ..write('id: $id, ')
          ..write('personagemId: $personagemId, ')
          ..write('nome: $nome, ')
          ..write('descricao: $descricao, ')
          ..write('grau: $grau, ')
          ..write('custo: $custo, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, personagemId, nome, descricao, grau, custo, userId, updatedAt, deletedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TecnicaNen &&
          other.id == this.id &&
          other.personagemId == this.personagemId &&
          other.nome == this.nome &&
          other.descricao == this.descricao &&
          other.grau == this.grau &&
          other.custo == this.custo &&
          other.userId == this.userId &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class TecnicasNenCompanion extends UpdateCompanion<TecnicaNen> {
  final Value<String> id;
  final Value<String> personagemId;
  final Value<String> nome;
  final Value<String> descricao;
  final Value<int> grau;
  final Value<int> custo;
  final Value<String?> userId;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const TecnicasNenCompanion({
    this.id = const Value.absent(),
    this.personagemId = const Value.absent(),
    this.nome = const Value.absent(),
    this.descricao = const Value.absent(),
    this.grau = const Value.absent(),
    this.custo = const Value.absent(),
    this.userId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TecnicasNenCompanion.insert({
    required String id,
    required String personagemId,
    required String nome,
    this.descricao = const Value.absent(),
    this.grau = const Value.absent(),
    this.custo = const Value.absent(),
    this.userId = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       personagemId = Value(personagemId),
       nome = Value(nome),
       updatedAt = Value(updatedAt);
  static Insertable<TecnicaNen> custom({
    Expression<String>? id,
    Expression<String>? personagemId,
    Expression<String>? nome,
    Expression<String>? descricao,
    Expression<int>? grau,
    Expression<int>? custo,
    Expression<String>? userId,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personagemId != null) 'personagem_id': personagemId,
      if (nome != null) 'nome': nome,
      if (descricao != null) 'descricao': descricao,
      if (grau != null) 'grau': grau,
      if (custo != null) 'custo': custo,
      if (userId != null) 'user_id': userId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TecnicasNenCompanion copyWith({
    Value<String>? id,
    Value<String>? personagemId,
    Value<String>? nome,
    Value<String>? descricao,
    Value<int>? grau,
    Value<int>? custo,
    Value<String?>? userId,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return TecnicasNenCompanion(
      id: id ?? this.id,
      personagemId: personagemId ?? this.personagemId,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      grau: grau ?? this.grau,
      custo: custo ?? this.custo,
      userId: userId ?? this.userId,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (personagemId.present) {
      map['personagem_id'] = Variable<String>(personagemId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (grau.present) {
      map['grau'] = Variable<int>(grau.value);
    }
    if (custo.present) {
      map['custo'] = Variable<int>(custo.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TecnicasNenCompanion(')
          ..write('id: $id, ')
          ..write('personagemId: $personagemId, ')
          ..write('nome: $nome, ')
          ..write('descricao: $descricao, ')
          ..write('grau: $grau, ')
          ..write('custo: $custo, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TracosTable extends Tracos with TableInfo<$TracosTable, Traco> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TracosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _efeitoMeta = const VerificationMeta('efeito');
  @override
  late final GeneratedColumn<String> efeito = GeneratedColumn<String>(
    'efeito',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, nome, descricao, efeito, userId, updatedAt, deletedAt, syncStatus];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracos';
  @override
  VerificationContext validateIntegrity(Insertable<Traco> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta, descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('efeito')) {
      context.handle(_efeitoMeta, efeito.isAcceptableOrUnknown(data['efeito']!, _efeitoMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta, deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(_syncStatusMeta, syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Traco map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Traco(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      descricao: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      efeito: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}efeito'])!,
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $TracosTable createAlias(String alias) {
    return $TracosTable(attachedDatabase, alias);
  }
}

class Traco extends DataClass implements Insertable<Traco> {
  final String id;
  final String nome;
  final String descricao;
  final String efeito;
  final String? userId;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  const Traco({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.efeito,
    this.userId,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nome'] = Variable<String>(nome);
    map['descricao'] = Variable<String>(descricao);
    map['efeito'] = Variable<String>(efeito);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  TracosCompanion toCompanion(bool nullToAbsent) {
    return TracosCompanion(
      id: Value(id),
      nome: Value(nome),
      descricao: Value(descricao),
      efeito: Value(efeito),
      userId: userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent ? const Value.absent() : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory Traco.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Traco(
      id: serializer.fromJson<String>(json['id']),
      nome: serializer.fromJson<String>(json['nome']),
      descricao: serializer.fromJson<String>(json['descricao']),
      efeito: serializer.fromJson<String>(json['efeito']),
      userId: serializer.fromJson<String?>(json['userId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nome': serializer.toJson<String>(nome),
      'descricao': serializer.toJson<String>(descricao),
      'efeito': serializer.toJson<String>(efeito),
      'userId': serializer.toJson<String?>(userId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  Traco copyWith({
    String? id,
    String? nome,
    String? descricao,
    String? efeito,
    Value<String?> userId = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
  }) => Traco(
    id: id ?? this.id,
    nome: nome ?? this.nome,
    descricao: descricao ?? this.descricao,
    efeito: efeito ?? this.efeito,
    userId: userId.present ? userId.value : this.userId,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  Traco copyWithCompanion(TracosCompanion data) {
    return Traco(
      id: data.id.present ? data.id.value : this.id,
      nome: data.nome.present ? data.nome.value : this.nome,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      efeito: data.efeito.present ? data.efeito.value : this.efeito,
      userId: data.userId.present ? data.userId.value : this.userId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Traco(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('descricao: $descricao, ')
          ..write('efeito: $efeito, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nome, descricao, efeito, userId, updatedAt, deletedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Traco &&
          other.id == this.id &&
          other.nome == this.nome &&
          other.descricao == this.descricao &&
          other.efeito == this.efeito &&
          other.userId == this.userId &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class TracosCompanion extends UpdateCompanion<Traco> {
  final Value<String> id;
  final Value<String> nome;
  final Value<String> descricao;
  final Value<String> efeito;
  final Value<String?> userId;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const TracosCompanion({
    this.id = const Value.absent(),
    this.nome = const Value.absent(),
    this.descricao = const Value.absent(),
    this.efeito = const Value.absent(),
    this.userId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TracosCompanion.insert({
    required String id,
    required String nome,
    this.descricao = const Value.absent(),
    this.efeito = const Value.absent(),
    this.userId = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nome = Value(nome),
       updatedAt = Value(updatedAt);
  static Insertable<Traco> custom({
    Expression<String>? id,
    Expression<String>? nome,
    Expression<String>? descricao,
    Expression<String>? efeito,
    Expression<String>? userId,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nome != null) 'nome': nome,
      if (descricao != null) 'descricao': descricao,
      if (efeito != null) 'efeito': efeito,
      if (userId != null) 'user_id': userId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TracosCompanion copyWith({
    Value<String>? id,
    Value<String>? nome,
    Value<String>? descricao,
    Value<String>? efeito,
    Value<String?>? userId,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return TracosCompanion(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      efeito: efeito ?? this.efeito,
      userId: userId ?? this.userId,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (efeito.present) {
      map['efeito'] = Variable<String>(efeito.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TracosCompanion(')
          ..write('id: $id, ')
          ..write('nome: $nome, ')
          ..write('descricao: $descricao, ')
          ..write('efeito: $efeito, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersonagemTracosTable extends PersonagemTracos with TableInfo<$PersonagemTracosTable, PersonagemTraco> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersonagemTracosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _personagemIdMeta = const VerificationMeta('personagemId');
  @override
  late final GeneratedColumn<String> personagemId = GeneratedColumn<String>(
    'personagem_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tracoIdMeta = const VerificationMeta('tracoId');
  @override
  late final GeneratedColumn<String> tracoId = GeneratedColumn<String>(
    'traco_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  @override
  List<GeneratedColumn> get $columns => [personagemId, tracoId, userId, updatedAt, deletedAt, syncStatus];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'personagem_tracos';
  @override
  VerificationContext validateIntegrity(Insertable<PersonagemTraco> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('personagem_id')) {
      context.handle(_personagemIdMeta, personagemId.isAcceptableOrUnknown(data['personagem_id']!, _personagemIdMeta));
    } else if (isInserting) {
      context.missing(_personagemIdMeta);
    }
    if (data.containsKey('traco_id')) {
      context.handle(_tracoIdMeta, tracoId.isAcceptableOrUnknown(data['traco_id']!, _tracoIdMeta));
    } else if (isInserting) {
      context.missing(_tracoIdMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta, deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(_syncStatusMeta, syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {personagemId, tracoId};
  @override
  PersonagemTraco map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersonagemTraco(
      personagemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}personagem_id'])!,
      tracoId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}traco_id'])!,
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $PersonagemTracosTable createAlias(String alias) {
    return $PersonagemTracosTable(attachedDatabase, alias);
  }
}

class PersonagemTraco extends DataClass implements Insertable<PersonagemTraco> {
  final String personagemId;
  final String tracoId;
  final String? userId;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  const PersonagemTraco({
    required this.personagemId,
    required this.tracoId,
    this.userId,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['personagem_id'] = Variable<String>(personagemId);
    map['traco_id'] = Variable<String>(tracoId);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  PersonagemTracosCompanion toCompanion(bool nullToAbsent) {
    return PersonagemTracosCompanion(
      personagemId: Value(personagemId),
      tracoId: Value(tracoId),
      userId: userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent ? const Value.absent() : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory PersonagemTraco.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersonagemTraco(
      personagemId: serializer.fromJson<String>(json['personagemId']),
      tracoId: serializer.fromJson<String>(json['tracoId']),
      userId: serializer.fromJson<String?>(json['userId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'personagemId': serializer.toJson<String>(personagemId),
      'tracoId': serializer.toJson<String>(tracoId),
      'userId': serializer.toJson<String?>(userId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  PersonagemTraco copyWith({
    String? personagemId,
    String? tracoId,
    Value<String?> userId = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
  }) => PersonagemTraco(
    personagemId: personagemId ?? this.personagemId,
    tracoId: tracoId ?? this.tracoId,
    userId: userId.present ? userId.value : this.userId,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  PersonagemTraco copyWithCompanion(PersonagemTracosCompanion data) {
    return PersonagemTraco(
      personagemId: data.personagemId.present ? data.personagemId.value : this.personagemId,
      tracoId: data.tracoId.present ? data.tracoId.value : this.tracoId,
      userId: data.userId.present ? data.userId.value : this.userId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersonagemTraco(')
          ..write('personagemId: $personagemId, ')
          ..write('tracoId: $tracoId, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(personagemId, tracoId, userId, updatedAt, deletedAt, syncStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersonagemTraco &&
          other.personagemId == this.personagemId &&
          other.tracoId == this.tracoId &&
          other.userId == this.userId &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class PersonagemTracosCompanion extends UpdateCompanion<PersonagemTraco> {
  final Value<String> personagemId;
  final Value<String> tracoId;
  final Value<String?> userId;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const PersonagemTracosCompanion({
    this.personagemId = const Value.absent(),
    this.tracoId = const Value.absent(),
    this.userId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersonagemTracosCompanion.insert({
    required String personagemId,
    required String tracoId,
    this.userId = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : personagemId = Value(personagemId),
       tracoId = Value(tracoId),
       updatedAt = Value(updatedAt);
  static Insertable<PersonagemTraco> custom({
    Expression<String>? personagemId,
    Expression<String>? tracoId,
    Expression<String>? userId,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (personagemId != null) 'personagem_id': personagemId,
      if (tracoId != null) 'traco_id': tracoId,
      if (userId != null) 'user_id': userId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersonagemTracosCompanion copyWith({
    Value<String>? personagemId,
    Value<String>? tracoId,
    Value<String?>? userId,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return PersonagemTracosCompanion(
      personagemId: personagemId ?? this.personagemId,
      tracoId: tracoId ?? this.tracoId,
      userId: userId ?? this.userId,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (personagemId.present) {
      map['personagem_id'] = Variable<String>(personagemId.value);
    }
    if (tracoId.present) {
      map['traco_id'] = Variable<String>(tracoId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersonagemTracosCompanion(')
          ..write('personagemId: $personagemId, ')
          ..write('tracoId: $tracoId, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItensTable extends Itens with TableInfo<$ItensTable, Item> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItensTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personagemIdMeta = const VerificationMeta('personagemId');
  @override
  late final GeneratedColumn<String> personagemId = GeneratedColumn<String>(
    'personagem_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantidadeMeta = const VerificationMeta('quantidade');
  @override
  late final GeneratedColumn<int> quantidade = GeneratedColumn<int>(
    'quantidade',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta('descricao');
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _fotoPathMeta = const VerificationMeta('fotoPath');
  @override
  late final GeneratedColumn<String> fotoPath = GeneratedColumn<String>(
    'foto_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoUrlMeta = const VerificationMeta('fotoUrl');
  @override
  late final GeneratedColumn<String> fotoUrl = GeneratedColumn<String>(
    'foto_url',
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
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta('deletedAt');
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta('syncStatus');
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pendente'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    personagemId,
    nome,
    quantidade,
    descricao,
    fotoPath,
    fotoUrl,
    userId,
    updatedAt,
    deletedAt,
    syncStatus,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'itens';
  @override
  VerificationContext validateIntegrity(Insertable<Item> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('personagem_id')) {
      context.handle(_personagemIdMeta, personagemId.isAcceptableOrUnknown(data['personagem_id']!, _personagemIdMeta));
    } else if (isInserting) {
      context.missing(_personagemIdMeta);
    }
    if (data.containsKey('nome')) {
      context.handle(_nomeMeta, nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta));
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('quantidade')) {
      context.handle(_quantidadeMeta, quantidade.isAcceptableOrUnknown(data['quantidade']!, _quantidadeMeta));
    }
    if (data.containsKey('descricao')) {
      context.handle(_descricaoMeta, descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta));
    }
    if (data.containsKey('foto_path')) {
      context.handle(_fotoPathMeta, fotoPath.isAcceptableOrUnknown(data['foto_path']!, _fotoPathMeta));
    }
    if (data.containsKey('foto_url')) {
      context.handle(_fotoUrlMeta, fotoUrl.isAcceptableOrUnknown(data['foto_url']!, _fotoUrlMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(_userIdMeta, userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(_deletedAtMeta, deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta));
    }
    if (data.containsKey('sync_status')) {
      context.handle(_syncStatusMeta, syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Item map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Item(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      personagemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}personagem_id'])!,
      nome: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}nome'])!,
      quantidade: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}quantidade'])!,
      descricao: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}descricao'])!,
      fotoPath: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}foto_path']),
      fotoUrl: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}foto_url']),
      userId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}user_id']),
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
      deletedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}deleted_at']),
      syncStatus: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}sync_status'])!,
    );
  }

  @override
  $ItensTable createAlias(String alias) {
    return $ItensTable(attachedDatabase, alias);
  }
}

class Item extends DataClass implements Insertable<Item> {
  final String id;
  final String personagemId;
  final String nome;
  final int quantidade;
  final String descricao;
  final String? fotoPath;
  final String? fotoUrl;
  final String? userId;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String syncStatus;
  const Item({
    required this.id,
    required this.personagemId,
    required this.nome,
    required this.quantidade,
    required this.descricao,
    this.fotoPath,
    this.fotoUrl,
    this.userId,
    required this.updatedAt,
    this.deletedAt,
    required this.syncStatus,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['personagem_id'] = Variable<String>(personagemId);
    map['nome'] = Variable<String>(nome);
    map['quantidade'] = Variable<int>(quantidade);
    map['descricao'] = Variable<String>(descricao);
    if (!nullToAbsent || fotoPath != null) {
      map['foto_path'] = Variable<String>(fotoPath);
    }
    if (!nullToAbsent || fotoUrl != null) {
      map['foto_url'] = Variable<String>(fotoUrl);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['sync_status'] = Variable<String>(syncStatus);
    return map;
  }

  ItensCompanion toCompanion(bool nullToAbsent) {
    return ItensCompanion(
      id: Value(id),
      personagemId: Value(personagemId),
      nome: Value(nome),
      quantidade: Value(quantidade),
      descricao: Value(descricao),
      fotoPath: fotoPath == null && nullToAbsent ? const Value.absent() : Value(fotoPath),
      fotoUrl: fotoUrl == null && nullToAbsent ? const Value.absent() : Value(fotoUrl),
      userId: userId == null && nullToAbsent ? const Value.absent() : Value(userId),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent ? const Value.absent() : Value(deletedAt),
      syncStatus: Value(syncStatus),
    );
  }

  factory Item.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Item(
      id: serializer.fromJson<String>(json['id']),
      personagemId: serializer.fromJson<String>(json['personagemId']),
      nome: serializer.fromJson<String>(json['nome']),
      quantidade: serializer.fromJson<int>(json['quantidade']),
      descricao: serializer.fromJson<String>(json['descricao']),
      fotoPath: serializer.fromJson<String?>(json['fotoPath']),
      fotoUrl: serializer.fromJson<String?>(json['fotoUrl']),
      userId: serializer.fromJson<String?>(json['userId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'personagemId': serializer.toJson<String>(personagemId),
      'nome': serializer.toJson<String>(nome),
      'quantidade': serializer.toJson<int>(quantidade),
      'descricao': serializer.toJson<String>(descricao),
      'fotoPath': serializer.toJson<String?>(fotoPath),
      'fotoUrl': serializer.toJson<String?>(fotoUrl),
      'userId': serializer.toJson<String?>(userId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'syncStatus': serializer.toJson<String>(syncStatus),
    };
  }

  Item copyWith({
    String? id,
    String? personagemId,
    String? nome,
    int? quantidade,
    String? descricao,
    Value<String?> fotoPath = const Value.absent(),
    Value<String?> fotoUrl = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    String? syncStatus,
  }) => Item(
    id: id ?? this.id,
    personagemId: personagemId ?? this.personagemId,
    nome: nome ?? this.nome,
    quantidade: quantidade ?? this.quantidade,
    descricao: descricao ?? this.descricao,
    fotoPath: fotoPath.present ? fotoPath.value : this.fotoPath,
    fotoUrl: fotoUrl.present ? fotoUrl.value : this.fotoUrl,
    userId: userId.present ? userId.value : this.userId,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    syncStatus: syncStatus ?? this.syncStatus,
  );
  Item copyWithCompanion(ItensCompanion data) {
    return Item(
      id: data.id.present ? data.id.value : this.id,
      personagemId: data.personagemId.present ? data.personagemId.value : this.personagemId,
      nome: data.nome.present ? data.nome.value : this.nome,
      quantidade: data.quantidade.present ? data.quantidade.value : this.quantidade,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      fotoPath: data.fotoPath.present ? data.fotoPath.value : this.fotoPath,
      fotoUrl: data.fotoUrl.present ? data.fotoUrl.value : this.fotoUrl,
      userId: data.userId.present ? data.userId.value : this.userId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      syncStatus: data.syncStatus.present ? data.syncStatus.value : this.syncStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Item(')
          ..write('id: $id, ')
          ..write('personagemId: $personagemId, ')
          ..write('nome: $nome, ')
          ..write('quantidade: $quantidade, ')
          ..write('descricao: $descricao, ')
          ..write('fotoPath: $fotoPath, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    personagemId,
    nome,
    quantidade,
    descricao,
    fotoPath,
    fotoUrl,
    userId,
    updatedAt,
    deletedAt,
    syncStatus,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Item &&
          other.id == this.id &&
          other.personagemId == this.personagemId &&
          other.nome == this.nome &&
          other.quantidade == this.quantidade &&
          other.descricao == this.descricao &&
          other.fotoPath == this.fotoPath &&
          other.fotoUrl == this.fotoUrl &&
          other.userId == this.userId &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.syncStatus == this.syncStatus);
}

class ItensCompanion extends UpdateCompanion<Item> {
  final Value<String> id;
  final Value<String> personagemId;
  final Value<String> nome;
  final Value<int> quantidade;
  final Value<String> descricao;
  final Value<String?> fotoPath;
  final Value<String?> fotoUrl;
  final Value<String?> userId;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<String> syncStatus;
  final Value<int> rowid;
  const ItensCompanion({
    this.id = const Value.absent(),
    this.personagemId = const Value.absent(),
    this.nome = const Value.absent(),
    this.quantidade = const Value.absent(),
    this.descricao = const Value.absent(),
    this.fotoPath = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.userId = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItensCompanion.insert({
    required String id,
    required String personagemId,
    required String nome,
    this.quantidade = const Value.absent(),
    this.descricao = const Value.absent(),
    this.fotoPath = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.userId = const Value.absent(),
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       personagemId = Value(personagemId),
       nome = Value(nome),
       updatedAt = Value(updatedAt);
  static Insertable<Item> custom({
    Expression<String>? id,
    Expression<String>? personagemId,
    Expression<String>? nome,
    Expression<int>? quantidade,
    Expression<String>? descricao,
    Expression<String>? fotoPath,
    Expression<String>? fotoUrl,
    Expression<String>? userId,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<String>? syncStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (personagemId != null) 'personagem_id': personagemId,
      if (nome != null) 'nome': nome,
      if (quantidade != null) 'quantidade': quantidade,
      if (descricao != null) 'descricao': descricao,
      if (fotoPath != null) 'foto_path': fotoPath,
      if (fotoUrl != null) 'foto_url': fotoUrl,
      if (userId != null) 'user_id': userId,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItensCompanion copyWith({
    Value<String>? id,
    Value<String>? personagemId,
    Value<String>? nome,
    Value<int>? quantidade,
    Value<String>? descricao,
    Value<String?>? fotoPath,
    Value<String?>? fotoUrl,
    Value<String?>? userId,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<String>? syncStatus,
    Value<int>? rowid,
  }) {
    return ItensCompanion(
      id: id ?? this.id,
      personagemId: personagemId ?? this.personagemId,
      nome: nome ?? this.nome,
      quantidade: quantidade ?? this.quantidade,
      descricao: descricao ?? this.descricao,
      fotoPath: fotoPath ?? this.fotoPath,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      userId: userId ?? this.userId,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (personagemId.present) {
      map['personagem_id'] = Variable<String>(personagemId.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (quantidade.present) {
      map['quantidade'] = Variable<int>(quantidade.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (fotoPath.present) {
      map['foto_path'] = Variable<String>(fotoPath.value);
    }
    if (fotoUrl.present) {
      map['foto_url'] = Variable<String>(fotoUrl.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItensCompanion(')
          ..write('id: $id, ')
          ..write('personagemId: $personagemId, ')
          ..write('nome: $nome, ')
          ..write('quantidade: $quantidade, ')
          ..write('descricao: $descricao, ')
          ..write('fotoPath: $fotoPath, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('userId: $userId, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CampanhasTable campanhas = $CampanhasTable(this);
  late final $PersonagensTable personagens = $PersonagensTable(this);
  late final $TecnicasNenTable tecnicasNen = $TecnicasNenTable(this);
  late final $TracosTable tracos = $TracosTable(this);
  late final $PersonagemTracosTable personagemTracos = $PersonagemTracosTable(this);
  late final $ItensTable itens = $ItensTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    campanhas,
    personagens,
    tecnicasNen,
    tracos,
    personagemTracos,
    itens,
  ];
  @override
  DriftDatabaseOptions get options => const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $$CampanhasTableCreateCompanionBuilder = CampanhasCompanion Function({
  required String id,
  required String nome,
  required String mestre,
  Value<String> descricao,
  Value<String?> userId,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$CampanhasTableUpdateCompanionBuilder = CampanhasCompanion Function({
  Value<String> id,
  Value<String> nome,
  Value<String> mestre,
  Value<String> descricao,
  Value<String?> userId,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$CampanhasTableFilterComposer extends Composer<_$AppDatabase, $CampanhasTable> {
  $$CampanhasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mestre =>
      $composableBuilder(column: $table.mestre, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$CampanhasTableOrderingComposer extends Composer<_$AppDatabase, $CampanhasTable> {
  $$CampanhasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mestre =>
      $composableBuilder(column: $table.mestre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$CampanhasTableAnnotationComposer extends Composer<_$AppDatabase, $CampanhasTable> {
  $$CampanhasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get mestre => $composableBuilder(column: $table.mestre, builder: (column) => column);

  GeneratedColumn<String> get descricao => $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(column: $table.syncStatus, builder: (column) => column);
}

class $$CampanhasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampanhasTable,
          Campanha,
          $$CampanhasTableFilterComposer,
          $$CampanhasTableOrderingComposer,
          $$CampanhasTableAnnotationComposer,
          $$CampanhasTableCreateCompanionBuilder,
          $$CampanhasTableUpdateCompanionBuilder,
          (Campanha, BaseReferences<_$AppDatabase, $CampanhasTable, Campanha>),
          Campanha,
          PrefetchHooks Function()
        > {
  $$CampanhasTableTableManager(_$AppDatabase db, $CampanhasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CampanhasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CampanhasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CampanhasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> mestre = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CampanhasCompanion(
                id: id,
                nome: nome,
                mestre: mestre,
                descricao: descricao,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nome,
                required String mestre,
                Value<String> descricao = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CampanhasCompanion.insert(
                id: id,
                nome: nome,
                mestre: mestre,
                descricao: descricao,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CampanhasTable, Campanha>(table),
                  BaseReferences<_$AppDatabase, $CampanhasTable, Campanha>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CampanhasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampanhasTable,
      Campanha,
      $$CampanhasTableFilterComposer,
      $$CampanhasTableOrderingComposer,
      $$CampanhasTableAnnotationComposer,
      $$CampanhasTableCreateCompanionBuilder,
      $$CampanhasTableUpdateCompanionBuilder,
      (Campanha, BaseReferences<_$AppDatabase, $CampanhasTable, Campanha>),
      Campanha,
      PrefetchHooks Function()
    >;
typedef $$PersonagensTableCreateCompanionBuilder = PersonagensCompanion Function({
  required String id,
  Value<String?> campanhaId,
  required String nome,
  Value<String> conceito,
  required String tipoNen,
  Value<int> atributo1,
  Value<int> atributo2,
  Value<int> atributo3,
  Value<int> atributo4,
  Value<int> pontosDesenvolvimento,
  Value<String?> fotoPath,
  Value<String?> fotoUrl,
  Value<String?> userId,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$PersonagensTableUpdateCompanionBuilder = PersonagensCompanion Function({
  Value<String> id,
  Value<String?> campanhaId,
  Value<String> nome,
  Value<String> conceito,
  Value<String> tipoNen,
  Value<int> atributo1,
  Value<int> atributo2,
  Value<int> atributo3,
  Value<int> atributo4,
  Value<int> pontosDesenvolvimento,
  Value<String?> fotoPath,
  Value<String?> fotoUrl,
  Value<String?> userId,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$PersonagensTableFilterComposer extends Composer<_$AppDatabase, $PersonagensTable> {
  $$PersonagensTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get campanhaId =>
      $composableBuilder(column: $table.campanhaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get conceito =>
      $composableBuilder(column: $table.conceito, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tipoNen =>
      $composableBuilder(column: $table.tipoNen, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get atributo1 =>
      $composableBuilder(column: $table.atributo1, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get atributo2 =>
      $composableBuilder(column: $table.atributo2, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get atributo3 =>
      $composableBuilder(column: $table.atributo3, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get atributo4 =>
      $composableBuilder(column: $table.atributo4, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get pontosDesenvolvimento =>
      $composableBuilder(column: $table.pontosDesenvolvimento, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fotoPath =>
      $composableBuilder(column: $table.fotoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$PersonagensTableOrderingComposer extends Composer<_$AppDatabase, $PersonagensTable> {
  $$PersonagensTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get campanhaId =>
      $composableBuilder(column: $table.campanhaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get conceito =>
      $composableBuilder(column: $table.conceito, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tipoNen =>
      $composableBuilder(column: $table.tipoNen, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get atributo1 =>
      $composableBuilder(column: $table.atributo1, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get atributo2 =>
      $composableBuilder(column: $table.atributo2, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get atributo3 =>
      $composableBuilder(column: $table.atributo3, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get atributo4 =>
      $composableBuilder(column: $table.atributo4, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get pontosDesenvolvimento =>
      $composableBuilder(column: $table.pontosDesenvolvimento, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fotoPath =>
      $composableBuilder(column: $table.fotoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$PersonagensTableAnnotationComposer extends Composer<_$AppDatabase, $PersonagensTable> {
  $$PersonagensTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get campanhaId => $composableBuilder(column: $table.campanhaId, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get conceito => $composableBuilder(column: $table.conceito, builder: (column) => column);

  GeneratedColumn<String> get tipoNen => $composableBuilder(column: $table.tipoNen, builder: (column) => column);

  GeneratedColumn<int> get atributo1 => $composableBuilder(column: $table.atributo1, builder: (column) => column);

  GeneratedColumn<int> get atributo2 => $composableBuilder(column: $table.atributo2, builder: (column) => column);

  GeneratedColumn<int> get atributo3 => $composableBuilder(column: $table.atributo3, builder: (column) => column);

  GeneratedColumn<int> get atributo4 => $composableBuilder(column: $table.atributo4, builder: (column) => column);

  GeneratedColumn<int> get pontosDesenvolvimento =>
      $composableBuilder(column: $table.pontosDesenvolvimento, builder: (column) => column);

  GeneratedColumn<String> get fotoPath => $composableBuilder(column: $table.fotoPath, builder: (column) => column);

  GeneratedColumn<String> get fotoUrl => $composableBuilder(column: $table.fotoUrl, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(column: $table.syncStatus, builder: (column) => column);
}

class $$PersonagensTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonagensTable,
          Personagem,
          $$PersonagensTableFilterComposer,
          $$PersonagensTableOrderingComposer,
          $$PersonagensTableAnnotationComposer,
          $$PersonagensTableCreateCompanionBuilder,
          $$PersonagensTableUpdateCompanionBuilder,
          (Personagem, BaseReferences<_$AppDatabase, $PersonagensTable, Personagem>),
          Personagem,
          PrefetchHooks Function()
        > {
  $$PersonagensTableTableManager(_$AppDatabase db, $PersonagensTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PersonagensTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PersonagensTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PersonagensTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> campanhaId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> conceito = const Value.absent(),
                Value<String> tipoNen = const Value.absent(),
                Value<int> atributo1 = const Value.absent(),
                Value<int> atributo2 = const Value.absent(),
                Value<int> atributo3 = const Value.absent(),
                Value<int> atributo4 = const Value.absent(),
                Value<int> pontosDesenvolvimento = const Value.absent(),
                Value<String?> fotoPath = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonagensCompanion(
                id: id,
                campanhaId: campanhaId,
                nome: nome,
                conceito: conceito,
                tipoNen: tipoNen,
                atributo1: atributo1,
                atributo2: atributo2,
                atributo3: atributo3,
                atributo4: atributo4,
                pontosDesenvolvimento: pontosDesenvolvimento,
                fotoPath: fotoPath,
                fotoUrl: fotoUrl,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> campanhaId = const Value.absent(),
                required String nome,
                Value<String> conceito = const Value.absent(),
                required String tipoNen,
                Value<int> atributo1 = const Value.absent(),
                Value<int> atributo2 = const Value.absent(),
                Value<int> atributo3 = const Value.absent(),
                Value<int> atributo4 = const Value.absent(),
                Value<int> pontosDesenvolvimento = const Value.absent(),
                Value<String?> fotoPath = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonagensCompanion.insert(
                id: id,
                campanhaId: campanhaId,
                nome: nome,
                conceito: conceito,
                tipoNen: tipoNen,
                atributo1: atributo1,
                atributo2: atributo2,
                atributo3: atributo3,
                atributo4: atributo4,
                pontosDesenvolvimento: pontosDesenvolvimento,
                fotoPath: fotoPath,
                fotoUrl: fotoUrl,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PersonagensTable, Personagem>(table),
                  BaseReferences<_$AppDatabase, $PersonagensTable, Personagem>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PersonagensTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonagensTable,
      Personagem,
      $$PersonagensTableFilterComposer,
      $$PersonagensTableOrderingComposer,
      $$PersonagensTableAnnotationComposer,
      $$PersonagensTableCreateCompanionBuilder,
      $$PersonagensTableUpdateCompanionBuilder,
      (Personagem, BaseReferences<_$AppDatabase, $PersonagensTable, Personagem>),
      Personagem,
      PrefetchHooks Function()
    >;
typedef $$TecnicasNenTableCreateCompanionBuilder = TecnicasNenCompanion Function({
  required String id,
  required String personagemId,
  required String nome,
  Value<String> descricao,
  Value<int> grau,
  Value<int> custo,
  Value<String?> userId,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$TecnicasNenTableUpdateCompanionBuilder = TecnicasNenCompanion Function({
  Value<String> id,
  Value<String> personagemId,
  Value<String> nome,
  Value<String> descricao,
  Value<int> grau,
  Value<int> custo,
  Value<String?> userId,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$TecnicasNenTableFilterComposer extends Composer<_$AppDatabase, $TecnicasNenTable> {
  $$TecnicasNenTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get grau => $composableBuilder(column: $table.grau, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get custo => $composableBuilder(column: $table.custo, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$TecnicasNenTableOrderingComposer extends Composer<_$AppDatabase, $TecnicasNenTable> {
  $$TecnicasNenTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get grau =>
      $composableBuilder(column: $table.grau, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get custo =>
      $composableBuilder(column: $table.custo, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$TecnicasNenTableAnnotationComposer extends Composer<_$AppDatabase, $TecnicasNenTable> {
  $$TecnicasNenTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get descricao => $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<int> get grau => $composableBuilder(column: $table.grau, builder: (column) => column);

  GeneratedColumn<int> get custo => $composableBuilder(column: $table.custo, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(column: $table.syncStatus, builder: (column) => column);
}

class $$TecnicasNenTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TecnicasNenTable,
          TecnicaNen,
          $$TecnicasNenTableFilterComposer,
          $$TecnicasNenTableOrderingComposer,
          $$TecnicasNenTableAnnotationComposer,
          $$TecnicasNenTableCreateCompanionBuilder,
          $$TecnicasNenTableUpdateCompanionBuilder,
          (TecnicaNen, BaseReferences<_$AppDatabase, $TecnicasNenTable, TecnicaNen>),
          TecnicaNen,
          PrefetchHooks Function()
        > {
  $$TecnicasNenTableTableManager(_$AppDatabase db, $TecnicasNenTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$TecnicasNenTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$TecnicasNenTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$TecnicasNenTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> personagemId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<int> grau = const Value.absent(),
                Value<int> custo = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TecnicasNenCompanion(
                id: id,
                personagemId: personagemId,
                nome: nome,
                descricao: descricao,
                grau: grau,
                custo: custo,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String personagemId,
                required String nome,
                Value<String> descricao = const Value.absent(),
                Value<int> grau = const Value.absent(),
                Value<int> custo = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TecnicasNenCompanion.insert(
                id: id,
                personagemId: personagemId,
                nome: nome,
                descricao: descricao,
                grau: grau,
                custo: custo,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TecnicasNenTable, TecnicaNen>(table),
                  BaseReferences<_$AppDatabase, $TecnicasNenTable, TecnicaNen>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TecnicasNenTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TecnicasNenTable,
      TecnicaNen,
      $$TecnicasNenTableFilterComposer,
      $$TecnicasNenTableOrderingComposer,
      $$TecnicasNenTableAnnotationComposer,
      $$TecnicasNenTableCreateCompanionBuilder,
      $$TecnicasNenTableUpdateCompanionBuilder,
      (TecnicaNen, BaseReferences<_$AppDatabase, $TecnicasNenTable, TecnicaNen>),
      TecnicaNen,
      PrefetchHooks Function()
    >;
typedef $$TracosTableCreateCompanionBuilder = TracosCompanion Function({
  required String id,
  required String nome,
  Value<String> descricao,
  Value<String> efeito,
  Value<String?> userId,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$TracosTableUpdateCompanionBuilder = TracosCompanion Function({
  Value<String> id,
  Value<String> nome,
  Value<String> descricao,
  Value<String> efeito,
  Value<String?> userId,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$TracosTableFilterComposer extends Composer<_$AppDatabase, $TracosTable> {
  $$TracosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get efeito =>
      $composableBuilder(column: $table.efeito, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$TracosTableOrderingComposer extends Composer<_$AppDatabase, $TracosTable> {
  $$TracosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get efeito =>
      $composableBuilder(column: $table.efeito, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$TracosTableAnnotationComposer extends Composer<_$AppDatabase, $TracosTable> {
  $$TracosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get descricao => $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get efeito => $composableBuilder(column: $table.efeito, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(column: $table.syncStatus, builder: (column) => column);
}

class $$TracosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TracosTable,
          Traco,
          $$TracosTableFilterComposer,
          $$TracosTableOrderingComposer,
          $$TracosTableAnnotationComposer,
          $$TracosTableCreateCompanionBuilder,
          $$TracosTableUpdateCompanionBuilder,
          (Traco, BaseReferences<_$AppDatabase, $TracosTable, Traco>),
          Traco,
          PrefetchHooks Function()
        > {
  $$TracosTableTableManager(_$AppDatabase db, $TracosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$TracosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$TracosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$TracosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String> efeito = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TracosCompanion(
                id: id,
                nome: nome,
                descricao: descricao,
                efeito: efeito,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nome,
                Value<String> descricao = const Value.absent(),
                Value<String> efeito = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TracosCompanion.insert(
                id: id,
                nome: nome,
                descricao: descricao,
                efeito: efeito,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TracosTable, Traco>(table),
                  BaseReferences<_$AppDatabase, $TracosTable, Traco>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TracosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TracosTable,
      Traco,
      $$TracosTableFilterComposer,
      $$TracosTableOrderingComposer,
      $$TracosTableAnnotationComposer,
      $$TracosTableCreateCompanionBuilder,
      $$TracosTableUpdateCompanionBuilder,
      (Traco, BaseReferences<_$AppDatabase, $TracosTable, Traco>),
      Traco,
      PrefetchHooks Function()
    >;
typedef $$PersonagemTracosTableCreateCompanionBuilder = PersonagemTracosCompanion Function({
  required String personagemId,
  required String tracoId,
  Value<String?> userId,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$PersonagemTracosTableUpdateCompanionBuilder = PersonagemTracosCompanion Function({
  Value<String> personagemId,
  Value<String> tracoId,
  Value<String?> userId,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$PersonagemTracosTableFilterComposer extends Composer<_$AppDatabase, $PersonagemTracosTable> {
  $$PersonagemTracosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tracoId =>
      $composableBuilder(column: $table.tracoId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$PersonagemTracosTableOrderingComposer extends Composer<_$AppDatabase, $PersonagemTracosTable> {
  $$PersonagemTracosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tracoId =>
      $composableBuilder(column: $table.tracoId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$PersonagemTracosTableAnnotationComposer extends Composer<_$AppDatabase, $PersonagemTracosTable> {
  $$PersonagemTracosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => column);

  GeneratedColumn<String> get tracoId => $composableBuilder(column: $table.tracoId, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(column: $table.syncStatus, builder: (column) => column);
}

class $$PersonagemTracosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersonagemTracosTable,
          PersonagemTraco,
          $$PersonagemTracosTableFilterComposer,
          $$PersonagemTracosTableOrderingComposer,
          $$PersonagemTracosTableAnnotationComposer,
          $$PersonagemTracosTableCreateCompanionBuilder,
          $$PersonagemTracosTableUpdateCompanionBuilder,
          (PersonagemTraco, BaseReferences<_$AppDatabase, $PersonagemTracosTable, PersonagemTraco>),
          PersonagemTraco,
          PrefetchHooks Function()
        > {
  $$PersonagemTracosTableTableManager(_$AppDatabase db, $PersonagemTracosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PersonagemTracosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PersonagemTracosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PersonagemTracosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> personagemId = const Value.absent(),
                Value<String> tracoId = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonagemTracosCompanion(
                personagemId: personagemId,
                tracoId: tracoId,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String personagemId,
                required String tracoId,
                Value<String?> userId = const Value.absent(),
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersonagemTracosCompanion.insert(
                personagemId: personagemId,
                tracoId: tracoId,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PersonagemTracosTable, PersonagemTraco>(table),
                  BaseReferences<_$AppDatabase, $PersonagemTracosTable, PersonagemTraco>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PersonagemTracosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersonagemTracosTable,
      PersonagemTraco,
      $$PersonagemTracosTableFilterComposer,
      $$PersonagemTracosTableOrderingComposer,
      $$PersonagemTracosTableAnnotationComposer,
      $$PersonagemTracosTableCreateCompanionBuilder,
      $$PersonagemTracosTableUpdateCompanionBuilder,
      (PersonagemTraco, BaseReferences<_$AppDatabase, $PersonagemTracosTable, PersonagemTraco>),
      PersonagemTraco,
      PrefetchHooks Function()
    >;
typedef $$ItensTableCreateCompanionBuilder = ItensCompanion Function({
  required String id,
  required String personagemId,
  required String nome,
  Value<int> quantidade,
  Value<String> descricao,
  Value<String?> fotoPath,
  Value<String?> fotoUrl,
  Value<String?> userId,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});
typedef $$ItensTableUpdateCompanionBuilder = ItensCompanion Function({
  Value<String> id,
  Value<String> personagemId,
  Value<String> nome,
  Value<int> quantidade,
  Value<String> descricao,
  Value<String?> fotoPath,
  Value<String?> fotoUrl,
  Value<String?> userId,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<String> syncStatus,
  Value<int> rowid,
});

class $$ItensTableFilterComposer extends Composer<_$AppDatabase, $ItensTable> {
  $$ItensTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantidade =>
      $composableBuilder(column: $table.quantidade, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fotoPath =>
      $composableBuilder(column: $table.fotoPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnFilters(column));
}

class $$ItensTableOrderingComposer extends Composer<_$AppDatabase, $ItensTable> {
  $$ItensTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantidade =>
      $composableBuilder(column: $table.quantidade, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fotoPath =>
      $composableBuilder(column: $table.fotoPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get syncStatus =>
      $composableBuilder(column: $table.syncStatus, builder: (column) => ColumnOrderings(column));
}

class $$ItensTableAnnotationComposer extends Composer<_$AppDatabase, $ItensTable> {
  $$ItensTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get personagemId =>
      $composableBuilder(column: $table.personagemId, builder: (column) => column);

  GeneratedColumn<String> get nome => $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<int> get quantidade => $composableBuilder(column: $table.quantidade, builder: (column) => column);

  GeneratedColumn<String> get descricao => $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get fotoPath => $composableBuilder(column: $table.fotoPath, builder: (column) => column);

  GeneratedColumn<String> get fotoUrl => $composableBuilder(column: $table.fotoUrl, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get syncStatus => $composableBuilder(column: $table.syncStatus, builder: (column) => column);
}

class $$ItensTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItensTable,
          Item,
          $$ItensTableFilterComposer,
          $$ItensTableOrderingComposer,
          $$ItensTableAnnotationComposer,
          $$ItensTableCreateCompanionBuilder,
          $$ItensTableUpdateCompanionBuilder,
          (Item, BaseReferences<_$AppDatabase, $ItensTable, Item>),
          Item,
          PrefetchHooks Function()
        > {
  $$ItensTableTableManager(_$AppDatabase db, $ItensTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ItensTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ItensTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ItensTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> personagemId = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<int> quantidade = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String?> fotoPath = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItensCompanion(
                id: id,
                personagemId: personagemId,
                nome: nome,
                quantidade: quantidade,
                descricao: descricao,
                fotoPath: fotoPath,
                fotoUrl: fotoUrl,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String personagemId,
                required String nome,
                Value<int> quantidade = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String?> fotoPath = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ItensCompanion.insert(
                id: id,
                personagemId: personagemId,
                nome: nome,
                quantidade: quantidade,
                descricao: descricao,
                fotoPath: fotoPath,
                fotoUrl: fotoUrl,
                userId: userId,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                syncStatus: syncStatus,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ItensTable, Item>(table),
                  BaseReferences<_$AppDatabase, $ItensTable, Item>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ItensTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItensTable,
      Item,
      $$ItensTableFilterComposer,
      $$ItensTableOrderingComposer,
      $$ItensTableAnnotationComposer,
      $$ItensTableCreateCompanionBuilder,
      $$ItensTableUpdateCompanionBuilder,
      (Item, BaseReferences<_$AppDatabase, $ItensTable, Item>),
      Item,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CampanhasTableTableManager get campanhas => $$CampanhasTableTableManager(_db, _db.campanhas);
  $$PersonagensTableTableManager get personagens => $$PersonagensTableTableManager(_db, _db.personagens);
  $$TecnicasNenTableTableManager get tecnicasNen => $$TecnicasNenTableTableManager(_db, _db.tecnicasNen);
  $$TracosTableTableManager get tracos => $$TracosTableTableManager(_db, _db.tracos);
  $$PersonagemTracosTableTableManager get personagemTracos =>
      $$PersonagemTracosTableTableManager(_db, _db.personagemTracos);
  $$ItensTableTableManager get itens => $$ItensTableTableManager(_db, _db.itens);
}
