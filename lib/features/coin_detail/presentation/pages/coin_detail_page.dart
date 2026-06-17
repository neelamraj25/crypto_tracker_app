import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../bloc/coin_detail_bloc.dart';
import '../bloc/coin_detail_event.dart';
import '../bloc/coin_detail_state.dart';
import '../widgets/market_stats_card.dart';
import '../../../../core/utils/number_formatter.dart';
import '../../../../core/di/injection_container.dart';

class CoinDetailPage extends StatelessWidget {
  final String coinId;
  final String coinSymbol;
  final int? rank;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const CoinDetailPage({
    super.key,
    required this.coinId,
    required this.coinSymbol,
    this.rank,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<CoinDetailBloc>()..add(LoadCoinDetail(coinId)),
      child: _CoinDetailView(
        coinSymbol: coinSymbol,
        rank: rank,
        isFavorite: isFavorite,
        onFavoriteTap: onFavoriteTap,
      ),
    );
  }
}

class _CoinDetailView extends StatefulWidget {
  final String coinSymbol;
  final int? rank;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const _CoinDetailView({
    required this.coinSymbol,
    this.rank,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<_CoinDetailView> createState() => _CoinDetailViewState();
}

class _CoinDetailViewState extends State<_CoinDetailView> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.coinSymbol} · ${l10n.rank} #${widget.rank ?? '-'}',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.star : Icons.star_border,
              color: _isFavorite ? const Color(0xFF4CAF50) : null,
            ),
            onPressed: () {
              setState(() => _isFavorite = !_isFavorite);
              widget.onFavoriteTap();
            },
          ),
        ],
      ),
      body: BlocBuilder<CoinDetailBloc, CoinDetailState>(
        builder: (context, state) {
          if (state.status == CoinDetailStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.status == CoinDetailStatus.failure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(state.errorMessage ?? l10n.errorLoadingData),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context
                        .read<CoinDetailBloc>()
                        .add(LoadCoinDetail(state.coinDetail?.id ?? '')),
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            );
          }
          if (state.coinDetail == null) return const SizedBox.shrink();

          final coin = state.coinDetail!;
          final isNeg = (coin.priceChangePercentage24h ?? 0) < 0;
          final changeColor = isNeg ? const Color(0xFFE05252) : const Color(0xFF4CAF50);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (coin.imageUrl != null)
                      CachedNetworkImage(
                        imageUrl: coin.imageUrl!,
                        width: 40,
                        height: 40,
                        errorWidget: (_, __, ___) =>
                            const Icon(Icons.currency_bitcoin, size: 40),
                      ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(coin.name.toUpperCase(),
                            style: theme.textTheme.labelSmall?.copyWith(fontSize: 11)),
                        Text(
                          NumberFormatter.formatPrice(coin.currentPrice),
                          style: theme.textTheme.displaySmall
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: changeColor.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    isNeg ? Icons.arrow_drop_down : Icons.arrow_drop_up,
                                    color: changeColor,
                                    size: 14,
                                  ),
                                  Text(
                                    NumberFormatter.formatPercent(coin.priceChangePercentage24h),
                                    style: TextStyle(
                                        color: changeColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text('24h', style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(l10n.marketStats,
                    style: theme.textTheme.labelSmall?.copyWith(fontSize: 11)),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 1.8,
                  children: [
                    MarketStatsCard(
                      label: l10n.marketCap,
                      value: NumberFormatter.formatLargeNumber(coin.marketCap),
                    ),
                    MarketStatsCard(
                      label: l10n.volume24h,
                      value: NumberFormatter.formatLargeNumber(coin.totalVolume),
                    ),
                    MarketStatsCard(
                      label: l10n.allTimeHigh,
                      value: NumberFormatter.formatPrice(coin.ath),
                      subValue: NumberFormatter.formatPercent(coin.athChangePercentage),
                      subValueColor: (coin.athChangePercentage ?? 0) < 0
                          ? const Color(0xFFE05252)
                          : const Color(0xFF4CAF50),
                    ),
                    MarketStatsCard(
                      label: l10n.allTimeLow,
                      value: NumberFormatter.formatPrice(coin.atl),
                      subValue: NumberFormatter.formatPercent(coin.atlChangePercentage),
                      subValueColor: (coin.atlChangePercentage ?? 0) < 0
                          ? const Color(0xFFE05252)
                          : const Color(0xFF4CAF50),
                    ),
                    MarketStatsCard(
                      label: l10n.circulatingSupply,
                      value: NumberFormatter.formatSupply(
                          coin.circulatingSupply, coin.symbol),
                    ),
                    MarketStatsCard(
                      label: l10n.maxSupply,
                      value: coin.maxSupply != null
                          ? NumberFormatter.formatSupply(coin.maxSupply, coin.symbol)
                          : l10n.uncapped,
                    ),
                  ],
                ),
                if (coin.description != null && coin.description!.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text('${l10n.about} ${coin.name.toUpperCase()}',
                      style: theme.textTheme.labelSmall?.copyWith(fontSize: 11)),
                  const SizedBox(height: 8),
                  Text(
                    _stripHtml(coin.description!),
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.5),
                  ),
                ],
                const SizedBox(height: 24),
                Text('○ ${l10n.source}',
                    style: theme.textTheme.labelSmall?.copyWith(fontSize: 10)),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  String _stripHtml(String html) {
    return html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }
}
