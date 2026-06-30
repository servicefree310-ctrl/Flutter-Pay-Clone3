import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';

class PrivacySecurityScreen extends StatefulWidget {
  const PrivacySecurityScreen({super.key});

  @override
  State<PrivacySecurityScreen> createState() => _PrivacySecurityScreenState();
}

class _PrivacySecurityScreenState extends State<PrivacySecurityScreen> {
  bool _appLockEnabled = true;
  bool _transactionAlerts = true;
  bool _loginAlerts = true;
  bool _dataSharing = false;
  bool _locationEnabled = false;
  bool _twoFactorAuth = true;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Privacy & Security', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSecurityScore().animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: 16),
            _buildSection('App Security', [
              _buildToggleTile(
                icon: Icons.lock_rounded,
                color: const Color(0xFF1A73E8),
                title: 'App Lock',
                subtitle: 'Require authentication to open app',
                value: _appLockEnabled,
                onChanged: (v) => setState(() => _appLockEnabled = v),
              ),
              _buildToggleTile(
                icon: Icons.fingerprint_rounded,
                color: const Color(0xFF34A853),
                title: 'Biometric Login',
                subtitle: 'Use fingerprint or face to login',
                value: auth.isBiometricEnabled,
                onChanged: (v) => _toggleBiometric(auth, v),
              ),
              _buildToggleTile(
                icon: Icons.verified_user_rounded,
                color: const Color(0xFF9C27B0),
                title: 'Two-Factor Authentication',
                subtitle: 'Extra security for transactions',
                value: _twoFactorAuth,
                onChanged: (v) => setState(() => _twoFactorAuth = v),
              ),
            ]).animate().slideY(begin: 0.1, duration: 400.ms, delay: 100.ms).fadeIn(),
            const SizedBox(height: 12),
            _buildSection('UPI & Payments', [
              _buildActionTile(
                icon: Icons.pin_rounded,
                color: const Color(0xFFF57C00),
                title: 'Change UPI PIN',
                subtitle: 'Update your 4/6 digit UPI PIN',
                onTap: () => _showChangePinSheet(),
              ),
              _buildActionTile(
                icon: Icons.devices_rounded,
                color: const Color(0xFF00ACC1),
                title: 'Authorized Devices',
                subtitle: '2 devices linked',
                onTap: () => _showDevicesSheet(),
              ),
              _buildActionTile(
                icon: Icons.block_rounded,
                color: const Color(0xFFEA4335),
                title: 'Block Transactions',
                subtitle: 'Temporarily disable payments',
                onTap: () => _showBlockSheet(),
              ),
            ]).animate().slideY(begin: 0.1, duration: 400.ms, delay: 200.ms).fadeIn(),
            const SizedBox(height: 12),
            _buildSection('Notifications & Alerts', [
              _buildToggleTile(
                icon: Icons.notifications_active_rounded,
                color: const Color(0xFFE91E63),
                title: 'Transaction Alerts',
                subtitle: 'Get notified for every payment',
                value: _transactionAlerts,
                onChanged: (v) => setState(() => _transactionAlerts = v),
              ),
              _buildToggleTile(
                icon: Icons.login_rounded,
                color: const Color(0xFF5C6BC0),
                title: 'Login Alerts',
                subtitle: 'Alert on new device login',
                value: _loginAlerts,
                onChanged: (v) => setState(() => _loginAlerts = v),
              ),
            ]).animate().slideY(begin: 0.1, duration: 400.ms, delay: 300.ms).fadeIn(),
            const SizedBox(height: 12),
            _buildSection('Privacy', [
              _buildToggleTile(
                icon: Icons.share_location_rounded,
                color: const Color(0xFF00897B),
                title: 'Location Access',
                subtitle: 'Used for nearby merchant payments',
                value: _locationEnabled,
                onChanged: (v) => setState(() => _locationEnabled = v),
              ),
              _buildToggleTile(
                icon: Icons.analytics_outlined,
                color: const Color(0xFF9AA0A6),
                title: 'Usage Data Sharing',
                subtitle: 'Help improve app experience',
                value: _dataSharing,
                onChanged: (v) => setState(() => _dataSharing = v),
              ),
              _buildActionTile(
                icon: Icons.delete_forever_rounded,
                color: const Color(0xFFEA4335),
                title: 'Delete Account',
                subtitle: 'Permanently remove your account',
                onTap: () => _showDeleteAccountDialog(),
              ),
            ]).animate().slideY(begin: 0.1, duration: 400.ms, delay: 400.ms).fadeIn(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityScore() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF34A853), Color(0xFF00C853)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Security Score', style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 4),
                const Text('High', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Your account is well protected',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 0.82,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 4),
                const Text('82/100', style: TextStyle(color: Colors.white70, fontSize: 11)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield_rounded, color: Colors.white, size: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 0, 8),
          child: Text(title,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF9AA0A6), letterSpacing: 0.4)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
          ),
          child: Column(
            children: children.asMap().entries.map((e) {
              return Column(
                children: [
                  e.value,
                  if (e.key < children.length - 1) const Divider(height: 1, indent: 60, endIndent: 16),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFF1A73E8),
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: color, size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
      trailing: const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA0A6)),
    );
  }

  void _toggleBiometric(AuthProvider auth, bool value) async {
    if (value) {
      final ok = await auth.authenticateWithBiometric();
      if (!ok) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Biometric authentication failed')),
        );
        return;
      }
    }
    await auth.toggleBiometric(value);
  }

  void _showChangePinSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Change UPI PIN', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              const SizedBox(height: 20),
              const TextField(
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: 'Current PIN',
                  prefixIcon: Icon(Icons.lock_outline_rounded),
                ),
              ),
              const SizedBox(height: 8),
              const TextField(
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: 'New PIN',
                  prefixIcon: Icon(Icons.lock_rounded),
                ),
              ),
              const SizedBox(height: 8),
              const TextField(
                obscureText: true,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: InputDecoration(
                  labelText: 'Confirm New PIN',
                  prefixIcon: Icon(Icons.lock_reset_rounded),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('UPI PIN updated successfully!'), backgroundColor: Color(0xFF34A853)),
                    );
                  },
                  child: const Text('Update PIN'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDevicesSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Authorized Devices', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            _deviceTile('Samsung Galaxy S24', 'This device • Android 14', true),
            const Divider(height: 1, indent: 60),
            _deviceTile('iPad Pro 2023', 'Last active 3 days ago • iOS 17', false),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _deviceTile(String name, String info, bool isCurrent) {
    return ListTile(
      leading: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: isCurrent ? const Color(0xFFE8F0FE) : const Color(0xFFF1F3F4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.phone_android_rounded,
            color: isCurrent ? const Color(0xFF1A73E8) : const Color(0xFF9AA0A6)),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(info, style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
      trailing: isCurrent
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('Current', style: TextStyle(color: Color(0xFF34A853), fontSize: 11, fontWeight: FontWeight.w700)),
            )
          : TextButton(
              onPressed: () {},
              child: const Text('Remove', style: TextStyle(color: Color(0xFFEA4335), fontSize: 12)),
            ),
    );
  }

  void _showBlockSheet() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Block Transactions'),
        content: const Text(
            'This will temporarily disable all payments from your account. You can re-enable anytime.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Transactions blocked. Re-enable in settings.')),
              );
            },
            child: const Text('Block', style: TextStyle(color: Color(0xFFEA4335))),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
            'This action is permanent and cannot be undone. All your data will be erased. Are you sure?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEA4335)),
            onPressed: () => Navigator.pop(context),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
