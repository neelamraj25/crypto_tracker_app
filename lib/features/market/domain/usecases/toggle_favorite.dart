import '../repositories/coin_repository.dart';
import '../../../../core/utils/result.dart';

class ToggleFavorite {
  final CoinRepository repository;
  ToggleFavorite(this.repository);

  Future<Result<void>> call(String coinId) => repository.toggleFavorite(coinId);
}
