import 'package:equatable/equatable.dart';

class GlobalMarket extends Equatable {
  final double? totalMarketCap;
  final double? totalVolume;
  final double? marketCapChangePercentage24h;

  const GlobalMarket({
    this.totalMarketCap,
    this.totalVolume,
    this.marketCapChangePercentage24h,
  });

  @override
  List<Object?> get props => [totalMarketCap, totalVolume, marketCapChangePercentage24h];
}
