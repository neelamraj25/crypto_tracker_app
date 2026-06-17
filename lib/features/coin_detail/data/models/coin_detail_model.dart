import '../../domain/entities/coin_detail.dart';

class CoinDetailModel extends CoinDetail {
  const CoinDetailModel({
    required super.id,
    required super.symbol,
    required super.name,
    super.imageUrl,
    super.description,
    super.rank,
    super.currentPrice,
    super.priceChangePercentage24h,
    super.marketCap,
    super.totalVolume,
    super.ath,
    super.athChangePercentage,
    super.atl,
    super.atlChangePercentage,
    super.circulatingSupply,
    super.maxSupply,
  });

  factory CoinDetailModel.fromJson(Map<String, dynamic> json) {
    final md = json['market_data'] as Map<String, dynamic>? ?? {};
    final price = md['current_price'] as Map<String, dynamic>?;
    final mcap = md['market_cap'] as Map<String, dynamic>?;
    final vol = md['total_volume'] as Map<String, dynamic>?;
    final athMap = md['ath'] as Map<String, dynamic>?;
    final athChange = md['ath_change_percentage'] as Map<String, dynamic>?;
    final atlMap = md['atl'] as Map<String, dynamic>?;
    final atlChange = md['atl_change_percentage'] as Map<String, dynamic>?;
    final desc = json['description'] as Map<String, dynamic>?;
    final image = json['image'] as Map<String, dynamic>?;

    return CoinDetailModel(
      id: json['id'] ?? '',
      symbol: json['symbol'] ?? '',
      name: json['name'] ?? '',
      imageUrl: image?['large'],
      description: desc?['en'],
      rank: json['market_cap_rank'] as int?,
      currentPrice: (price?['usd'] as num?)?.toDouble(),
      priceChangePercentage24h:
          (md['price_change_percentage_24h'] as num?)?.toDouble(),
      marketCap: (mcap?['usd'] as num?)?.toDouble(),
      totalVolume: (vol?['usd'] as num?)?.toDouble(),
      ath: (athMap?['usd'] as num?)?.toDouble(),
      athChangePercentage: (athChange?['usd'] as num?)?.toDouble(),
      atl: (atlMap?['usd'] as num?)?.toDouble(),
      atlChangePercentage: (atlChange?['usd'] as num?)?.toDouble(),
      circulatingSupply: (md['circulating_supply'] as num?)?.toDouble(),
      maxSupply: (md['max_supply'] as num?)?.toDouble(),
    );
  }
}
