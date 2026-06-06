import 'package:flutter/material.dart';

class MarketCategory {
  const MarketCategory({
    required this.name,
    required this.description,
    required this.icon,
    required this.accent,
  });

  final String name;
  final String description;
  final IconData icon;
  final Color accent;
}

class MarketListing {
  const MarketListing({
    required this.title,
    required this.category,
    required this.seller,
    required this.location,
    required this.price,
    required this.currency,
    required this.type,
    required this.rating,
    required this.accent,
  });

  final String title;
  final String category;
  final String seller;
  final String location;
  final String price;
  final String currency;
  final String type;
  final double rating;
  final Color accent;
}

class Seller {
  const Seller({
    required this.name,
    required this.bio,
    required this.location,
    required this.rating,
    required this.completedJobs,
    required this.responseTime,
  });

  final String name;
  final String bio;
  final String location;
  final double rating;
  final int completedJobs;
  final String responseTime;
}

class ChatMessage {
  const ChatMessage({
    required this.body,
    required this.isMe,
    required this.time,
  });

  final String body;
  final bool isMe;
  final String time;
}
