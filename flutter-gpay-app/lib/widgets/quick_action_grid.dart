import 'package:flutter/material.dart';
import '../screens/send_money/send_money_screen.dart';
import '../screens/recharge/recharge_screen.dart';
import '../screens/bills/bills_screen.dart';
import '../screens/scan_pay/scan_pay_screen.dart';
import '../screens/request_money/request_money_screen.dart';
import '../screens/offers/offers_screen.dart';
import '../screens/transfer/bank_transfer_screen.dart';
import '../screens/services/more_services_screen.dart';

class QuickActionGrid extends StatelessWidget {
  const QuickActionGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final actions = [
      _Action('Send\nMoney', Icons.send_rounded, const Color(0xFF1A73E8),
          const Color(0xFFE8F0FE), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SendMoneyScreen()))),
      _Action('Scan &\nPay', Icons.qr_code_scanner_rounded, const Color(0xFF34A853),
          const Color(0xFFE6F4EA), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScanPayScreen()))),
      _Action('Mobile\nRecharge', Icons.phone_android_rounded, const Color(0xFFE91E63),
          const Color(0xFFFCE4EC), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RechargeScreen()))),
      _Action('Pay\nBills', Icons.receipt_long_rounded, const Color(0xFFF57C00),
          const Color(0xFFFFF3E0), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BillsScreen()))),
      _Action('Request\nMoney', Icons.call_received_rounded, const Color(0xFF9C27B0),
          const Color(0xFFF3E5F5), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RequestMoneyScreen()))),
      _Action('Bank\nTransfer', Icons.account_balance_rounded, const Color(0xFF00ACC1),
          const Color(0xFFE0F7FA), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BankTransferScreen()))),
      _Action('Offers &\nRewards', Icons.card_giftcard_rounded, const Color(0xFF43A047),
          const Color(0xFFE8F5E9), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OffersScreen()))),
      _Action('More\nServices', Icons.grid_view_rounded, const Color(0xFF5F6368),
          const Color(0xFFF1F3F4), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MoreServicesScreen()))),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: GridView.count(
          crossAxisCount: 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 16,
          crossAxisSpacing: 8,
          childAspectRatio: 0.8,
          children: actions.map((a) => _buildActionItem(a)).toList(),
        ),
      ),
    );
  }

  Widget _buildActionItem(_Action action) {
    return GestureDetector(
      onTap: action.onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: action.bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(action.icon, color: action.color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            action.label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Color(0xFF202124),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _Action {
  final String label;
  final IconData icon;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;
  _Action(this.label, this.icon, this.color, this.bgColor, this.onTap);
}
