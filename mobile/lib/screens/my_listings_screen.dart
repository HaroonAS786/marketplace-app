import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'create_listing_screen.dart';
import 'listing_details_screen.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  static const routeName = '/my-listings';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'My listings',
      currentIndex: 3,
      actions: [
        IconButton(
          tooltip: 'Create listing',
          onPressed: () => Navigator.pushNamed(context, CreateListingScreen.routeName),
          icon: const Icon(Icons.add_rounded),
        ),
      ],
      body: PagePadding(
        child: ListView(
          children: [
            Text('Seller dashboard', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Manage active listings, inquiries, bookings, and moderation-ready status.',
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
                      IconTile(icon: Icons.list_alt_rounded, color: listing.accent),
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
                              'Active - ${listing.currency} ${listing.price}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.edit_rounded, color: AppTheme.muted),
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
