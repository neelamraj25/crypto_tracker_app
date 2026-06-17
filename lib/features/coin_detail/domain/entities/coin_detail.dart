import 'package:equatable/equatable.dart';

class CoinDetail extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String? imageUrl;
  final String? description;
  final int? rank;
  final double? currentPrice;
  final double? priceChangePercentage24h;
  final double? marketCap;
  final double? totalVolume;
  final double? ath;
  final double? athChangePercentage;
  final double? atl;
  final double? atlChangePercentage;
  final double? circulatingSupply;
  final double? maxSupply;

  const CoinDetail({
    required this.id,
    required this.symbol,
    required this.name,
    this.imageUrl,
    this.description,
    this.rank,
    this.currentPrice,
    this.priceChangePercentage24h,
    this.marketCap,
    this.totalVolume,
    this.ath,
    this.athChangePercentage,
    this.atl,
    this.atlChangePercentage,
    this.circulatingSupply,
    this.maxSupply,
  });

  @override
  List<Object?> get props => [id, symbol, name];
}
