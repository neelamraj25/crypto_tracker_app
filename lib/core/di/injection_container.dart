import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../../features/coin_detail/data/datasources/coin_detail_remote_datasource.dart';
import '../../features/coin_detail/data/repositories/coin_detail_repository_impl.dart';
import '../../features/coin_detail/domain/repositories/coin_detail_repository.dart';
import '../../features/coin_detail/domain/usecases/get_coin_detail.dart';
import '../../features/coin_detail/presentation/bloc/coin_detail_bloc.dart';
import '../../features/market/data/datasources/local/coin_local_datasource.dart';
import '../../features/market/data/datasources/remote/coin_remote_datasource.dart';
import '../../features/market/data/repositories/coin_repository_impl.dart';
import '../../features/market/domain/repositories/coin_repository.dart';
import '../../features/market/domain/usecases/get_coins.dart';
import '../../features/market/domain/usecases/get_favorites.dart';
import '../../features/market/domain/usecases/get_global_market.dart';
import '../../features/market/domain/usecases/get_trending_coins.dart';
import '../../features/market/domain/usecases/toggle_favorite.dart';
import '../../features/market/presentation/bloc/market_bloc.dart';
import '../../settings/cubit/settings_cubit.dart';
import '../network/network_info.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoCs
  sl.registerFactory(() => MarketBloc(
        getCoins: sl(),
        getGlobalMarket: sl(),
        getTrendingCoins: sl(),
        toggleFavorite: sl(),
        getFavorites: sl(),
      ));
  sl.registerFactory(() => CoinDetailBloc(getCoinDetail: sl()));
  sl.registerLazySingleton(() => SettingsCubit());

  // Use cases
  sl.registerLazySingleton(() => GetCoins(sl()));
  sl.registerLazySingleton(() => GetGlobalMarket(sl()));
  sl.registerLazySingleton(() => GetTrendingCoins(sl()));
  sl.registerLazySingleton(() => ToggleFavorite(sl()));
  sl.registerLazySingleton(() => GetFavorites(sl()));
  sl.registerLazySingleton(() => GetCoinDetail(sl()));

  // Repositories
  sl.registerLazySingleton<CoinRepository>(() => CoinRepositoryImpl(
        remote: sl(),
        local: sl(),
        networkInfo: sl(),
      ));
  sl.registerLazySingleton<CoinDetailRepository>(
      () => CoinDetailRepositoryImpl(sl()));

  // Data sources
  sl.registerLazySingleton<CoinRemoteDataSource>(
      () => CoinRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<CoinLocalDataSource>(
      () => CoinLocalDataSourceImpl());
  sl.registerLazySingleton<CoinDetailRemoteDataSource>(
      () => CoinDetailRemoteDataSourceImpl(sl()));

  // Core
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton(() => http.Client());
}
