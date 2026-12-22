import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../domain/entities/trending_coin.dart';
import '../../../../core/utils/number_formatter.dart';

class TrendingSection extends StatelessWidget {
  final List<TrendingCoin> coins;
  final ValueChanged<TrendingCoin>? onCoinTap;
  final VoidCallback? onSeeAll;

  const TrendingSection({
    super.key,
    required this.coins,
    this.onCoinTap,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Text('🔥 ', style: TextStyle(fontSize: 12)),
                  Text(
                    l10n.trending,
                    style: theme.textTheme.labelSmall?.copyWith(fontSize: 11),
                  ),
                ],
              ),
              Text(
                '${coins.length} ${l10n.coinsArrow}',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 11,
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 110,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: coins.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder:
                (context, index) => _TrendingCard(
                  coin: coins[index],
                  onTap: () => onCoinTap?.call(coins[index]),
                ),
          ),
        ),
      ],
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final TrendingCoin coin;
  final VoidCallback? onTap;

  const _TrendingCard({required this.coin, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isNeg = (coin.priceChangePercentage24h ?? 0) < 0;
    final changeColor =
        isNeg ? const Color(0xFFE05252) : const Color(0xFF4CAF50);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          width: 130,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  if (coin.thumb != null)
                    CachedNetworkImage(
                      imageUrl: coin.thumb!,
                      width: 24,
                      height: 24,
                      errorWidget:
                          (_, __, ___) =>
                              const Icon(Icons.currency_bitcoin, size: 24),
                    )
                  else
                    const Icon(Icons.currency_bitcoin, size: 24),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          coin.symbol.toUpperCase(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        if (coin.rank != null)
                          Text(
                            '#${coin.rank}',
                            style: theme.textTheme.labelSmall?.copyWith(
                              fontSize: 10,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              Text(
                coin.name,
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      coin.price != null
                          ? NumberFormatter.formatPrice(coin.price)
                          : 'N/A',
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 10),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: changeColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      NumberFormatter.formatPercent(
                        coin.priceChangePercentage24h,
                      ),
                      style: TextStyle(
                        color: changeColor,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
