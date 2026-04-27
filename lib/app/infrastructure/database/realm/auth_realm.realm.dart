// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_realm.dart';

// **************************************************************************
// RealmObjectGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
class TokenRealm extends _TokenRealm
    with RealmEntity, RealmObjectBase, RealmObject {
  TokenRealm(String token, String refreshToken) {
    RealmObjectBase.set(this, 'token', token);
    RealmObjectBase.set(this, 'refreshToken', refreshToken);
  }

  TokenRealm._();

  @override
  String get token => RealmObjectBase.get<String>(this, 'token') as String;
  @override
  set token(String value) => RealmObjectBase.set(this, 'token', value);

  @override
  String get refreshToken =>
      RealmObjectBase.get<String>(this, 'refreshToken') as String;
  @override
  set refreshToken(String value) =>
      RealmObjectBase.set(this, 'refreshToken', value);

  @override
  Stream<RealmObjectChanges<TokenRealm>> get changes =>
      RealmObjectBase.getChanges<TokenRealm>(this);

  @override
  Stream<RealmObjectChanges<TokenRealm>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<TokenRealm>(this, keyPaths);

  @override
  TokenRealm freeze() => RealmObjectBase.freezeObject<TokenRealm>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'token': token.toEJson(),
      'refreshToken': refreshToken.toEJson(),
    };
  }

  static EJsonValue _toEJson(TokenRealm value) => value.toEJson();
  static TokenRealm _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {'token': EJsonValue token, 'refreshToken': EJsonValue refreshToken} =>
        TokenRealm(fromEJson(token), fromEJson(refreshToken)),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(TokenRealm._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(
      ObjectType.realmObject,
      TokenRealm,
      'TokenRealm',
      [
        SchemaProperty('token', RealmPropertyType.string, primaryKey: true),
        SchemaProperty('refreshToken', RealmPropertyType.string),
      ],
    );
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}

class AuthRealm extends _AuthRealm
    with RealmEntity, RealmObjectBase, RealmObject {
  AuthRealm(
    int id,
    String nama,
    String email,
    String jabatan, {
    String? nik,
    String? profilePicture,
    String? suratTugas,
    String? signature,
    bool? validImage,
    int? spId,
    int? vendorId,
    bool? isLogin,
    TokenRealm? token,
  }) {
    RealmObjectBase.set(this, 'id', id);
    RealmObjectBase.set(this, 'nama', nama);
    RealmObjectBase.set(this, 'email', email);
    RealmObjectBase.set(this, 'nik', nik);
    RealmObjectBase.set(this, 'jabatan', jabatan);
    RealmObjectBase.set(this, 'profilePicture', profilePicture);
    RealmObjectBase.set(this, 'suratTugas', suratTugas);
    RealmObjectBase.set(this, 'signature', signature);
    RealmObjectBase.set(this, 'validImage', validImage);
    RealmObjectBase.set(this, 'spId', spId);
    RealmObjectBase.set(this, 'vendorId', vendorId);
    RealmObjectBase.set(this, 'isLogin', isLogin);
    RealmObjectBase.set(this, 'token', token);
  }

  AuthRealm._();

  @override
  int get id => RealmObjectBase.get<int>(this, 'id') as int;
  @override
  set id(int value) => RealmObjectBase.set(this, 'id', value);

  @override
  String get nama => RealmObjectBase.get<String>(this, 'nama') as String;
  @override
  set nama(String value) => RealmObjectBase.set(this, 'nama', value);

  @override
  String get email => RealmObjectBase.get<String>(this, 'email') as String;
  @override
  set email(String value) => RealmObjectBase.set(this, 'email', value);

  @override
  String? get nik => RealmObjectBase.get<String>(this, 'nik') as String?;
  @override
  set nik(String? value) => RealmObjectBase.set(this, 'nik', value);

  @override
  String get jabatan => RealmObjectBase.get<String>(this, 'jabatan') as String;
  @override
  set jabatan(String value) => RealmObjectBase.set(this, 'jabatan', value);

  @override
  String? get profilePicture =>
      RealmObjectBase.get<String>(this, 'profilePicture') as String?;
  @override
  set profilePicture(String? value) =>
      RealmObjectBase.set(this, 'profilePicture', value);

  @override
  String? get suratTugas =>
      RealmObjectBase.get<String>(this, 'suratTugas') as String?;
  @override
  set suratTugas(String? value) =>
      RealmObjectBase.set(this, 'suratTugas', value);

  @override
  String? get signature =>
      RealmObjectBase.get<String>(this, 'signature') as String?;
  @override
  set signature(String? value) => RealmObjectBase.set(this, 'signature', value);

  @override
  bool? get validImage =>
      RealmObjectBase.get<bool>(this, 'validImage') as bool?;
  @override
  set validImage(bool? value) => RealmObjectBase.set(this, 'validImage', value);

  @override
  int? get spId => RealmObjectBase.get<int>(this, 'spId') as int?;
  @override
  set spId(int? value) => RealmObjectBase.set(this, 'spId', value);

  @override
  int? get vendorId => RealmObjectBase.get<int>(this, 'vendorId') as int?;
  @override
  set vendorId(int? value) => RealmObjectBase.set(this, 'vendorId', value);

  @override
  bool? get isLogin => RealmObjectBase.get<bool>(this, 'isLogin') as bool?;
  @override
  set isLogin(bool? value) => RealmObjectBase.set(this, 'isLogin', value);

  @override
  TokenRealm? get token =>
      RealmObjectBase.get<TokenRealm>(this, 'token') as TokenRealm?;
  @override
  set token(covariant TokenRealm? value) =>
      RealmObjectBase.set(this, 'token', value);

  @override
  Stream<RealmObjectChanges<AuthRealm>> get changes =>
      RealmObjectBase.getChanges<AuthRealm>(this);

  @override
  Stream<RealmObjectChanges<AuthRealm>> changesFor([List<String>? keyPaths]) =>
      RealmObjectBase.getChangesFor<AuthRealm>(this, keyPaths);

  @override
  AuthRealm freeze() => RealmObjectBase.freezeObject<AuthRealm>(this);

  EJsonValue toEJson() {
    return <String, dynamic>{
      'id': id.toEJson(),
      'nama': nama.toEJson(),
      'email': email.toEJson(),
      'nik': nik.toEJson(),
      'jabatan': jabatan.toEJson(),
      'profilePicture': profilePicture.toEJson(),
      'suratTugas': suratTugas.toEJson(),
      'signature': signature.toEJson(),
      'validImage': validImage.toEJson(),
      'spId': spId.toEJson(),
      'vendorId': vendorId.toEJson(),
      'isLogin': isLogin.toEJson(),
      'token': token.toEJson(),
    };
  }

  static EJsonValue _toEJson(AuthRealm value) => value.toEJson();
  static AuthRealm _fromEJson(EJsonValue ejson) {
    if (ejson is! Map<String, dynamic>) return raiseInvalidEJson(ejson);
    return switch (ejson) {
      {
        'id': EJsonValue id,
        'nama': EJsonValue nama,
        'email': EJsonValue email,
        'jabatan': EJsonValue jabatan,
      } =>
        AuthRealm(
          fromEJson(id),
          fromEJson(nama),
          fromEJson(email),
          fromEJson(jabatan),
          nik: fromEJson(ejson['nik']),
          profilePicture: fromEJson(ejson['profilePicture']),
          suratTugas: fromEJson(ejson['suratTugas']),
          signature: fromEJson(ejson['signature']),
          validImage: fromEJson(ejson['validImage']),
          spId: fromEJson(ejson['spId']),
          vendorId: fromEJson(ejson['vendorId']),
          isLogin: fromEJson(ejson['isLogin']),
          token: fromEJson(ejson['token']),
        ),
      _ => raiseInvalidEJson(ejson),
    };
  }

  static final schema = () {
    RealmObjectBase.registerFactory(AuthRealm._);
    register(_toEJson, _fromEJson);
    return const SchemaObject(ObjectType.realmObject, AuthRealm, 'AuthRealm', [
      SchemaProperty('id', RealmPropertyType.int, primaryKey: true),
      SchemaProperty('nama', RealmPropertyType.string),
      SchemaProperty('email', RealmPropertyType.string),
      SchemaProperty('nik', RealmPropertyType.string, optional: true),
      SchemaProperty('jabatan', RealmPropertyType.string),
      SchemaProperty(
        'profilePicture',
        RealmPropertyType.string,
        optional: true,
      ),
      SchemaProperty('suratTugas', RealmPropertyType.string, optional: true),
      SchemaProperty('signature', RealmPropertyType.string, optional: true),
      SchemaProperty('validImage', RealmPropertyType.bool, optional: true),
      SchemaProperty('spId', RealmPropertyType.int, optional: true),
      SchemaProperty('vendorId', RealmPropertyType.int, optional: true),
      SchemaProperty('isLogin', RealmPropertyType.bool, optional: true),
      SchemaProperty(
        'token',
        RealmPropertyType.object,
        optional: true,
        linkTarget: 'TokenRealm',
      ),
    ]);
  }();

  @override
  SchemaObject get objectSchema => RealmObjectBase.getSchema(this) ?? schema;
}
