import '../../../../core/errors/exceptions.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/coin_detail.dart';
import '../../domain/repositories/coin_detail_repository.dart';
import '../datasources/coin_detail_remote_datasource.dart';

class CoinDetailRepositoryImpl implements CoinDetailRepository {
  final CoinDetailRemoteDataSource remote;
  CoinDetailRepositoryImpl(this.remote);

  @override
  Future<Result<CoinDetail>> getCoinDetail(String id) async {
    try {
      return Success(await remote.getCoinDetail(id));
    } on ServerException catch (e) {
      return Failure(e.message);
    } catch (e) {
      return Failure(e.toString());
    }
  }
}
