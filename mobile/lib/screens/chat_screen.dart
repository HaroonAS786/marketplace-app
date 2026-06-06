import 'package:flutter/material.dart';

import '../models/demo_data.dart';
import '../theme/app_theme.dart';
import '../widgets/market_scaffold.dart';
import 'booking_request_screen.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  static const routeName = '/chat';

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MarketScaffold(
      title: 'Chat',
      actions: [
        IconButton(
          tooltip: 'Send booking request',
          onPressed: () => Navigator.pushNamed(context, BookingRequestScreen.routeName),
          icon: const Icon(Icons.calendar_month_rounded),
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: MarketCard(
              child: Row(
                children: [
                  const IconTile(icon: Icons.store_rounded, color: AppTheme.primary),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(featuredSeller.name,
                            style: Theme.of(context).textTheme.titleMedium),
                        Text(
                          featuredSeller.responseTime,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              children: chatMessages
                  .map(
                    (message) => Align(
                      alignment: message.isMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.78,
                        ),
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: message.isMe ? AppTheme.primary : Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          border: message.isMe
                              ? null
                              : Border.all(color: AppTheme.line),
                        ),
                        child: Text(
                          message.body,
                          style: TextStyle(
                            color: message.isMe ? Colors.white : AppTheme.ink,
                            height: 1.42,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppTheme.line)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Message seller...',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  tooltip: 'Send message',
                  onPressed: () {},
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
