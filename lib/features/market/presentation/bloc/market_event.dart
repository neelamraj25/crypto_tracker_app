import 'package:equatable/equatable.dart';

abstract class MarketEvent extends Equatable {
  const MarketEvent();
  @override
  List<Object?> get props => [];
}

class LoadMarketData extends MarketEvent {
  const LoadMarketData();
}

class RefreshMarketData extends MarketEvent {
  const RefreshMarketData();
}

class LoadMoreCoins extends MarketEvent {
  const LoadMoreCoins();
}

class SearchCoins extends MarketEvent {
  final String query;
  const SearchCoins(this.query);
  @override
  List<Object?> get props => [query];
}

class ToggleFavoriteEvent extends MarketEvent {
  final String coinId;
  const ToggleFavoriteEvent(this.coinId);
  @override
  List<Object?> get props => [coinId];
}
