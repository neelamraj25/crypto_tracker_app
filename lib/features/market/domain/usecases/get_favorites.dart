import '../repositories/coin_repository.dart';
import '../../../../core/utils/result.dart';

class GetFavorites {
  final CoinRepository repository;
  GetFavorites(this.repository);

  Future<Result<Set<String>>> call() => repository.getFavorites();
}
