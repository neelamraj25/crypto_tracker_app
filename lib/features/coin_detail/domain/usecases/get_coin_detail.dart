import '../entities/coin_detail.dart';
import '../repositories/coin_detail_repository.dart';
import '../../../../core/utils/result.dart';

class GetCoinDetail {
  final CoinDetailRepository repository;
  GetCoinDetail(this.repository);

  Future<Result<CoinDetail>> call(String id) => repository.getCoinDetail(id);
}
