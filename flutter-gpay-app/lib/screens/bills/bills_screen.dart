import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/payment_provider.dart';
import '../../providers/auth_provider.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final billCategories = [
      _BillCategory('Electricity', Icons.electrical_services_rounded, const Color(0xFFFBBC04), const Color(0xFFFFF8E1)),
      _BillCategory('Gas', Icons.local_fire_department_rounded, const Color(0xFFE91E63), const Color(0xFFFCE4EC)),
      _BillCategory('Water', Icons.water_drop_rounded, const Color(0xFF1A73E8), const Color(0xFFE8F0FE)),
      _BillCategory('Broadband', Icons.wifi_rounded, const Color(0xFF9C27B0), const Color(0xFFF3E5F5)),
      _BillCategory('Credit Card', Icons.credit_card_rounded, const Color(0xFF00ACC1), const Color(0xFFE0F7FA)),
      _BillCategory('Insurance', Icons.health_and_safety_rounded, const Color(0xFF34A853), const Color(0xFFE6F4EA)),
      _BillCategory('Loan EMI', Icons.account_balance_rounded, const Color(0xFF795548), const Color(0xFFFBE9E7)),
      _BillCategory('Education', Icons.school_rounded, const Color(0xFFF57C00), const Color(0xFFFFF3E0)),
      _BillCategory('Housing', Icons.home_rounded, const Color(0xFF5C6BC0), const Color(0xFFE8EAF6)),
      _BillCategory('FASTag', Icons.directions_car_rounded, const Color(0xFF00897B), const Color(0xFFE0F2F1)),
      _BillCategory('Municipal Tax', Icons.location_city_rounded, const Color(0xFF6D4C41), const Color(0xFFEFEBE9)),
      _BillCategory('Other', Icons.more_horiz_rounded, const Color(0xFF5F6368), const Color(0xFFF1F3F4)),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Pay Bills', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search for a bill...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: const Text('Bill Categories',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.1,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: billCategories.length,
                itemBuilder: (ctx, i) => _buildBillCategoryCard(ctx, billCategories[i], i),
              ),
            ),
            const SizedBox(height: 24),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Text('Saved Billers',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            ),
            _buildSavedBillers(context),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildBillCategoryCard(BuildContext context, _BillCategory cat, int index) {
    return GestureDetector(
      onTap: () => _showBillPayDialog(context, cat),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: cat.bgColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(cat.icon, color: cat.color, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              cat.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF202124)),
            ),
          ],
        ),
      ).animate().scale(duration: Duration(milliseconds: 300 + index * 30), curve: Curves.easeOut),
    );
  }

  Widget _buildSavedBillers(BuildContext context) {
    final billers = [
      {'name': 'MSEB Electricity', 'consumer': 'CA No: 123456789', 'type': 'Electricity', 'amount': 1450.0, 'due': 'Due in 3 days'},
      {'name': 'Jio Broadband', 'consumer': 'Account: JIO98765', 'type': 'Broadband', 'amount': 999.0, 'due': 'Due in 10 days'},
      {'name': 'HDFC Credit Card', 'consumer': 'Card: ****4321', 'type': 'Credit Card', 'amount': 12450.0, 'due': 'Due tomorrow'},
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: billers.length,
      itemBuilder: (ctx, i) {
        final b = billers[i];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0FE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.receipt_long_rounded, color: Color(0xFF1A73E8), size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b['name'] as String,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                    Text(b['consumer'] as String,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
                    Text(b['due'] as String,
                        style: TextStyle(
                          fontSize: 11,
                          color: (b['due'] as String).contains('tomorrow')
                              ? const Color(0xFFEA4335)
                              : const Color(0xFFF57C00),
                          fontWeight: FontWeight.w600,
                        )),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () => _payBill(ctx, b),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                ),
                child: Text('₹${(b['amount'] as double).toInt()}',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showBillPayDialog(BuildContext context, _BillCategory cat) {
    final consumerController = TextEditingController();
    final amountController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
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
                Row(
                  children: [
                    Container(
                      width: 48, height: 48,
                      decoration: BoxDecoration(color: cat.bgColor, borderRadius: BorderRadius.circular(14)),
                      child: Icon(cat.icon, color: cat.color, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Text(cat.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: consumerController,
                  decoration: const InputDecoration(
                    labelText: 'Consumer Number / Account ID',
                    prefixIcon: Icon(Icons.numbers_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    prefixIcon: Icon(Icons.currency_rupee_rounded),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (consumerController.text.isNotEmpty && amountController.text.isNotEmpty) {
                        final amount = double.tryParse(amountController.text) ?? 0;
                        await context.read<PaymentProvider>().payBill(
                          billType: cat.name,
                          consumer: consumerController.text,
                          amount: amount,
                        );
                        await context.read<AuthProvider>().deductBalance(amount);
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${cat.name} bill paid successfully!'),
                              backgroundColor: const Color(0xFF34A853)),
                        );
                      }
                    },
                    child: const Text('Fetch & Pay'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _payBill(BuildContext context, Map<String, dynamic> biller) async {
    final result = await context.read<PaymentProvider>().payBill(
      billType: biller['type'] as String,
      consumer: biller['consumer'] as String,
      amount: biller['amount'] as double,
    );
    await context.read<AuthProvider>().deductBalance(biller['amount'] as double);
    if (result['success'] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${biller['name']} paid successfully!'),
          backgroundColor: const Color(0xFF34A853),
        ),
      );
    }
  }
}

class _BillCategory {
  final String name;
  final IconData icon;
  final Color color;
  final Color bgColor;
  _BillCategory(this.name, this.icon, this.color, this.bgColor);
}
