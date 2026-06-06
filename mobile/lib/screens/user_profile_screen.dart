import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'create_listing_screen.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  static const routeName = '/user-profile';

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool _buyerMode = true;
  bool _pushUpdates = true;

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Profile',
      currentIndex: 4,
      body: PagePadding(
        child: ListView(
          children: [
            MarketCard(
              child: Row(
                children: [
                  Container(
                    width: 66,
                    height: 66,
                    decoration: BoxDecoration(
                      color: AppTheme.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text(
                        'E',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ethan Clark',
                            style: Theme.of(context).textTheme.titleLarge),
                        Text(
                          _buyerMode ? 'Buyer profile - Austin, TX' : 'Seller profile',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit profile',
                    onPressed: () {},
                    icon: const Icon(Icons.edit_rounded),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: true,
                  icon: Icon(Icons.person_rounded),
                  label: Text('Buyer'),
                ),
                ButtonSegment(
                  value: false,
                  icon: Icon(Icons.store_rounded),
                  label: Text('Seller'),
                ),
              ],
              selected: {_buyerMode},
              onSelectionChanged: (values) => setState(() => _buyerMode = values.first),
            ),
            const SizedBox(height: 18),
            MarketCard(
              child: Row(
                children: [
                  const IconTile(icon: Icons.notifications_rounded, color: AppTheme.green),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Push updates',
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          'Chat, booking, payment, and moderation alerts',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _pushUpdates,
                    onChanged: (value) => setState(() => _pushUpdates = value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => Navigator.pushNamed(context, CreateListingScreen.routeName),
              icon: const Icon(Icons.add_business_rounded),
              label: const Text('Create seller listing'),
            ),
          ],
        ),
      ),
    );
  }
}
