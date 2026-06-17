import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_coins.dart';
import '../../domain/usecases/get_global_market.dart';
import '../../domain/usecases/get_trending_coins.dart';
import '../../domain/usecases/toggle_favorite.dart';
import '../../domain/usecases/get_favorites.dart';
import '../../../../core/utils/result.dart';
import 'market_event.dart';
import 'market_state.dart';

class MarketBloc extends Bloc<MarketEvent, MarketState> {
  final GetCoins getCoins;
  final GetGlobalMarket getGlobalMarket;
  final GetTrendingCoins getTrendingCoins;
  final ToggleFavorite toggleFavorite;
  final GetFavorites getFavorites;

  MarketBloc({
    required this.getCoins,
    required this.getGlobalMarket,
    required this.getTrendingCoins,
    required this.toggleFavorite,
    required this.getFavorites,
  }) : super(const MarketState()) {
    on<LoadMarketData>(_onLoad);
    on<RefreshMarketData>(_onRefresh);
    on<LoadMoreCoins>(_onLoadMore);
    on<SearchCoins>(_onSearch);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
  }

  Future<void> _onLoad(LoadMarketData event, Emitter<MarketState> emit) async {
    emit(state.copyWith(status: MarketStatus.loading));
    await _fetchAll(emit, page: 1);
  }

  Future<void> _onRefresh(RefreshMarketData event, Emitter<MarketState> emit) async {
    await _fetchAll(emit, page: 1);
  }

  Future<void> _fetchAll(Emitter<MarketState> emit, {required int page}) async {
    final favsResult = await getFavorites();
    final favs = favsResult is Success<Set<String>> ? favsResult.data : state.favorites;

    final results = await Future.wait([
      getGlobalMarket(),
      getTrendingCoins(),
      getCoins(page),
    ]);

    final globalResult = results[0];
    final trendingResult = results[1];
    final coinsResult = results[2];

    if (coinsResult is Success) {
      emit(state.copyWith(
        status: MarketStatus.success,
        globalMarket: globalResult is Success ? (globalResult as Success).data : state.globalMarket,
        trendingCoins: trendingResult is Success ? (trendingResult as Success).data : state.trendingCoins,
        coins: (coinsResult as Success).data,
        favorites: favs,
        currentPage: page,
        hasReachedMax: false,
        isOffline: false,
        errorMessage: null,
      ));
    } else {
      final failure = coinsResult as Failure;
      if (state.coins.isEmpty) {
        emit(state.copyWith(
          status: MarketStatus.failure,
          errorMessage: failure.message,
          favorites: favs,
        ));
      } else {
        emit(state.copyWith(
          isOffline: true,
          favorites: favs,
          status: MarketStatus.success,
        ));
      }
    }
  }

  Future<void> _onLoadMore(LoadMoreCoins event, Emitter<MarketState> emit) async {
    if (state.isLoadingMore || state.hasReachedMax) return;
    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await getCoins(nextPage);

    if (result is Success) {
      final newCoins = (result as Success).data;
      emit(state.copyWith(
        coins: [...state.coins, ...newCoins],
        currentPage: nextPage,
        isLoadingMore: false,
        hasReachedMax: newCoins.isEmpty,
      ));
    } else {
      emit(state.copyWith(isLoadingMore: false));
    }
  }

  void _onSearch(SearchCoins event, Emitter<MarketState> emit) {
    emit(state.copyWith(searchQuery: event.query));
  }

  Future<void> _onToggleFavorite(
      ToggleFavoriteEvent event, Emitter<MarketState> emit) async {
    await toggleFavorite(event.coinId);
    final newFavs = Set<String>.from(state.favorites);
    if (newFavs.contains(event.coinId)) {
      newFavs.remove(event.coinId);
    } else {
      newFavs.add(event.coinId);
    }
    emit(state.copyWith(favorites: newFavs));
  }
}
