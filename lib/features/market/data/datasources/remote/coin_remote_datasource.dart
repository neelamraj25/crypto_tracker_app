import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../models/coin_model.dart';
import '../../models/global_market_model.dart';
import '../../models/trending_coin_model.dart';

abstract class CoinRemoteDataSource {
  Future<List<CoinModel>> getCoins(int page);
  Future<GlobalMarketModel> getGlobalMarket();
  Future<List<TrendingCoinModel>> getTrendingCoins();
}

class CoinRemoteDataSourceImpl implements CoinRemoteDataSource {
  final http.Client client;
  CoinRemoteDataSourceImpl(this.client);

  @override
  Future<List<CoinModel>> getCoins(int page) async {
    final response = await client.get(Uri.parse(ApiConstants.coinList(page)));
    if (response.statusCode == 200) {
      return (jsonDecode(response.body) as List)
          .map((e) => CoinModel.fromJson(e))
          .toList();
    }
    throw ServerException('Failed to load coins: ${response.statusCode}');
  }

  @override
  Future<GlobalMarketModel> getGlobalMarket() async {
    final response = await client.get(Uri.parse(ApiConstants.global));
    if (response.statusCode == 200) {
      return GlobalMarketModel.fromJson(jsonDecode(response.body));
    }
    throw ServerException('Failed to load global market: ${response.statusCode}');
  }

  @override
  Future<List<TrendingCoinModel>> getTrendingCoins() async {
    final response = await client.get(Uri.parse(ApiConstants.trending));
    if (response.statusCode == 200) {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final coins = (body['coins'] as List? ?? []);
      return coins.map((e) => TrendingCoinModel.fromJson(e)).toList();
    }
    throw ServerException('Failed to load trending: ${response.statusCode}');
  }
}
