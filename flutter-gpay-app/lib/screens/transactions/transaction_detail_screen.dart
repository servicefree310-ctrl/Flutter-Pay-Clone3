import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../models/transaction_model.dart';

class TransactionDetailScreen extends StatelessWidget {
  final TransactionModel transaction;
  const TransactionDetailScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 2);
    final dateStr = DateFormat('dd MMMM yyyy, hh:mm a').format(transaction.dateTime);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Transaction Details', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded),
            onPressed: () => _shareReceipt(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildStatusCard(formatter).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
            const SizedBox(height: 20),
            _buildDetailsCard(dateStr).animate().slideY(begin: 0.1, duration: 400.ms, delay: 200.ms).fadeIn(),
            const SizedBox(height: 16),
            _buildActionsCard(context).animate().slideY(begin: 0.1, duration: 400.ms, delay: 300.ms).fadeIn(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(NumberFormat formatter) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: transaction.status == TransactionStatus.success
              ? [const Color(0xFF34A853), const Color(0xFF00C853)]
              : transaction.status == TransactionStatus.failed
                  ? [const Color(0xFFEA4335), const Color(0xFFD32F2F)]
                  : [const Color(0xFFFBBC04), const Color(0xFFF57F17)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              transaction.status == TransactionStatus.success
                  ? Icons.check_rounded
                  : transaction.status == TransactionStatus.failed
                      ? Icons.close_rounded
                      : Icons.schedule_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            transaction.status == TransactionStatus.success
                ? 'Payment Successful'
                : transaction.status == TransactionStatus.failed
                    ? 'Payment Failed'
                    : 'Payment Pending',
            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            '${transaction.isDebit ? '- ' : '+ '}${formatter.format(transaction.amount)}',
            style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            transaction.title,
            style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsCard(String dateStr) {
    final rows = [
      if (transaction.upiTransactionId != null)
        _DetailRow('Transaction ID', transaction.upiTransactionId!, canCopy: true),
      _DetailRow('UPI ID', transaction.receiverUpiId, canCopy: true),
      _DetailRow('Date & Time', dateStr),
      _DetailRow('Type', '${transaction.type.name[0].toUpperCase()}${transaction.type.name.substring(1)}'),
      _DetailRow('Status', '${transaction.status.name[0].toUpperCase()}${transaction.status.name.substring(1)}'),
      if (transaction.note != null && transaction.note!.isNotEmpty)
        _DetailRow('Note', transaction.note!),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: rows.asMap().entries.map((e) {
          final row = e.value;
          final isLast = e.key == rows.length - 1;
          return _buildDetailRow(row, isLast);
        }).toList(),
      ),
    );
  }

  Widget _buildDetailRow(_DetailRow row, bool isLast) {
    return Builder(
      builder: (context) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Text(row.label,
                    style: const TextStyle(color: Color(0xFF5F6368), fontSize: 13)),
                const Spacer(),
                Flexible(
                  child: Text(
                    row.value,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF202124)),
                    textAlign: TextAlign.right,
                  ),
                ),
                if (row.canCopy) ...[
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: row.value));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Copied!'), duration: Duration(seconds: 1)),
                      );
                    },
                    child: const Icon(Icons.copy_rounded, size: 16, color: Color(0xFF1A73E8)),
                  ),
                ],
              ],
            ),
          ),
          if (!isLast) const Divider(height: 1, indent: 20, endIndent: 20),
        ],
      ),
    );
  }

  Widget _buildActionsCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          _buildAction(Icons.repeat_rounded, 'Repeat Payment', const Color(0xFF1A73E8), () => Navigator.pop(context)),
          const Divider(height: 1, indent: 20, endIndent: 20),
          _buildAction(Icons.report_problem_outlined, 'Report an Issue', const Color(0xFFEA4335), () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Issue reported. We\'ll look into it.')),
            );
          }),
          const Divider(height: 1, indent: 20, endIndent: 20),
          _buildAction(Icons.download_rounded, 'Download Receipt', const Color(0xFF34A853), () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Receipt downloaded!')),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 14),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const Spacer(),
            const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA0A6)),
          ],
        ),
      ),
    );
  }

  void _shareReceipt(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Receipt shared!')),
    );
  }
}

class _DetailRow {
  final String label;
  final String value;
  final bool canCopy;
  _DetailRow(this.label, this.value, {this.canCopy = false});
}
