import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/constants/api_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/coin_detail_model.dart';

abstract class CoinDetailRemoteDataSource {
  Future<CoinDetailModel> getCoinDetail(String id);
}

class CoinDetailRemoteDataSourceImpl implements CoinDetailRemoteDataSource {
  final http.Client client;
  CoinDetailRemoteDataSourceImpl(this.client);

  @override
  Future<CoinDetailModel> getCoinDetail(String id) async {
    final response = await client.get(Uri.parse(ApiConstants.coinDetail(id)));
    if (response.statusCode == 200) {
      return CoinDetailModel.fromJson(jsonDecode(response.body));
    }
    throw ServerException('Failed to load coin detail: ${response.statusCode}');
  }
}
