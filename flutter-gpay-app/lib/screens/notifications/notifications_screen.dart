import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_Notification> _allNotifications = [
    _Notification(
      id: '1', type: NotifType.payment, title: 'Payment Successful',
      body: 'You sent ₹500 to Priya Mehta. UPI Ref: UPI123456789',
      time: DateTime.now().subtract(const Duration(minutes: 15)),
      isRead: false, icon: Icons.check_circle_rounded, color: const Color(0xFF34A853),
    ),
    _Notification(
      id: '2', type: NotifType.payment, title: 'Money Received',
      body: 'Amit Kumar sent you ₹1,200. UPI Ref: UPI987654321',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      isRead: false, icon: Icons.arrow_downward_rounded, color: const Color(0xFF1A73E8),
    ),
    _Notification(
      id: '3', type: NotifType.offer, title: 'New Offer!',
      body: 'Get ₹50 cashback on bill payments above ₹500. Valid till 31 Jul.',
      time: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: true, icon: Icons.local_offer_rounded, color: const Color(0xFFE91E63),
    ),
    _Notification(
      id: '4', type: NotifType.security, title: 'New Login Detected',
      body: 'Your account was accessed from Samsung Galaxy S24. Was this you?',
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false, icon: Icons.security_rounded, color: const Color(0xFFF57C00),
    ),
    _Notification(
      id: '5', type: NotifType.payment, title: 'Recharge Successful',
      body: 'Jio mobile recharge of ₹299 for +91 9876543210 was successful.',
      time: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      isRead: true, icon: Icons.phone_android_rounded, color: const Color(0xFF1A73E8),
    ),
    _Notification(
      id: '6', type: NotifType.reminder, title: 'Bill Due Tomorrow',
      body: 'Your HDFC Credit Card bill of ₹12,450 is due tomorrow. Pay now!',
      time: DateTime.now().subtract(const Duration(days: 2)),
      isRead: true, icon: Icons.receipt_long_rounded, color: const Color(0xFFE91E63),
    ),
    _Notification(
      id: '7', type: NotifType.offer, title: 'Scratch Card Earned!',
      body: 'You earned a scratch card from your last transaction. Scratch now!',
      time: DateTime.now().subtract(const Duration(days: 3)),
      isRead: true, icon: Icons.card_giftcard_rounded, color: const Color(0xFFFBBC04),
    ),
    _Notification(
      id: '8', type: NotifType.system, title: 'App Update Available',
      body: 'GPay v2.5.0 is available with new features and security improvements.',
      time: DateTime.now().subtract(const Duration(days: 5)),
      isRead: true, icon: Icons.system_update_rounded, color: const Color(0xFF9C27B0),
    ),
    _Notification(
      id: '9', type: NotifType.security, title: 'UPI PIN Changed',
      body: 'Your UPI PIN was successfully changed. Contact support if not done by you.',
      time: DateTime.now().subtract(const Duration(days: 7)),
      isRead: true, icon: Icons.pin_rounded, color: const Color(0xFF34A853),
    ),
    _Notification(
      id: '10', type: NotifType.payment, title: 'Electricity Bill Paid',
      body: 'MSEB electricity bill of ₹1,450 paid successfully. Consumer: 123456789',
      time: DateTime.now().subtract(const Duration(days: 8)),
      isRead: true, icon: Icons.electrical_services_rounded, color: const Color(0xFFFBBC04),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  List<_Notification> _getFiltered(NotifType? type) {
    if (type == null) return _allNotifications;
    return _allNotifications.where((n) => n.type == type).toList();
  }

  int get _unreadCount => _allNotifications.where((n) => !n.isRead).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Notifications', style: TextStyle(fontWeight: FontWeight.w700)),
            if (_unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFEA4335),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('$_unreadCount', style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (final n in _allNotifications) {
                final idx = _allNotifications.indexOf(n);
                _allNotifications[idx] = _Notification(
                  id: n.id, type: n.type, title: n.title, body: n.body,
                  time: n.time, isRead: true, icon: n.icon, color: n.color,
                );
              }
            }),
            child: const Text('Mark all read', style: TextStyle(color: Color(0xFF1A73E8), fontSize: 13)),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1A73E8),
          unselectedLabelColor: const Color(0xFF5F6368),
          indicatorColor: const Color(0xFF1A73E8),
          isScrollable: true,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Payments'),
            Tab(text: 'Offers'),
            Tab(text: 'Security'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildList(null),
          _buildList(NotifType.payment),
          _buildList(NotifType.offer),
          _buildList(NotifType.security),
        ],
      ),
    );
  }

  Widget _buildList(NotifType? type) {
    final items = _getFiltered(type);
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.notifications_off_outlined, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text('No notifications here', style: TextStyle(color: Colors.grey.shade500, fontSize: 16)),
          ],
        ),
      );
    }

    final grouped = _groupByDate(items);

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: grouped.length,
      itemBuilder: (ctx, i) {
        final entry = grouped[i];
        if (entry is String) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
            child: Text(entry,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700,
                    color: Color(0xFF9AA0A6), letterSpacing: 0.4)),
          );
        }
        final notif = entry as _Notification;
        return _buildNotifTile(notif)
            .animate()
            .slideX(begin: 0.05, duration: const Duration(milliseconds: 250));
      },
    );
  }

  List<dynamic> _groupByDate(List<_Notification> items) {
    final result = <dynamic>[];
    String? lastGroup;
    for (final n in items) {
      final group = _dateGroup(n.time);
      if (group != lastGroup) {
        result.add(group);
        lastGroup = group;
      }
      result.add(n);
    }
    return result;
  }

  String _dateGroup(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return 'This Week';
    return 'Earlier';
  }

  Widget _buildNotifTile(_Notification n) {
    return Dismissible(
      key: Key(n.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: const Color(0xFFEA4335),
        child: const Icon(Icons.delete_rounded, color: Colors.white),
      ),
      onDismissed: (_) => setState(() => _allNotifications.remove(n)),
      child: GestureDetector(
        onTap: () => setState(() {
          final idx = _allNotifications.indexOf(n);
          if (idx != -1) {
            _allNotifications[idx] = _Notification(
              id: n.id, type: n.type, title: n.title, body: n.body,
              time: n.time, isRead: true, icon: n.icon, color: n.color,
            );
          }
        }),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: n.isRead ? Colors.white : const Color(0xFFE8F0FE),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: n.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(n.icon, color: n.color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(n.title,
                              style: TextStyle(
                                fontWeight: n.isRead ? FontWeight.w600 : FontWeight.w700,
                                fontSize: 14, color: const Color(0xFF202124),
                              )),
                        ),
                        if (!n.isRead)
                          Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1A73E8),
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(n.body, style: const TextStyle(fontSize: 12, color: Color(0xFF5F6368), height: 1.4)),
                    const SizedBox(height: 6),
                    Text(_formatTime(n.time), style: const TextStyle(fontSize: 11, color: Color(0xFF9AA0A6))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    return DateFormat('dd MMM').format(dt);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

enum NotifType { payment, offer, security, reminder, system }

class _Notification {
  final String id;
  final NotifType type;
  final String title;
  final String body;
  final DateTime time;
  final bool isRead;
  final IconData icon;
  final Color color;

  _Notification({
    required this.id, required this.type, required this.title, required this.body,
    required this.time, required this.isRead, required this.icon, required this.color,
  });
}
