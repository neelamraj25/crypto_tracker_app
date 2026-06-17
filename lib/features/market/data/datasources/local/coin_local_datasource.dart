import 'package:hive/hive.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../models/coin_model.dart';
import '../../models/global_market_model.dart';
import '../../models/trending_coin_model.dart';

abstract class CoinLocalDataSource {
  Future<List<CoinModel>> getCachedCoins(int page);
  Future<void> cacheCoins(int page, List<CoinModel> coins);
  Future<GlobalMarketModel> getCachedGlobalMarket();
  Future<void> cacheGlobalMarket(GlobalMarketModel market);
  Future<List<TrendingCoinModel>> getCachedTrending();
  Future<void> cacheTrending(List<TrendingCoinModel> coins);
  Future<Set<String>> getFavorites();
  Future<void> toggleFavorite(String coinId);
}

class CoinLocalDataSourceImpl implements CoinLocalDataSource {
  static const _cacheBox = 'cache';
  static const _favBox = 'favorites';

  Box<String> get _cache => Hive.box<String>(_cacheBox);
  Box<bool> get _favs => Hive.box<bool>(_favBox);

  @override
  Future<List<CoinModel>> getCachedCoins(int page) async {
    final json = _cache.get('coins_page_$page');
    if (json == null) throw CacheException('No cached coins for page $page');
    return CoinModel.listFromJson(json);
  }

  @override
  Future<void> cacheCoins(int page, List<CoinModel> coins) async =>
      _cache.put('coins_page_$page', CoinModel.listToJson(coins));

  @override
  Future<GlobalMarketModel> getCachedGlobalMarket() async {
    final json = _cache.get('global_market');
    if (json == null) throw CacheException('No cached global market');
    return GlobalMarketModel.fromCacheString(json);
  }

  @override
  Future<void> cacheGlobalMarket(GlobalMarketModel market) async =>
      _cache.put('global_market', market.toCacheString());

  @override
  Future<List<TrendingCoinModel>> getCachedTrending() async {
    final json = _cache.get('trending');
    if (json == null) throw CacheException('No cached trending');
    return TrendingCoinModel.listFromJson(json);
  }

  @override
  Future<void> cacheTrending(List<TrendingCoinModel> coins) async =>
      _cache.put('trending', TrendingCoinModel.listToJson(coins));

  @override
  Future<Set<String>> getFavorites() async =>
      _favs.keys.where((k) => _favs.get(k) == true).cast<String>().toSet();

  @override
  Future<void> toggleFavorite(String coinId) async {
    final current = _favs.get(coinId) ?? false;
    await _favs.put(coinId, !current);
  }
}
