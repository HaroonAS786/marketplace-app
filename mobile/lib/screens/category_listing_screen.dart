import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'listing_details_screen.dart';
import 'search_filter_screen.dart';

class CategoryListingScreen extends StatelessWidget {
  const CategoryListingScreen({super.key});

  static const routeName = '/category-listing';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Category',
      body: PagePadding(
        child: ListView(
          children: [
            Text('Home Services', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Bookable local services, trusted sellers, and nearby help.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, SearchFilterScreen.routeName),
              icon: const Icon(Icons.tune_rounded),
              label: const Text('Search and filter'),
            ),
            const SizedBox(height: 18),
            ...listings.map(
              (listing) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: MarketCard(
                  onTap: () =>
                      Navigator.pushNamed(context, ListingDetailsScreen.routeName),
                  child: Row(
                    children: [
                      IconTile(icon: Icons.sell_rounded, color: listing.accent),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    listing.title,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                const Icon(Icons.star_rounded,
                                    color: AppTheme.amber, size: 18),
                                Text(
                                  listing.rating.toStringAsFixed(1),
                                  style: Theme.of(context).textTheme.labelLarge,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${listing.type} - ${listing.location}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${listing.currency} ${listing.price}',
                              style: const TextStyle(
                                color: AppTheme.primary,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0,
                              ),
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
