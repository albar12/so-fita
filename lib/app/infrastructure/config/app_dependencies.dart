import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:realm/realm.dart';
import '/path.dart';

var di = GetIt.instance;

void initDependencies() {
  di.registerSingletonAsync<BaseStorage>(() async {
    const secureStorage = FlutterSecureStorage(aOptions: androidOptions, iOptions: iOSOptions);
    return BaseStorage(storage: secureStorage);
  });

  // Realm instance
  di.registerLazySingleton<Realm>(() {
    final config = AppRealmConfig.make();

    return Realm(config);
  });

  di.registerLazySingleton<AppDatabase>(() => AppDatabase(di.get<Realm>()));

  di.registerFactory<AuthRemoteDatasource>(() => AuthRemoteDatasource());

  di.registerFactory<HomeRemoteDatasource>(() => HomeRemoteDatasource());

  di.registerFactory<InventoryRemoteDatasource>(() => InventoryRemoteDatasource());

  di.registerFactory<ResetImeiRemoteDatasource>(() => ResetImeiRemoteDatasource());

  di.registerFactory<AuthLocalDatasource>(
    () => AuthLocalDatasource(storage: di.get<BaseStorage>()),
  );

  di.registerFactoryParam<AuthRepository, AuthRemoteDatasource, AppDatabase>(
    (remote, database) => AuthRepositoryImpl(remote: remote, database: database),
  );

  di.registerFactoryParam<HomeRepository, HomeRemoteDatasource, AppDatabase>(
    (remote, database) => HomeRepositoryImpl(remote: remote, database: database),
  );

  di.registerFactoryParam<InventoryRepository, InventoryRemoteDatasource, AppDatabase>(
    (remote, database) => InventoryRepositoryImpl(remote: remote, database: database),
  );

  di.registerFactoryParam<ResetImeiRepository, ResetImeiRemoteDatasource, AppDatabase>(
    (remote, database) => ResetImeiRepositoryImpl(remote: remote, database: database),
  );
}
