import 'package:equatable/equatable.dart';
import '../../domain/entities/coin.dart';
import '../../domain/entities/global_market.dart';
import '../../domain/entities/trending_coin.dart';

enum MarketStatus { initial, loading, success, failure }

class MarketState extends Equatable {
  final MarketStatus status;
  final List<Coin> coins;
  final List<TrendingCoin> trendingCoins;
  final GlobalMarket? globalMarket;
  final Set<String> favorites;
  final String searchQuery;
  final int currentPage;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final String? errorMessage;
  final bool isOffline;

  const MarketState({
    this.status = MarketStatus.initial,
    this.coins = const [],
    this.trendingCoins = const [],
    this.globalMarket,
    this.favorites = const {},
    this.searchQuery = '',
    this.currentPage = 1,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
    this.errorMessage,
    this.isOffline = false,
  });

  List<Coin> get filteredCoins {
    if (searchQuery.isEmpty) return coins;
    final q = searchQuery.toLowerCase();
    return coins
        .where((c) =>
            c.name.toLowerCase().contains(q) ||
            c.symbol.toLowerCase().contains(q))
        .toList();
  }

  MarketState copyWith({
    MarketStatus? status,
    List<Coin>? coins,
    List<TrendingCoin>? trendingCoins,
    GlobalMarket? globalMarket,
    Set<String>? favorites,
    String? searchQuery,
    int? currentPage,
    bool? isLoadingMore,
    bool? hasReachedMax,
    String? errorMessage,
    bool? isOffline,
  }) =>
      MarketState(
        status: status ?? this.status,
        coins: coins ?? this.coins,
        trendingCoins: trendingCoins ?? this.trendingCoins,
        globalMarket: globalMarket ?? this.globalMarket,
        favorites: favorites ?? this.favorites,
        searchQuery: searchQuery ?? this.searchQuery,
        currentPage: currentPage ?? this.currentPage,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasReachedMax: hasReachedMax ?? this.hasReachedMax,
        errorMessage: errorMessage,
        isOffline: isOffline ?? this.isOffline,
      );

  @override
  List<Object?> get props => [
        status, coins, trendingCoins, globalMarket, favorites,
        searchQuery, currentPage, isLoadingMore, hasReachedMax,
        errorMessage, isOffline,
      ];
}
