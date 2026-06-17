import 'package:equatable/equatable.dart';

abstract class CoinDetailEvent extends Equatable {
  const CoinDetailEvent();
  @override
  List<Object?> get props => [];
}

class LoadCoinDetail extends CoinDetailEvent {
  final String coinId;
  const LoadCoinDetail(this.coinId);
  @override
  List<Object?> get props => [coinId];
}
