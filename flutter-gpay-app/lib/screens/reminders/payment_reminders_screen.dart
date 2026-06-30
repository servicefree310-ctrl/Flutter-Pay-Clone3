import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';

class PaymentRemindersScreen extends StatefulWidget {
  const PaymentRemindersScreen({super.key});

  @override
  State<PaymentRemindersScreen> createState() => _PaymentRemindersScreenState();
}

class _PaymentRemindersScreenState extends State<PaymentRemindersScreen> {
  final List<_Reminder> _reminders = [
    _Reminder(
      id: '1', title: 'HDFC Credit Card', category: 'Credit Card',
      amount: 12450.0, dueDate: DateTime.now().add(const Duration(days: 1)),
      frequency: 'Monthly', isActive: true, icon: Icons.credit_card_rounded,
      color: const Color(0xFF1A73E8),
    ),
    _Reminder(
      id: '2', title: 'MSEB Electricity', category: 'Electricity',
      amount: 1450.0, dueDate: DateTime.now().add(const Duration(days: 3)),
      frequency: 'Monthly', isActive: true, icon: Icons.electrical_services_rounded,
      color: const Color(0xFFFBBC04),
    ),
    _Reminder(
      id: '3', title: 'Jio Broadband', category: 'Internet',
      amount: 999.0, dueDate: DateTime.now().add(const Duration(days: 8)),
      frequency: 'Monthly', isActive: true, icon: Icons.wifi_rounded,
      color: const Color(0xFF9C27B0),
    ),
    _Reminder(
      id: '4', title: 'Home Loan EMI', category: 'Loan',
      amount: 24000.0, dueDate: DateTime.now().add(const Duration(days: 12)),
      frequency: 'Monthly', isActive: true, icon: Icons.home_rounded,
      color: const Color(0xFF34A853),
    ),
    _Reminder(
      id: '5', title: 'Gym Membership', category: 'Fitness',
      amount: 1500.0, dueDate: DateTime.now().add(const Duration(days: 20)),
      frequency: 'Monthly', isActive: false, icon: Icons.fitness_center_rounded,
      color: const Color(0xFFE91E63),
    ),
    _Reminder(
      id: '6', title: 'Car Insurance', category: 'Insurance',
      amount: 8500.0, dueDate: DateTime.now().add(const Duration(days: 45)),
      frequency: 'Yearly', isActive: true, icon: Icons.directions_car_rounded,
      color: const Color(0xFFF57C00),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final upcoming = _reminders.where((r) => r.isActive).toList()
      ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
    final inactive = _reminders.where((r) => !r.isActive).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Payment Reminders', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: _showAddReminderSheet,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryCard(upcoming).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: 20),
            if (upcoming.isNotEmpty) ...[
              const Text('Upcoming', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 10),
              ...upcoming.asMap().entries.map((e) =>
                  _buildReminderCard(e.value, e.key).animate()
                      .slideX(begin: 0.05, duration: Duration(milliseconds: 250 + e.key * 40))),
            ],
            if (inactive.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text('Inactive', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF9AA0A6))),
              const SizedBox(height: 10),
              ...inactive.map((r) => _buildReminderCard(r, 0, dimmed: true)),
            ],
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _showAddReminderSheet,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add New Reminder'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                side: const BorderSide(color: Color(0xFF1A73E8)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(List<_Reminder> upcoming) {
    final totalDue = upcoming.fold(0.0, (s, r) => s + r.amount);
    final overdue = upcoming.where((r) => r.dueDate.isBefore(DateTime.now())).length;
    final dueSoon = upcoming.where((r) {
      final diff = r.dueDate.difference(DateTime.now()).inDays;
      return diff >= 0 && diff <= 7;
    }).length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF1A73E8), Color(0xFF0D47A1)]),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Total Due This Month', style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 4),
          Text(
            '₹${totalDue.toStringAsFixed(0)}',
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _statBadge('${upcoming.length}', 'Total', Colors.white24),
              const SizedBox(width: 8),
              _statBadge('$dueSoon', 'Due soon', Colors.orange.withOpacity(0.4)),
              const SizedBox(width: 8),
              if (overdue > 0) _statBadge('$overdue', 'Overdue', Colors.red.withOpacity(0.4)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statBadge(String value, String label, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildReminderCard(_Reminder r, int index, {bool dimmed = false}) {
    final daysLeft = r.dueDate.difference(DateTime.now()).inDays;
    final isUrgent = daysLeft <= 3 && daysLeft >= 0;
    final isOverdue = daysLeft < 0;

    Color urgencyColor = const Color(0xFF34A853);
    String urgencyText = 'Due in $daysLeft days';
    if (isOverdue) { urgencyColor = const Color(0xFFEA4335); urgencyText = '${daysLeft.abs()} days overdue'; }
    if (isUrgent) { urgencyColor = const Color(0xFFF57C00); urgencyText = daysLeft == 0 ? 'Due today!' : 'Due in $daysLeft day${daysLeft == 1 ? '' : 's'}'; }

    return Opacity(
      opacity: dimmed ? 0.5 : 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: isUrgent && !dimmed ? Border.all(color: urgencyColor.withOpacity(0.4), width: 1.5) : null,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
        ),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: r.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(r.icon, color: r.color, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(r.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  Text(r.category, style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_rounded, size: 11, color: urgencyColor),
                      const SizedBox(width: 4),
                      Text(urgencyText,
                          style: TextStyle(fontSize: 11, color: urgencyColor, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('₹${r.amount.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF202124))),
                Text(r.frequency, style: const TextStyle(fontSize: 11, color: Color(0xFF9AA0A6))),
                const SizedBox(height: 4),
                Switch(
                  value: r.isActive,
                  onChanged: (v) => setState(() {
                    final idx = _reminders.indexWhere((x) => x.id == r.id);
                    if (idx != -1) {
                      _reminders[idx] = _Reminder(
                        id: r.id, title: r.title, category: r.category,
                        amount: r.amount, dueDate: r.dueDate, frequency: r.frequency,
                        isActive: v, icon: r.icon, color: r.color,
                      );
                    }
                  }),
                  activeColor: const Color(0xFF1A73E8),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showAddReminderSheet() {
    final titleCtrl = TextEditingController();
    final amountCtrl = TextEditingController();
    String frequency = 'Monthly';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: StatefulBuilder(
          builder: (ctx, setSheetState) => Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Add Reminder', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 20),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Bill / Payment name',
                    prefixIcon: Icon(Icons.receipt_long_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Amount (₹)',
                    prefixIcon: Icon(Icons.currency_rupee_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: frequency,
                  decoration: const InputDecoration(
                    labelText: 'Frequency',
                    prefixIcon: Icon(Icons.repeat_rounded),
                  ),
                  items: ['Daily', 'Weekly', 'Monthly', 'Quarterly', 'Yearly']
                      .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                      .toList(),
                  onChanged: (v) => setSheetState(() => frequency = v!),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (titleCtrl.text.isNotEmpty && amountCtrl.text.isNotEmpty) {
                        setState(() {
                          _reminders.add(_Reminder(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            title: titleCtrl.text,
                            category: 'Custom',
                            amount: double.tryParse(amountCtrl.text) ?? 0,
                            dueDate: DateTime.now().add(const Duration(days: 30)),
                            frequency: frequency,
                            isActive: true,
                            icon: Icons.notifications_rounded,
                            color: const Color(0xFF1A73E8),
                          ));
                        });
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Reminder added!'), backgroundColor: Color(0xFF34A853)),
                        );
                      }
                    },
                    child: const Text('Add Reminder'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Reminder {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime dueDate;
  final String frequency;
  final bool isActive;
  final IconData icon;
  final Color color;

  _Reminder({
    required this.id, required this.title, required this.category, required this.amount,
    required this.dueDate, required this.frequency, required this.isActive,
    required this.icon, required this.color,
  });
}
