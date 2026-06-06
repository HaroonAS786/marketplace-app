import 'package:flutter/material.dart';

import 'screens/auth_screen.dart';
import 'screens/booking_request_screen.dart';
import 'screens/category_listing_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/create_listing_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/listing_details_screen.dart';
import 'screens/marketplace_home_screen.dart';
import 'screens/my_listings_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/payment_checkout_screen.dart';
import 'screens/search_filter_screen.dart';
import 'screens/seller_profile_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/user_profile_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const LocalMarketApp());
}

class LocalMarketApp extends StatelessWidget {
  const LocalMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local Marketplace',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        AuthScreen.routeName: (_) => const AuthScreen(),
        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        MarketplaceHomeScreen.routeName: (_) => const MarketplaceHomeScreen(),
        CategoryListingScreen.routeName: (_) => const CategoryListingScreen(),
        SearchFilterScreen.routeName: (_) => const SearchFilterScreen(),
        ListingDetailsScreen.routeName: (_) => const ListingDetailsScreen(),
        SellerProfileScreen.routeName: (_) => const SellerProfileScreen(),
        CreateListingScreen.routeName: (_) => const CreateListingScreen(),
        ChatScreen.routeName: (_) => const ChatScreen(),
        BookingRequestScreen.routeName: (_) => const BookingRequestScreen(),
        PaymentCheckoutScreen.routeName: (_) => const PaymentCheckoutScreen(),
        MyListingsScreen.routeName: (_) => const MyListingsScreen(),
        FavoritesScreen.routeName: (_) => const FavoritesScreen(),
        UserProfileScreen.routeName: (_) => const UserProfileScreen(),
      },
    );
  }
}
