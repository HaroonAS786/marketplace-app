import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'listing_details_screen.dart';

class SearchFilterScreen extends StatefulWidget {
  const SearchFilterScreen({super.key});

  static const routeName = '/search-filter';

  @override
  State<SearchFilterScreen> createState() => _SearchFilterScreenState();
}

class _SearchFilterScreenState extends State<SearchFilterScreen> {
  String _type = 'All';
  String _radius = '25 km';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Search',
      currentIndex: 1,
      body: PagePadding(
        child: ListView(
          children: [
            Text('Search marketplace', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Find services, local products, freelancers, and community listings.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 18),
            const TextField(
              decoration: InputDecoration(
                hintText: 'Try “website”, “table”, “home styling”',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
            const SizedBox(height: 14),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'All', label: Text('All')),
                ButtonSegment(value: 'Service', label: Text('Services')),
                ButtonSegment(value: 'Product', label: Text('Products')),
              ],
              selected: {_type},
              onSelectionChanged: (values) => setState(() => _type = values.first),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _radius,
              decoration: const InputDecoration(
                labelText: 'Search radius',
                prefixIcon: Icon(Icons.near_me_rounded),
              ),
              items: const ['5 km', '10 km', '25 km', '50 km']
                  .map((radius) => DropdownMenuItem(value: radius, child: Text(radius)))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _radius = value);
                }
              },
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Results'),
            const SizedBox(height: 12),
            ...listings.map(
              (listing) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: MarketCard(
                  onTap: () =>
                      Navigator.pushNamed(context, ListingDetailsScreen.routeName),
                  child: Row(
                    children: [
                      IconTile(icon: Icons.search_rounded, color: listing.accent),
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
                              '${listing.category} - ${listing.location}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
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
              ),
            ),
          ],
        ),
      ),
    );
  }
}
