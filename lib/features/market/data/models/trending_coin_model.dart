import 'dart:convert';
import '../../domain/entities/trending_coin.dart';

class TrendingCoinModel extends TrendingCoin {
  const TrendingCoinModel({
    required super.id,
    required super.name,
    required super.symbol,
    super.thumb,
    super.rank,
    super.price,
    super.priceChangePercentage24h,
  });

  factory TrendingCoinModel.fromJson(Map<String, dynamic> json) {
    final item = json['item'] as Map<String, dynamic>? ?? json;
    final data = item['data'] as Map<String, dynamic>?;
    final priceMap = data?['price_change_percentage_24h'] as Map<String, dynamic>?;
    return TrendingCoinModel(
      id: item['id'] ?? '',
      name: item['name'] ?? '',
      symbol: item['symbol'] ?? '',
      thumb: item['thumb'],
      rank: item['market_cap_rank'] as int?,
      price: (data?['price'] as num?)?.toDouble(),
      priceChangePercentage24h: (priceMap?['usd'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'item': {
          'id': id,
          'name': name,
          'symbol': symbol,
          'thumb': thumb,
          'market_cap_rank': rank,
          'data': {
            'price': price,
            'price_change_percentage_24h': {'usd': priceChangePercentage24h},
          },
        }
      };

  static List<TrendingCoinModel> listFromJson(String source) =>
      (jsonDecode(source) as List).map((e) => TrendingCoinModel.fromJson(e)).toList();

  static String listToJson(List<TrendingCoinModel> coins) =>
      jsonEncode(coins.map((c) => c.toJson()).toList());
}
