import 'dart:convert';
import '../../domain/entities/global_market.dart';

class GlobalMarketModel extends GlobalMarket {
  const GlobalMarketModel({
    super.totalMarketCap,
    super.totalVolume,
    super.marketCapChangePercentage24h,
  });

  factory GlobalMarketModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final mcap = data['total_market_cap'] as Map<String, dynamic>?;
    final vol = data['total_volume'] as Map<String, dynamic>?;
    return GlobalMarketModel(
      totalMarketCap: (mcap?['usd'] as num?)?.toDouble(),
      totalVolume: (vol?['usd'] as num?)?.toDouble(),
      marketCapChangePercentage24h:
          (data['market_cap_change_percentage_24h_usd'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': {
          'total_market_cap': {'usd': totalMarketCap},
          'total_volume': {'usd': totalVolume},
          'market_cap_change_percentage_24h_usd': marketCapChangePercentage24h,
        }
      };

  static GlobalMarketModel fromCacheString(String source) =>
      GlobalMarketModel.fromJson(jsonDecode(source));

  String toCacheString() => jsonEncode(toJson());
}
