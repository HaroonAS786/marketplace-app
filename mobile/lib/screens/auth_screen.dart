import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'marketplace_home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  static const routeName = '/auth';

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  String _role = 'Buyer';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 28),
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.storefront_rounded, color: Colors.white),
            ),
            const SizedBox(height: 26),
            Text(
              _isLogin ? 'Welcome back' : 'Join the marketplace',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              _isLogin
                  ? 'Sign in to search, chat, book, and manage listings.'
                  : 'Create a buyer or seller profile for local commerce.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppTheme.muted,
                  ),
            ),
            const SizedBox(height: 24),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Login')),
                ButtonSegment(value: false, label: Text('Signup')),
              ],
              selected: {_isLogin},
              onSelectionChanged: (values) => setState(() => _isLogin = values.first),
            ),
            const SizedBox(height: 18),
            if (!_isLogin) ...[
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'Buyer',
                    icon: Icon(Icons.person_rounded),
                    label: Text('Buyer'),
                  ),
                  ButtonSegment(
                    value: 'Seller',
                    icon: Icon(Icons.store_rounded),
                    label: Text('Seller'),
                  ),
                ],
                selected: {_role},
                onSelectionChanged: (values) => setState(() => _role = values.first),
              ),
              const SizedBox(height: 14),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Full name',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 14),
              const TextField(
                decoration: InputDecoration(
                  labelText: 'Phone',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: 14),
            ],
            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 14),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline_rounded),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  MarketplaceHomeScreen.routeName,
                  (route) => false,
                );
              },
              icon: const Icon(Icons.arrow_forward_rounded),
              label: Text(_isLogin ? 'Login' : 'Create $_role account'),
            ),
          ],
        ),
      ),
    );
  }
}
