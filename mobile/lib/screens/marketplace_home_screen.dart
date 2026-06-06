import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'category_listing_screen.dart';
import 'create_listing_screen.dart';
import 'listing_details_screen.dart';
import 'search_filter_screen.dart';

class MarketplaceHomeScreen extends StatelessWidget {
  const MarketplaceHomeScreen({super.key});

  static const routeName = '/marketplace-home';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Local Market',
      currentIndex: 0,
      actions: [
        IconButton(
          tooltip: 'Create listing',
          onPressed: () => Navigator.pushNamed(context, CreateListingScreen.routeName),
          icon: const Icon(Icons.add_box_outlined),
        ),
      ],
      body: PagePadding(
        child: ListView(
          children: [
            Text(
              'Find local listings and services',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Search nearby sellers, freelance help, classified items, and bookable local services.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 18),
            TextField(
              readOnly: true,
              onTap: () => Navigator.pushNamed(context, SearchFilterScreen.routeName),
              decoration: const InputDecoration(
                hintText: 'Search furniture, services, freelancers...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Categories'),
            const SizedBox(height: 12),
            GridView.builder(
              itemCount: categories.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.02,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];
                return MarketCard(
                  onTap: () =>
                      Navigator.pushNamed(context, CategoryListingScreen.routeName),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconTile(icon: category.icon, color: category.accent),
                      const Spacer(),
                      Text(
                        category.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        category.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Featured nearby'),
            const SizedBox(height: 12),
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
                            Text(
                              listing.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${listing.seller} - ${listing.location}',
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
                      const Icon(Icons.chevron_right_rounded, color: AppTheme.muted),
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
