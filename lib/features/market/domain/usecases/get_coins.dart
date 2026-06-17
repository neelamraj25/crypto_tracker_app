import '../entities/coin.dart';
import '../repositories/coin_repository.dart';
import '../../../../core/utils/result.dart';

class GetCoins {
  final CoinRepository repository;
  GetCoins(this.repository);

  Future<Result<List<Coin>>> call(int page) => repository.getCoins(page);
}
