import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'listing_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  static const routeName = '/favorites';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Favorites',
      currentIndex: 2,
      body: PagePadding(
        child: ListView(
          children: [
            Text('Saved listings', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Keep interesting listings ready for chat, booking, or checkout later.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 20),
            ...listings.take(2).map(
              (listing) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: MarketCard(
                  onTap: () =>
                      Navigator.pushNamed(context, ListingDetailsScreen.routeName),
                  child: Row(
                    children: [
                      IconTile(icon: Icons.favorite_rounded, color: AppTheme.coral),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listing.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '${listing.seller} - ${listing.location}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
