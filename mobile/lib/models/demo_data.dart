import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'marketplace_models.dart';

const categories = [
  MarketCategory(
    name: 'Home Services',
    description: 'Cleaning, repairs, assembly, landscaping, and local help.',
    icon: Icons.home_repair_service_rounded,
    accent: AppTheme.primary,
  ),
  MarketCategory(
    name: 'Freelance',
    description: 'Design, writing, marketing, tech, admin, and consulting.',
    icon: Icons.work_rounded,
    accent: AppTheme.violet,
  ),
  MarketCategory(
    name: 'Local Products',
    description: 'Handmade goods, decor, food products, and finds.',
    icon: Icons.storefront_rounded,
    accent: AppTheme.green,
  ),
  MarketCategory(
    name: 'Events and Lessons',
    description: 'Tutoring, workshops, fitness sessions, and experiences.',
    icon: Icons.event_rounded,
    accent: AppTheme.amber,
  ),
];

const listings = [
  MarketListing(
    title: 'Weekend Home Styling Consultation',
    category: 'Home Services',
    seller: "Nora's Local Studio",
    location: 'Austin, TX',
    price: '120',
    currency: 'USD',
    type: 'Service',
    rating: 4.8,
    accent: AppTheme.primary,
  ),
  MarketListing(
    title: 'Handmade Oak Side Table',
    category: 'Local Products',
    seller: "Nora's Local Studio",
    location: 'Austin, TX',
    price: '240',
    currency: 'USD',
    type: 'Product',
    rating: 4.8,
    accent: AppTheme.green,
  ),
  MarketListing(
    title: 'Small Business Website Tune-Up',
    category: 'Freelance',
    seller: 'Reed Digital Help',
    location: 'London, UK',
    price: '180',
    currency: 'GBP',
    type: 'Service',
    rating: 4.9,
    accent: AppTheme.violet,
  ),
];

const featuredSeller = Seller(
  name: "Nora's Local Studio",
  bio: 'Custom furniture, home styling, and local creative services.',
  location: 'Austin, TX',
  rating: 4.8,
  completedJobs: 84,
  responseTime: 'Usually responds in 15 minutes',
);

const chatMessages = [
  ChatMessage(
    body: 'Hi, is the styling consultation available this Saturday?',
    isMe: true,
    time: '10:14 AM',
  ),
  ChatMessage(
    body: 'Yes, I have a 2 PM slot open. I can help with layout and decor ideas.',
    isMe: false,
    time: '10:16 AM',
  ),
  ChatMessage(
    body: 'Great. I will send a booking request now.',
    isMe: true,
    time: '10:18 AM',
  ),
];
