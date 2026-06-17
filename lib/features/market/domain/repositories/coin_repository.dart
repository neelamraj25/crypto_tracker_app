import '../entities/coin.dart';
import '../entities/global_market.dart';
import '../entities/trending_coin.dart';
import '../../../../core/utils/result.dart';

abstract class CoinRepository {
  Future<Result<List<Coin>>> getCoins(int page);
  Future<Result<GlobalMarket>> getGlobalMarket();
  Future<Result<List<TrendingCoin>>> getTrendingCoins();
  Future<Result<Set<String>>> getFavorites();
  Future<Result<void>> toggleFavorite(String coinId);
}
