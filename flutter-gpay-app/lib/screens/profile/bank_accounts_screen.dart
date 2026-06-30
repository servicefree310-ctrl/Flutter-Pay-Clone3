import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/auth_provider.dart';
import '../../models/user_model.dart';

class BankAccountsScreen extends StatelessWidget {
  const BankAccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;
    final accounts = user?.bankAccounts ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Bank Accounts & UPI', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0FE),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: Color(0xFF1A73E8)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Your UPI ID',
                            style: TextStyle(color: Color(0xFF1A73E8), fontWeight: FontWeight.w700)),
                        Text(user?.upiId ?? '',
                            style: const TextStyle(color: Color(0xFF1A73E8), fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Linked Bank Accounts',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ...accounts.asMap().entries.map((e) =>
                _buildAccountCard(context, e.value, e.key, auth)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _showAddAccountSheet(context),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add New Bank Account'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Color(0xFF1A73E8)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountCard(BuildContext context, BankAccount account, int index, AuthProvider auth) {
    final color = _parseColor(account.bankLogoColor);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: account.isDefault
            ? Border.all(color: const Color(0xFF1A73E8), width: 2)
            : null,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48, height: 48,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: Text(
                    account.bankName.substring(0, 1),
                    style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(account.bankName,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                    Text(account.maskedAccountNumber,
                        style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 13)),
                    Text(account.accountType,
                        style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 12)),
                  ],
                ),
              ),
              if (account.isDefault)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F0FE),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('Default',
                      style: TextStyle(color: Color(0xFF1A73E8), fontSize: 11, fontWeight: FontWeight.w700)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _accountAction(Icons.check_circle_outline_rounded, 'Set Default', const Color(0xFF1A73E8), () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${account.bankName} set as default')),
                  );
                }),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _accountAction(Icons.check_rounded, 'Check Balance', const Color(0xFF34A853), () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Balance check for ${account.bankName}')),
                  );
                }),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _accountAction(Icons.delete_outline_rounded, 'Remove', const Color(0xFFEA4335), () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${account.bankName} removed')),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    ).animate().slideX(begin: 0.1, duration: Duration(milliseconds: 300 + index * 50));
  }

  Widget _accountAction(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  void _showAddAccountSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 24, right: 24, top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add Bank Account',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Account Number', prefixIcon: Icon(Icons.numbers_rounded))),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'IFSC Code', prefixIcon: Icon(Icons.account_balance_rounded))),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Account Holder Name', prefixIcon: Icon(Icons.person_rounded))),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Bank account added successfully!')),
                  );
                },
                child: const Text('Verify & Add Account'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _parseColor(String hex) {
    try {
      return Color(int.parse(hex.replaceFirst('#', '0xFF')));
    } catch (_) {
      return const Color(0xFF1A73E8);
    }
  }
}
