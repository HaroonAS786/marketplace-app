import 'package:flutter/material.dart';

import '../screens/favorites_screen.dart';
import '../screens/marketplace_home_screen.dart';
import '../screens/my_listings_screen.dart';
import '../screens/search_filter_screen.dart';
import '../screens/user_profile_screen.dart';
import '../theme/app_theme.dart';

class MarketScaffold extends StatelessWidget {
  const MarketScaffold({
    super.key,
    required this.title,
    required this.body,
    this.currentIndex,
    this.actions,
  });

  final String title;
  final Widget body;
  final int? currentIndex;
  final List<Widget>? actions;

  static const _routes = [
    MarketplaceHomeScreen.routeName,
    SearchFilterScreen.routeName,
    FavoritesScreen.routeName,
    MyListingsScreen.routeName,
    UserProfileScreen.routeName,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: SafeArea(child: body),
      bottomNavigationBar: currentIndex == null
          ? null
          : NavigationBar(
              selectedIndex: currentIndex!,
              onDestinationSelected: (index) {
                final route = _routes[index];
                if (ModalRoute.of(context)?.settings.name == route) {
                  return;
                }
                Navigator.pushNamedAndRemoveUntil(context, route, (item) => false);
              },
              destinations: const [
                NavigationDestination(
                  selectedIcon: Icon(Icons.home_rounded),
                  icon: Icon(Icons.home_outlined),
                  label: 'Home',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.search_rounded),
                  icon: Icon(Icons.search_outlined),
                  label: 'Search',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.favorite_rounded),
                  icon: Icon(Icons.favorite_border_rounded),
                  label: 'Saved',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.list_alt_rounded),
                  icon: Icon(Icons.list_alt_outlined),
                  label: 'Listings',
                ),
                NavigationDestination(
                  selectedIcon: Icon(Icons.person_rounded),
                  icon: Icon(Icons.person_outline_rounded),
                  label: 'Profile',
                ),
              ],
            ),
    );
  }
}

class PagePadding extends StatelessWidget {
  const PagePadding({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: child,
    );
  }
}

class MarketCard extends StatelessWidget {
  const MarketCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.color = Colors.white,
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.line),
        boxShadow: [
          BoxShadow(
            color: AppTheme.ink.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) {
      return content;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: content,
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
        if (actionLabel != null)
          TextButton(onPressed: onAction, child: Text(actionLabel!)),
      ],
    );
  }
}

class IconTile extends StatelessWidget {
  const IconTile({
    super.key,
    required this.icon,
    required this.color,
  });

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color),
    );
  }
}
