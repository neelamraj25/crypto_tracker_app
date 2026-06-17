import 'package:equatable/equatable.dart';
import '../../domain/entities/coin_detail.dart';

enum CoinDetailStatus { initial, loading, success, failure }

class CoinDetailState extends Equatable {
  final CoinDetailStatus status;
  final CoinDetail? coinDetail;
  final String? errorMessage;

  const CoinDetailState({
    this.status = CoinDetailStatus.initial,
    this.coinDetail,
    this.errorMessage,
  });

  CoinDetailState copyWith({
    CoinDetailStatus? status,
    CoinDetail? coinDetail,
    String? errorMessage,
  }) =>
      CoinDetailState(
        status: status ?? this.status,
        coinDetail: coinDetail ?? this.coinDetail,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [status, coinDetail, errorMessage];
}
