import '../../../../core/errors/exceptions.dart';
import '../../../../core/network/network_info.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/coin.dart';
import '../../domain/entities/global_market.dart';
import '../../domain/entities/trending_coin.dart';
import '../../domain/repositories/coin_repository.dart';
import '../datasources/local/coin_local_datasource.dart';
import '../datasources/remote/coin_remote_datasource.dart';

class CoinRepositoryImpl implements CoinRepository {
  final CoinRemoteDataSource remote;
  final CoinLocalDataSource local;
  final NetworkInfo networkInfo;

  CoinRepositoryImpl({
    required this.remote,
    required this.local,
    required this.networkInfo,
  });

  @override
  Future<Result<List<Coin>>> getCoins(int page) async {
    if (await networkInfo.isConnected) {
      try {
        final coins = await remote.getCoins(page);
        await local.cacheCoins(page, coins);
        return Success(coins);
      } on ServerException catch (e) {
        return _tryCache(() => local.getCachedCoins(page), e.message);
      }
    } else {
      return _tryCache(() => local.getCachedCoins(page), 'No internet connection');
    }
  }

  @override
  Future<Result<GlobalMarket>> getGlobalMarket() async {
    if (await networkInfo.isConnected) {
      try {
        final market = await remote.getGlobalMarket();
        await local.cacheGlobalMarket(market);
        return Success(market);
      } on ServerException catch (e) {
        return _tryCache(() => local.getCachedGlobalMarket(), e.message);
      }
    } else {
      return _tryCache(() => local.getCachedGlobalMarket(), 'No internet connection');
    }
  }

  @override
  Future<Result<List<TrendingCoin>>> getTrendingCoins() async {
    if (await networkInfo.isConnected) {
      try {
        final coins = await remote.getTrendingCoins();
        await local.cacheTrending(coins);
        return Success(coins);
      } on ServerException catch (e) {
        return _tryCache(() => local.getCachedTrending(), e.message);
      }
    } else {
      return _tryCache(() => local.getCachedTrending(), 'No internet connection');
    }
  }

  @override
  Future<Result<Set<String>>> getFavorites() async {
    try {
      return Success(await local.getFavorites());
    } on CacheException catch (e) {
      return Failure(e.message);
    }
  }

  @override
  Future<Result<void>> toggleFavorite(String coinId) async {
    try {
      await local.toggleFavorite(coinId);
      return const Success(null);
    } on CacheException catch (e) {
      return Failure(e.message);
    }
  }

  Future<Result<T>> _tryCache<T>(Future<T> Function() cacheCall, String error) async {
    try {
      return Success(await cacheCall());
    } on CacheException {
      return Failure(error);
    }
  }
}
