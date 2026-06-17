import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:crypto_tracker_app/core/utils/result.dart';
import 'package:crypto_tracker_app/features/market/domain/entities/coin.dart';
import 'package:crypto_tracker_app/features/market/domain/entities/global_market.dart';
import 'package:crypto_tracker_app/features/market/domain/entities/trending_coin.dart';
import 'package:crypto_tracker_app/features/market/domain/usecases/get_coins.dart';
import 'package:crypto_tracker_app/features/market/domain/usecases/get_favorites.dart';
import 'package:crypto_tracker_app/features/market/domain/usecases/get_global_market.dart';
import 'package:crypto_tracker_app/features/market/domain/usecases/get_trending_coins.dart';
import 'package:crypto_tracker_app/features/market/domain/usecases/toggle_favorite.dart';
import 'package:crypto_tracker_app/features/market/presentation/bloc/market_bloc.dart';
import 'package:crypto_tracker_app/features/market/presentation/bloc/market_event.dart';
import 'package:crypto_tracker_app/features/market/presentation/bloc/market_state.dart';
import 'package:crypto_tracker_app/features/market/domain/repositories/coin_repository.dart';

// ── Manual mocks ──────────────────────────────────────────────────────────────

class _MockCoinRepository implements CoinRepository {
  Result<List<Coin>> coinsResult = Success(const []);
  Result<GlobalMarket> globalResult = const Success(GlobalMarket());
  Result<List<TrendingCoin>> trendingResult = const Success([]);
  Result<Set<String>> favsResult = const Success({});
  Result<void> toggleResult = const Success(null);

  @override
  Future<Result<List<Coin>>> getCoins(int page) async => coinsResult;

  @override
  Future<Result<GlobalMarket>> getGlobalMarket() async => globalResult;

  @override
  Future<Result<List<TrendingCoin>>> getTrendingCoins() async => trendingResult;

  @override
  Future<Result<Set<String>>> getFavorites() async => favsResult;

  @override
  Future<Result<void>> toggleFavorite(String coinId) async => toggleResult;
}

// ── Fixtures ──────────────────────────────────────────────────────────────────

const _tCoin = Coin(
  id: 'bitcoin',
  symbol: 'btc',
  name: 'Bitcoin',
  currentPrice: 76764,
  marketCap: 1540000000000,
  marketCapRank: 1,
);

const _tGlobal = GlobalMarket(
  totalMarketCap: 2440000000000,
  totalVolume: 93220000000,
  marketCapChangePercentage24h: -0.42,
);

const _tTrending = TrendingCoin(id: 'bonk', name: 'Bonk', symbol: 'BONK');

// ── Helpers ───────────────────────────────────────────────────────────────────

MarketBloc _makeBloc(_MockCoinRepository repo) => MarketBloc(
      getCoins: GetCoins(repo),
      getGlobalMarket: GetGlobalMarket(repo),
      getTrendingCoins: GetTrendingCoins(repo),
      toggleFavorite: ToggleFavorite(repo),
      getFavorites: GetFavorites(repo),
    );

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('MarketBloc', () {
    late _MockCoinRepository repo;

    setUp(() {
      repo = _MockCoinRepository();
      repo.coinsResult = const Success([_tCoin]);
      repo.globalResult = const Success(_tGlobal);
      repo.trendingResult = const Success([_tTrending]);
      repo.favsResult = const Success({});
    });

    test('initial state is correct', () {
      expect(_makeBloc(repo).state, const MarketState());
    });

    blocTest<MarketBloc, MarketState>(
      'LoadMarketData emits loading then success with coins',
      build: () => _makeBloc(repo),
      act: (bloc) => bloc.add(const LoadMarketData()),
      expect: () => [
        const MarketState(status: MarketStatus.loading),
        isA<MarketState>()
            .having((s) => s.status, 'status', MarketStatus.success)
            .having((s) => s.coins, 'coins', [_tCoin])
            .having((s) => s.globalMarket, 'globalMarket', _tGlobal)
            .having((s) => s.trendingCoins, 'trending', [_tTrending]),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'LoadMarketData emits failure when remote fails and no cache',
      build: () {
        repo.coinsResult = const Failure('Server error');
        return _makeBloc(repo);
      },
      act: (bloc) => bloc.add(const LoadMarketData()),
      expect: () => [
        const MarketState(status: MarketStatus.loading),
        isA<MarketState>()
            .having((s) => s.status, 'status', MarketStatus.failure)
            .having((s) => s.errorMessage, 'error', 'Server error'),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'SearchCoins filters coins by name',
      build: () => _makeBloc(repo),
      seed: () => const MarketState(
        status: MarketStatus.success,
        coins: [_tCoin],
      ),
      act: (bloc) => bloc.add(const SearchCoins('bitcoin')),
      expect: () => [
        isA<MarketState>()
            .having((s) => s.searchQuery, 'query', 'bitcoin')
            .having((s) => s.filteredCoins, 'filtered', [_tCoin]),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'SearchCoins returns empty when no match',
      build: () => _makeBloc(repo),
      seed: () => const MarketState(
        status: MarketStatus.success,
        coins: [_tCoin],
      ),
      act: (bloc) => bloc.add(const SearchCoins('ethereum')),
      expect: () => [
        isA<MarketState>()
            .having((s) => s.filteredCoins, 'filtered', isEmpty),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'ToggleFavoriteEvent adds coin to favorites',
      build: () => _makeBloc(repo),
      seed: () => const MarketState(status: MarketStatus.success),
      act: (bloc) => bloc.add(const ToggleFavoriteEvent('bitcoin')),
      expect: () => [
        isA<MarketState>()
            .having((s) => s.favorites, 'favorites', {'bitcoin'}),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'ToggleFavoriteEvent removes coin from favorites when already favorited',
      build: () => _makeBloc(repo),
      seed: () => const MarketState(
        status: MarketStatus.success,
        favorites: {'bitcoin'},
      ),
      act: (bloc) => bloc.add(const ToggleFavoriteEvent('bitcoin')),
      expect: () => [
        isA<MarketState>()
            .having((s) => s.favorites, 'favorites', isEmpty),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'LoadMoreCoins appends coins and increments page',
      build: () => _makeBloc(repo),
      seed: () => const MarketState(
        status: MarketStatus.success,
        coins: [_tCoin],
        currentPage: 1,
      ),
      act: (bloc) => bloc.add(const LoadMoreCoins()),
      expect: () => [
        isA<MarketState>().having((s) => s.isLoadingMore, 'loading', true),
        isA<MarketState>()
            .having((s) => s.isLoadingMore, 'loading', false)
            .having((s) => s.currentPage, 'page', 2)
            .having((s) => s.coins.length, 'coins count', 2),
      ],
    );

    blocTest<MarketBloc, MarketState>(
      'RefreshMarketData reloads data from page 1',
      build: () => _makeBloc(repo),
      seed: () => const MarketState(
        status: MarketStatus.success,
        coins: [_tCoin],
        currentPage: 3,
      ),
      act: (bloc) => bloc.add(const RefreshMarketData()),
      expect: () => [
        isA<MarketState>()
            .having((s) => s.status, 'status', MarketStatus.success)
            .having((s) => s.currentPage, 'page', 1),
      ],
    );
  });
}
