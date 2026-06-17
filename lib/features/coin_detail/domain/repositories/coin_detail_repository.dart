import '../entities/coin_detail.dart';
import '../../../../core/utils/result.dart';

abstract class CoinDetailRepository {
  Future<Result<CoinDetail>> getCoinDetail(String id);
}
