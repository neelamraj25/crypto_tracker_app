import 'package:equatable/equatable.dart';

class TrendingCoin extends Equatable {
  final String id;
  final String name;
  final String symbol;
  final String? thumb;
  final int? rank;
  final double? price;
  final double? priceChangePercentage24h;

  const TrendingCoin({
    required this.id,
    required this.name,
    required this.symbol,
    this.thumb,
    this.rank,
    this.price,
    this.priceChangePercentage24h,
  });

  @override
  List<Object?> get props => [id, name, symbol];
}
