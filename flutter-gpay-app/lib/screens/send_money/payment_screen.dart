import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/transaction_model.dart';
import '../../providers/payment_provider.dart';
import '../../providers/auth_provider.dart';
import '../transactions/transaction_detail_screen.dart';

class PaymentScreen extends StatefulWidget {
  final String receiverName;
  final String receiverUpiId;
  final ContactModel? contact;

  const PaymentScreen({
    super.key,
    required this.receiverName,
    required this.receiverUpiId,
    this.contact,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  bool _isProcessing = false;
  final List<double> _quickAmounts = [100, 200, 500, 1000, 2000, 5000];

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Send Money', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildReceiverCard(),
            const SizedBox(height: 20),
            _buildAmountCard(),
            const SizedBox(height: 16),
            _buildNoteField(),
            const SizedBox(height: 16),
            _buildQuickAmounts(),
            const SizedBox(height: 24),
            if (user != null)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0FE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.account_balance_rounded, color: Color(0xFF1A73E8), size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Paying from', style: TextStyle(fontSize: 11, color: Color(0xFF5F6368))),
                          Text(
                            user.bankAccounts.isNotEmpty
                                ? '${user.bankAccounts.first.bankName} • ${user.bankAccounts.first.maskedAccountNumber}'
                                : 'Default Bank',
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, color: Color(0xFF1A73E8)),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isProcessing ? null : _processPayment,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: const Color(0xFF34A853),
                ),
                child: _isProcessing
                    ? const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          ),
                          SizedBox(width: 12),
                          Text('Processing...', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                        ],
                      )
                    : const Text('Pay Now', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceiverCard() {
    final colors = [
      const Color(0xFF1A73E8), const Color(0xFF34A853),
      const Color(0xFFE91E63), const Color(0xFFF57C00),
    ];
    final color = colors[widget.receiverName.codeUnitAt(0) % colors.length];
    final initials = widget.receiverName.length >= 2
        ? widget.receiverName.substring(0, 2).toUpperCase()
        : widget.receiverName.toUpperCase();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: color.withOpacity(0.15),
            child: Text(initials,
                style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 12),
          Text(widget.receiverName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(widget.receiverUpiId,
              style: const TextStyle(fontSize: 13, color: Color(0xFF9AA0A6))),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFE6F4EA),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.verified_rounded, color: Color(0xFF34A853), size: 14),
                const SizedBox(width: 4),
                Text(
                  widget.contact?.isFavorite == true ? 'Trusted Contact' : 'UPI Verified',
                  style: const TextStyle(
                      fontSize: 11, color: Color(0xFF34A853), fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildAmountCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          const Text('Enter Amount', style: TextStyle(fontSize: 13, color: Color(0xFF5F6368))),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('₹',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.w700, color: Color(0xFF202124))),
              const SizedBox(width: 4),
              Flexible(
                child: TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                  ],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF202124),
                  ),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    filled: false,
                    hintText: '0',
                    hintStyle: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFBDC1C6),
                    ),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoteField() {
    return TextField(
      controller: _noteController,
      decoration: const InputDecoration(
        hintText: 'Add a note (optional)',
        prefixIcon: Icon(Icons.note_alt_outlined),
        filled: true,
        fillColor: Colors.white,
      ),
      maxLength: 50,
      buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
    );
  }

  Widget _buildQuickAmounts() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _quickAmounts.map((amount) {
        return GestureDetector(
          onTap: () {
            _amountController.text = amount.toInt().toString();
            setState(() {});
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFDADCE0)),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4)],
            ),
            child: Text(
              '₹${amount.toInt()}',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: Color(0xFF1A73E8),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Future<void> _processPayment() async {
    final amountText = _amountController.text;
    if (amountText.isEmpty || double.tryParse(amountText) == null || double.parse(amountText) <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount'), backgroundColor: Color(0xFFEA4335)),
      );
      return;
    }

    setState(() => _isProcessing = true);
    final amount = double.parse(amountText);
    final result = await context.read<PaymentProvider>().initiatePayment(
          receiverUpiId: widget.receiverUpiId,
          receiverName: widget.receiverName,
          amount: amount,
          note: _noteController.text.isEmpty ? null : _noteController.text,
        );
    await context.read<AuthProvider>().deductBalance(amount);
    setState(() => _isProcessing = false);

    if (result['success'] && mounted) {
      _showSuccessSheet(result['transaction'] as TransactionModel);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['error'] ?? 'Payment failed'),
          backgroundColor: const Color(0xFFEA4335),
        ),
      );
    }
  }

  void _showSuccessSheet(TransactionModel transaction) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(32),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFE6F4EA),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_rounded, color: Color(0xFF34A853), size: 44),
            ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
            const SizedBox(height: 16),
            const Text('Payment Successful!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(
              '₹${transaction.amount.toStringAsFixed(2)} sent to ${transaction.title}',
              style: const TextStyle(color: Color(0xFF5F6368), fontSize: 15),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'UPI Ref: ${transaction.upiTransactionId}',
              style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 12),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pop(context);
                    },
                    child: const Text('Done'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TransactionDetailScreen(transaction: transaction),
                        ),
                      );
                    },
                    child: const Text('View Receipt'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }
}
