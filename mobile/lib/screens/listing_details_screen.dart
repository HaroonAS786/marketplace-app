import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'booking_request_screen.dart';
import 'chat_screen.dart';
import 'payment_checkout_screen.dart';
import 'seller_profile_screen.dart';

class ListingDetailsScreen extends StatelessWidget {
  const ListingDetailsScreen({super.key});

  static const routeName = '/listing-details';

  @override
  Widget build(BuildContext context) {
    final listing = listings.first;

    return MarketScaffold(
      title: 'Listing details',
      body: PagePadding(
        child: ListView(
          children: [
            Container(
              height: 210,
              decoration: BoxDecoration(
                color: listing.accent.withOpacity(0.12),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(Icons.image_rounded, size: 64, color: listing.accent),
            ),
            const SizedBox(height: 18),
            Text(listing.title, style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              '${listing.type} in ${listing.location}',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Chip(
                  avatar: const Icon(Icons.star_rounded, size: 16),
                  label: Text(listing.rating.toStringAsFixed(1)),
                ),
                const SizedBox(width: 8),
                Chip(label: Text(listing.category)),
                const Spacer(),
                Text(
                  '${listing.currency} ${listing.price}',
                  style: const TextStyle(
                    color: AppTheme.primary,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              'Two-hour local consultation for layout, styling, and practical decor ideas. Ideal for apartments, rentals, small homes, and listing preparation.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Seller'),
            const SizedBox(height: 10),
            MarketCard(
              onTap: () => Navigator.pushNamed(context, SellerProfileScreen.routeName),
              child: Row(
                children: [
                  const IconTile(icon: Icons.verified_rounded, color: AppTheme.green),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(featuredSeller.name,
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          '${featuredSeller.rating} stars - ${featuredSeller.completedJobs} completed jobs',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppTheme.muted),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () => Navigator.pushNamed(context, ChatScreen.routeName),
              icon: const Icon(Icons.chat_bubble_rounded),
              label: const Text('Chat with seller'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, BookingRequestScreen.routeName),
              icon: const Icon(Icons.calendar_month_rounded),
              label: const Text('Send booking request'),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, PaymentCheckoutScreen.routeName),
              icon: const Icon(Icons.payments_rounded),
              label: const Text('Open checkout'),
            ),
          ],
        ),
      ),
    );
  }
}
