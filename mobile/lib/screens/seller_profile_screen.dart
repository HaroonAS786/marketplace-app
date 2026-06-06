import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'chat_screen.dart';

class SellerProfileScreen extends StatelessWidget {
  const SellerProfileScreen({super.key});

  static const routeName = '/seller-profile';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Seller profile',
      body: PagePadding(
        child: ListView(
          children: [
            MarketCard(
              child: Column(
                children: [
                  Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.store_rounded,
                      color: AppTheme.primary,
                      size: 38,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    featuredSeller.name,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    featuredSeller.bio,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.muted,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      _StatTile(
                        icon: Icons.star_rounded,
                        value: featuredSeller.rating.toStringAsFixed(1),
                        label: 'Rating',
                        color: AppTheme.amber,
                      ),
                      const SizedBox(width: 10),
                      _StatTile(
                        icon: Icons.task_alt_rounded,
                        value: '${featuredSeller.completedJobs}',
                        label: 'Jobs',
                        color: AppTheme.green,
                      ),
                      const SizedBox(width: 10),
                      _StatTile(
                        icon: Icons.schedule_rounded,
                        value: '15m',
                        label: 'Reply',
                        color: AppTheme.primary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            MarketCard(
              child: Row(
                children: [
                  const IconTile(icon: Icons.location_on_rounded, color: AppTheme.coral),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      featuredSeller.location,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () => Navigator.pushNamed(context, ChatScreen.routeName),
              icon: const Icon(Icons.chat_bubble_rounded),
              label: const Text('Message seller'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value, style: Theme.of(context).textTheme.titleMedium),
            Text(label, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
