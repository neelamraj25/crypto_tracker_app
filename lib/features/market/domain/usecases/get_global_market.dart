import '../entities/global_market.dart';
import '../repositories/coin_repository.dart';
import '../../../../core/utils/result.dart';

class GetGlobalMarket {
  final CoinRepository repository;
  GetGlobalMarket(this.repository);

  Future<Result<GlobalMarket>> call() => repository.getGlobalMarket();
}
