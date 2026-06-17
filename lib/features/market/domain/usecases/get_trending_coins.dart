import '../entities/trending_coin.dart';
import '../repositories/coin_repository.dart';
import '../../../../core/utils/result.dart';

class GetTrendingCoins {
  final CoinRepository repository;
  GetTrendingCoins(this.repository);

  Future<Result<List<TrendingCoin>>> call() => repository.getTrendingCoins();
}
