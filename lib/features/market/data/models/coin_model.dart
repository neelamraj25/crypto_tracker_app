import 'dart:convert';
import '../../domain/entities/coin.dart';

class CoinModel extends Coin {
  const CoinModel({
    required super.id,
    required super.symbol,
    required super.name,
    super.image,
    super.currentPrice,
    super.marketCap,
    super.marketCapRank,
    super.priceChangePercentage24h,
    super.totalVolume,
  });

  factory CoinModel.fromJson(Map<String, dynamic> json) => CoinModel(
        id: json['id'] ?? '',
        symbol: json['symbol'] ?? '',
        name: json['name'] ?? '',
        image: json['image'],
        currentPrice: (json['current_price'] as num?)?.toDouble(),
        marketCap: (json['market_cap'] as num?)?.toDouble(),
        marketCapRank: json['market_cap_rank'] as int?,
        priceChangePercentage24h:
            (json['price_change_percentage_24h'] as num?)?.toDouble(),
        totalVolume: (json['total_volume'] as num?)?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'symbol': symbol,
        'name': name,
        'image': image,
        'current_price': currentPrice,
        'market_cap': marketCap,
        'market_cap_rank': marketCapRank,
        'price_change_percentage_24h': priceChangePercentage24h,
        'total_volume': totalVolume,
      };

  static List<CoinModel> listFromJson(String source) =>
      (jsonDecode(source) as List).map((e) => CoinModel.fromJson(e)).toList();

  static String listToJson(List<CoinModel> coins) =>
      jsonEncode(coins.map((c) => c.toJson()).toList());
}
