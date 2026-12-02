import 'package:get_it/get_it.dart';
import 'package:ichargeon/core/utils/app_utils/api_client.dart';

import 'features/features.dart';


GetIt locator = GetIt.instance;

void initServiceLocator() {
  // Api Client
  locator.registerSingleton<ApiClient>(ApiClient());

  // DataSources
  locator.registerSingleton<AuthRemoteDatasource>(
    AuthRemoteDatasource(client: locator()),
  );
  locator.registerSingleton<HomeRemoteDatasource>(
    HomeRemoteDatasource(client: locator()),
  );
  locator.registerSingleton<KycRemoteDataSources>(
    KycRemoteDataSources(locator()),
  );
  locator.registerSingleton<PackageRemoteDatasource>(
    PackageRemoteDatasource(client: locator()),
  );
  locator.registerSingleton<RentalRemoteDataSource>(
    RentalRemoteDataSource(client: locator()),
  );
  locator.registerSingleton<DepositRemoteDataSources>(
    DepositRemoteDataSources(locator()),
  );
  locator.registerSingleton<SearchRemoteDataSource>(
    SearchRemoteDataSource(),
  );
  locator.registerSingleton<QrRemoteRepository>(
    QrRemoteRepository(locator()),
  );
  locator.registerSingleton<ComplaintRemoteDataSource>(
    ComplaintRemoteDataSource(client: locator()),
  );

  // Repository
  locator.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(
      authRemoteDatasource: locator(),
    ),
  );
  locator.registerSingleton<HomeRepository>(
    HomeRepositoryImpl(
      homeRemoteDatasource: locator(),
    ),
  );
  locator.registerSingleton<KycRepository>(
    KycRepositoryImpl(
      remoteDataSources: locator(),
    ),
  );
  locator.registerSingleton<PackageRepository>(
    PackageRepositoryImpl(
      packageRemoteDatasource: locator(),
    ),
  );
  locator.registerSingleton<RentalRepository>(
    RentalRepositoryImpl(
      remoteDataSource: locator(),
    ),
  );
  locator.registerSingleton<DepositRepository>(
    DepositRepositoryImpl(
      locator(),
    ),
  );
  locator.registerSingleton<SearchRepostiory>(
    SearchRepositoryImpl(
      searchRemoteDataSource: locator(),
    ),
  );
  locator.registerSingleton<QrRepository>(
    QRRepositoryImpl(
      remoteRepository: locator(),
    ),
  );
  locator.registerSingleton<ComplaintRepository>(
    ComplaintRepositoryImpl(
      locator(),
    ),
  );

  // Blocs
  // locator.registerFactory<AuthenticationBloc>(
  //   () => AuthenticationBloc(authRepository: locator()),
  // );
  // locator.registerFactory<HomeBloc>(
  //   () => HomeBloc(
  //     homeRepository: locator(),
  //   ),
  // );
  // locator.registerFactory<KycBloc>(
  //   () => KycBloc(
  //     repository: locator(),
  //   ),
  // );
  // locator.registerFactory<PackageBloc>(
  //   () => PackageBloc(
  //     packageRepository: locator(),
  //   ),
  // );
  // locator.registerFactory<RentalBloc>(
  //   () => RentalBloc(
  //     rentalRepository: locator(),
  //   ),
  // );
  // locator.registerFactory<RentalBloc>(
  //   () => RentalBloc(
  //     rentalRepository: locator(),
  //   ),
  // );
}
