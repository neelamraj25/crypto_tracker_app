class ApiConstants {
  static const String baseUrl = 'https://api.coingecko.com/api/v3';
  static const String coinsMarkets = '$baseUrl/coins/markets';
  static const String global = '$baseUrl/global';
  static const String trending = '$baseUrl/search/trending';
  static String coinDetail(String id) =>
      '$baseUrl/coins/$id?localization=false&tickers=false&market_data=true&community_data=false&developer_data=false';
  static String coinList(int page) =>
      '$coinsMarkets?vs_currency=usd&order=market_cap_desc&per_page=20&page=$page';
}
