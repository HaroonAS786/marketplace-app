import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';

class PaymentCheckoutScreen extends StatefulWidget {
  const PaymentCheckoutScreen({super.key});

  static const routeName = '/payment-checkout';

  @override
  State<PaymentCheckoutScreen> createState() => _PaymentCheckoutScreenState();
}

class _PaymentCheckoutScreenState extends State<PaymentCheckoutScreen> {
  String _method = 'Card';

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Checkout',
      body: PagePadding(
        child: ListView(
          children: [
            Text('Payment-ready checkout',
                style: Theme.of(context).textTheme.displaySmall),
            const SizedBox(height: 8),
            Text(
              'Create a payment intent once buyer and seller agree on the booking.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 20),
            MarketCard(
              child: Column(
                children: [
                  _LineItem(label: 'Listing', value: 'USD 120.00'),
                  const Divider(height: 24),
                  _LineItem(label: 'Marketplace fee-ready', value: 'USD 0.00'),
                  const Divider(height: 24),
                  _LineItem(
                    label: 'Estimated total',
                    value: 'USD 120.00',
                    isStrong: true,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'Card',
                  icon: Icon(Icons.credit_card_rounded),
                  label: Text('Card'),
                ),
                ButtonSegment(
                  value: 'Wallet',
                  icon: Icon(Icons.account_balance_wallet_rounded),
                  label: Text('Wallet'),
                ),
              ],
              selected: {_method},
              onSelectionChanged: (values) => setState(() => _method = values.first),
            ),
            const SizedBox(height: 18),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Card number',
                prefixIcon: Icon(Icons.credit_card_rounded),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.lock_rounded),
              label: Text('Create $_method payment intent'),
            ),
          ],
        ),
      ),
    );
  }
}

class _LineItem extends StatelessWidget {
  const _LineItem({
    required this.label,
    required this.value,
    this.isStrong = false,
  });

  final String label;
  final String value;
  final bool isStrong;

  @override
  Widget build(BuildContext context) {
    final style = isStrong
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.bodyLarge;

    return Row(
      children: [
        Expanded(child: Text(label, style: style)),
        Text(value, style: style),
      ],
    );
  }
}
