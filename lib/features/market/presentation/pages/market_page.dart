import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../bloc/market_bloc.dart';
import '../bloc/market_event.dart';
import '../bloc/market_state.dart';
import '../widgets/coin_list_item.dart';
import '../widgets/global_market_card.dart';
import '../widgets/trending_section.dart';
import '../../../coin_detail/presentation/pages/coin_detail_page.dart';
import '../../../../settings/cubit/settings_cubit.dart';

class MarketPage extends StatefulWidget {
  const MarketPage({super.key});

  @override
  State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<MarketBloc>().add(const LoadMarketData());
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<MarketBloc>().add(const LoadMoreCoins());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<MarketBloc>().add(const RefreshMarketData());
          await Future.delayed(const Duration(milliseconds: 800));
        },
        child: BlocBuilder<MarketBloc, MarketState>(
          builder: (context, state) {
            return CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverAppBar(
                  floating: true,
                  snap: true,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFF4CAF50),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${l10n.live} / ${l10n.marketData}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.hub_outlined,
                              size: 19,
                              color: theme.colorScheme.surface,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.markets,
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  actions: [
                    PopupMenuButton<String>(
                      tooltip: l10n.language,
                      icon: const Icon(Icons.more_horiz),
                      onSelected:
                          (languageCode) => context
                              .read<SettingsCubit>()
                              .setLocale(Locale(languageCode)),
                      itemBuilder: (context) {
                        final selectedLanguage =
                            context
                                .read<SettingsCubit>()
                                .state
                                .locale
                                .languageCode;
                        return [
                          CheckedPopupMenuItem(
                            value: 'en',
                            checked: selectedLanguage == 'en',
                            child: Text(l10n.english),
                          ),
                          CheckedPopupMenuItem(
                            value: 'hi',
                            checked: selectedLanguage == 'hi',
                            child: Text(l10n.hindi),
                          ),
                        ];
                      },
                    ),
                  ],
                ),
                if (state.isOffline)
                  SliverToBoxAdapter(
                    child: Container(
                      color: Colors.orange.withValues(alpha: 0.15),
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.wifi_off,
                            size: 14,
                            color: Colors.orange,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            l10n.offlineMode,
                            style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (state.status == MarketStatus.loading)
                  const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state.status == MarketStatus.failure &&
                    state.coins.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 48,
                            color: Colors.grey,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.errorMessage ?? l10n.errorLoadingData,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed:
                                () => context.read<MarketBloc>().add(
                                  const LoadMarketData(),
                                ),
                            child: Text(l10n.retry),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  if (state.globalMarket != null)
                    SliverToBoxAdapter(
                      child: GlobalMarketCard(market: state.globalMarket!),
                    ),
                  if (state.trendingCoins.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: TrendingSection(
                          coins: state.trendingCoins,
                          onCoinTap:
                              (coin) => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => CoinDetailPage(
                                        coinId: coin.id,
                                        coinSymbol: coin.symbol.toUpperCase(),
                                        rank: coin.rank,
                                        isFavorite: state.favorites.contains(
                                          coin.id,
                                        ),
                                        onFavoriteTap:
                                            () =>
                                                context.read<MarketBloc>().add(
                                                  ToggleFavoriteEvent(coin.id),
                                                ),
                                      ),
                                ),
                              ),
                        ),
                      ),
                    ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: TextField(
                        controller: _searchController,
                        onChanged:
                            (q) =>
                                context.read<MarketBloc>().add(SearchCoins(q)),
                        decoration: InputDecoration(
                          hintText: l10n.searchCoins,
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Colors.grey,
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (state.filteredCoins.isEmpty &&
                      state.searchQuery.isNotEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.search_off_outlined,
                              size: 48,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.noSearchResults,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    )
                  else ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Row(
                          children: [
                            Text(
                              '#',
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(width: 48),
                            Text(
                              l10n.asset,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 10,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              l10n.price24h,
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final coins = state.filteredCoins;
                          if (index < coins.length) {
                            final coin = coins[index];
                            return CoinListItem(
                              coin: coin,
                              isFavorite: state.favorites.contains(coin.id),
                              onFavoriteTap:
                                  () => context.read<MarketBloc>().add(
                                    ToggleFavoriteEvent(coin.id),
                                  ),
                              onTap:
                                  () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => CoinDetailPage(
                                            coinId: coin.id,
                                            coinSymbol:
                                                coin.symbol.toUpperCase(),
                                            rank: coin.marketCapRank,
                                            isFavorite: state.favorites
                                                .contains(coin.id),
                                            onFavoriteTap:
                                                () => context
                                                    .read<MarketBloc>()
                                                    .add(
                                                      ToggleFavoriteEvent(
                                                        coin.id,
                                                      ),
                                                    ),
                                          ),
                                    ),
                                  ),
                            );
                          }
                          if (state.isLoadingMore) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }
                          return null;
                        },
                        childCount:
                            state.filteredCoins.length +
                            (state.isLoadingMore ? 1 : 0),
                      ),
                    ),
                  ],
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
