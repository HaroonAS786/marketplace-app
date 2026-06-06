import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'payment_checkout_screen.dart';

class BookingRequestScreen extends StatelessWidget {
  const BookingRequestScreen({super.key});

  static const routeName = '/booking-request';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Booking request',
      body: PagePadding(
        child: ListView(
          children: [
            Text('Request a booking', style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Send your preferred date and details to the seller before checkout.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Preferred date',
                prefixIcon: Icon(Icons.calendar_month_rounded),
              ),
            ),
            const SizedBox(height: 14),
            const TextField(
              minLines: 5,
              maxLines: 7,
              decoration: InputDecoration(
                labelText: 'Message',
                hintText: 'Share scope, timing, address, or delivery needs',
                prefixIcon: Icon(Icons.notes_rounded),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, PaymentCheckoutScreen.routeName),
              icon: const Icon(Icons.send_rounded),
              label: const Text('Send request'),
            ),
          ],
        ),
      ),
    );
  }
}
