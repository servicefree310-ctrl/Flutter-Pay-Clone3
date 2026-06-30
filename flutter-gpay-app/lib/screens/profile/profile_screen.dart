import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../auth/login_screen.dart';
import '../notifications/notifications_screen.dart';
import '../transactions/all_transactions_screen.dart';
import '../offers/offers_screen.dart';
import '../reminders/payment_reminders_screen.dart';
import 'bank_accounts_screen.dart';
import 'personal_info_screen.dart';
import 'privacy_security_screen.dart';
import '../support/help_support_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final theme = context.watch<ThemeProvider>();
    final user = auth.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Profile', style: TextStyle(fontWeight: FontWeight.w700)),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen())),
          ),
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => _showSettings(context, theme, auth),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(context, user).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 16),
            _buildMenuSection(context, auth, theme),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context, user) {
    if (user == null) return const SizedBox.shrink();
    final colors = [const Color(0xFF1A73E8), const Color(0xFF34A853), const Color(0xFF9C27B0)];
    final color = colors[user.name.codeUnitAt(0) % colors.length];

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: Text(
                  user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                  style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PersonalInfoScreen())),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: color, width: 2),
                    ),
                    child: Icon(Icons.camera_alt_rounded, size: 16, color: color),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(user.name,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('+91 ${user.phone}', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {
              Clipboard.setData(ClipboardData(text: user.upiId));
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('UPI ID copied!'), duration: Duration(seconds: 1)),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.alternate_email_rounded, color: Colors.white, size: 16),
                  const SizedBox(width: 6),
                  Text(user.upiId,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14)),
                  const SizedBox(width: 6),
                  const Icon(Icons.copy_rounded, color: Colors.white70, size: 14),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _statPill(Icons.arrow_upward_rounded, 'Sent', '₹9,749', Colors.red.shade200),
              Container(width: 1, height: 32, color: Colors.white24),
              _statPill(Icons.arrow_downward_rounded, 'Received', '₹2,075', Colors.green.shade200),
              Container(width: 1, height: 32, color: Colors.white24),
              _statPill(Icons.receipt_long_rounded, 'Txns', '12', Colors.blue.shade200),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statPill(IconData icon, String label, String value, Color iconColor) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 14),
            const SizedBox(width: 4),
            Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
          ],
        ),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11)),
      ],
    );
  }

  Widget _buildMenuSection(BuildContext context, AuthProvider auth, ThemeProvider theme) {
    final sections = [
      _MenuSection('Account', [
        _MenuItem(Icons.account_circle_rounded, 'Personal Information', const Color(0xFF1A73E8), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PersonalInfoScreen()));
        }),
        _MenuItem(Icons.account_balance_rounded, 'Bank Accounts & UPI', const Color(0xFF34A853), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const BankAccountsScreen()));
        }),
        _MenuItem(Icons.security_rounded, 'Privacy & Security', const Color(0xFF9C27B0), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacySecurityScreen()));
        }),
        _MenuItem(Icons.fingerprint_rounded, 'Biometric Login', const Color(0xFF00ACC1),
            () => _toggleBiometric(context, auth)),
      ]),
      _MenuSection('Payments', [
        _MenuItem(Icons.history_rounded, 'Transaction History', const Color(0xFFF57C00), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AllTransactionsScreen()));
        }),
        _MenuItem(Icons.card_giftcard_rounded, 'Offers & Rewards', const Color(0xFFE91E63), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const OffersScreen()));
        }),
        _MenuItem(Icons.notifications_rounded, 'Payment Reminders', const Color(0xFFFBBC04), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentRemindersScreen()));
        }),
        _MenuItem(Icons.notifications_outlined, 'Notifications', const Color(0xFF5C6BC0), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen()));
        }),
      ]),
      _MenuSection('More', [
        _MenuItem(Icons.dark_mode_rounded, 'Dark Mode', const Color(0xFF5C6BC0), () => theme.toggleTheme()),
        _MenuItem(Icons.help_outline_rounded, 'Help & Support', const Color(0xFF00897B), () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const HelpSupportScreen()));
        }),
        _MenuItem(Icons.info_outline_rounded, 'About GPay', const Color(0xFF5F6368), () => _showAbout(context)),
        _MenuItem(Icons.logout_rounded, 'Logout', const Color(0xFFEA4335), () => _logout(context, auth)),
      ]),
    ];

    return Column(
      children: sections.map((s) => _buildMenuSectionWidget(context, s)).toList(),
    );
  }

  Widget _buildMenuSectionWidget(BuildContext context, _MenuSection section) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: Text(section.title,
              style: const TextStyle(
                  fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF9AA0A6), letterSpacing: 0.5)),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
          ),
          child: Column(
            children: section.items.asMap().entries.map((e) {
              final item = e.value;
              final isLast = e.key == section.items.length - 1;
              return Column(
                children: [
                  InkWell(
                    onTap: item.onTap,
                    borderRadius: isLast
                        ? const BorderRadius.vertical(bottom: Radius.circular(16))
                        : BorderRadius.zero,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: item.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(item.icon, color: item.color, size: 20),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(item.label,
                                style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA0A6), size: 20),
                        ],
                      ),
                    ),
                  ),
                  if (!isLast) const Divider(height: 1, indent: 70, endIndent: 16),
                ],
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  void _toggleBiometric(BuildContext context, AuthProvider auth) async {
    final newValue = !auth.isBiometricEnabled;
    if (newValue) {
      final authenticated = await auth.authenticateWithBiometric();
      if (!authenticated) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Biometric authentication failed')),
        );
        return;
      }
    }
    await auth.toggleBiometric(newValue);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Biometric login ${newValue ? 'enabled' : 'disabled'}')),
    );
  }

  void _logout(BuildContext context, AuthProvider auth) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await auth.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            child: const Text('Logout', style: TextStyle(color: Color(0xFFEA4335))),
          ),
        ],
      ),
    );
  }

  void _showSettings(BuildContext context, ThemeProvider theme, AuthProvider auth) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Settings', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.dark_mode_rounded),
              title: const Text('Theme'),
              trailing: SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode_rounded, size: 16)),
                  ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.phone_android_rounded, size: 16)),
                  ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode_rounded, size: 16)),
                ],
                selected: {theme.themeMode},
                onSelectionChanged: (modes) => theme.setTheme(modes.first),
              ),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language_rounded),
              title: const Text('Language'),
              trailing: const Text('English', style: TextStyle(color: Color(0xFF9AA0A6))),
              onTap: () {},
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.notifications_rounded),
              title: const Text('Notifications'),
              trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA0A6)),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const NotificationsScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAbout(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'GPay Clone',
      applicationVersion: '2.0.0',
      applicationIcon: Container(
        width: 60, height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFF1A73E8),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.payment_rounded, color: Colors.white, size: 32),
      ),
      children: [
        const Text('A full-featured Google Pay-like payment app built with Flutter.'),
        const SizedBox(height: 8),
        const Text('Features: UPI payments, bill pay, recharge, QR scan, analytics & more.'),
      ],
    );
  }
}

class _MenuSection {
  final String title;
  final List<_MenuItem> items;
  _MenuSection(this.title, this.items);
}

class _MenuItem {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  _MenuItem(this.icon, this.label, this.color, this.onTap);
}
