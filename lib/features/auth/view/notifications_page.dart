import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  static const List<Map<String, String>> _notifications = [
    {
      'title': 'Your order is confirmed!',
      'desc': 'Order #1234 has been confirmed and is being prepared.',
      'time': '2 min ago',
      'icon': 'check',
    },
    {
      'title': '50% Off Today Only!',
      'desc': 'Don\'t miss our exclusive deals on fresh vegetables.',
      'time': '1 hour ago',
      'icon': 'offer',
    },
    {
      'title': 'Order Delivered',
      'desc': 'Your order #1230 has been delivered successfully.',
      'time': '2 hours ago',
      'icon': 'delivery',
    },
    {
      'title': 'New items available',
      'desc': 'Fresh organic products just arrived in our store.',
      'time': 'Yesterday',
      'icon': 'new',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Notifications",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: _notifications.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final n = _notifications[i];
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      leading: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF2D2D3A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          n['icon'] == 'check'
                              ? Icons.check_circle_outline
                              : n['icon'] == 'offer'
                                  ? Icons.local_offer_outlined
                                  : n['icon'] == 'delivery'
                                      ? Icons.delivery_dining
                                      : Icons.new_releases_outlined,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      title: Text(n['title']!,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(n['desc']!,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(n['time']!,
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 11)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}