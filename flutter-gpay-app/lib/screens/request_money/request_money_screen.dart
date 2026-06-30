import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/auth_provider.dart';
import '../../providers/payment_provider.dart';
import '../../models/transaction_model.dart';

class RequestMoneyScreen extends StatefulWidget {
  const RequestMoneyScreen({super.key});

  @override
  State<RequestMoneyScreen> createState() => _RequestMoneyScreenState();
}

class _RequestMoneyScreenState extends State<RequestMoneyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  ContactModel? _selectedContact;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Request Money', style: TextStyle(fontWeight: FontWeight.w700)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF9C27B0),
          unselectedLabelColor: const Color(0xFF5F6368),
          indicatorColor: const Color(0xFF9C27B0),
          tabs: const [
            Tab(text: 'Request from Contact'),
            Tab(text: 'Share QR / Link'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildRequestTab(), _buildShareTab()],
      ),
    );
  }

  Widget _buildRequestTab() {
    final payments = context.watch<PaymentProvider>();
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Select Contact',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          SizedBox(
            height: 88,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: payments.recentContacts.length,
              itemBuilder: (ctx, i) {
                final c = payments.recentContacts[i];
                final isSelected = _selectedContact?.id == c.id;
                final colors = [
                  const Color(0xFF1A73E8), const Color(0xFF34A853),
                  const Color(0xFFE91E63), const Color(0xFFF57C00),
                ];
                final color = colors[c.name.codeUnitAt(0) % colors.length];
                return GestureDetector(
                  onTap: () => setState(() => _selectedContact = c),
                  child: Container(
                    width: 64,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: isSelected
                              ? color
                              : color.withOpacity(0.15),
                          child: Text(c.initials,
                              style: TextStyle(
                                  color: isSelected ? Colors.white : color,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16)),
                        ),
                        const SizedBox(height: 6),
                        Text(c.name.split(' ')[0],
                            style: TextStyle(
                                fontSize: 11,
                                color: isSelected
                                    ? const Color(0xFF1A73E8)
                                    : const Color(0xFF202124),
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w400),
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Text('Amount to Request',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
            ),
            child: Row(
              children: [
                const Text('₹',
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700)),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}'))],
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w700),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      filled: false,
                      hintText: '0',
                      hintStyle: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: Color(0xFFBDC1C6)),
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _noteController,
            decoration: const InputDecoration(
              hintText: 'What\'s it for? (optional)',
              prefixIcon: Icon(Icons.note_alt_outlined),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _selectedContact != null && _amountController.text.isNotEmpty
                  ? _sendRequest
                  : null,
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF9C27B0)),
              icon: const Icon(Icons.send_rounded, color: Colors.white),
              label: const Text('Send Request',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
            ),
          ),
          if (_selectedContact != null && _amountController.text.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF3E5F5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline_rounded, color: Color(0xFF9C27B0), size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Requesting ₹${_amountController.text} from ${_selectedContact!.name}',
                      style: const TextStyle(color: Color(0xFF9C27B0), fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildShareTab() {
    final user = context.watch<AuthProvider>().currentUser;
    final upiId = user?.upiId ?? 'user@upi';
    final amount = _amountController.text;

    String qrData = 'upi://pay?pa=$upiId&pn=${Uri.encodeComponent(user?.name ?? 'User')}&cu=INR';
    if (amount.isNotEmpty) qrData += '&am=$amount';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 15)],
            ),
            child: Column(
              children: [
                QrImageView(
                  data: qrData,
                  version: QrVersions.auto,
                  size: 180,
                  backgroundColor: Colors.white,
                ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
                const SizedBox(height: 16),
                Text(user?.name ?? 'User',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                Text(upiId, style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 13)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Add specific amount to QR',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                const SizedBox(height: 12),
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    hintText: 'Enter amount',
                    prefixText: '₹ ',
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: upiId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('UPI ID copied!')),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text('Copy UPI ID'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share link generated!')),
                    );
                  },
                  icon: const Icon(Icons.share_rounded, color: Colors.white),
                  label: const Text('Share', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _sendRequest() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Request of ₹${_amountController.text} sent to ${_selectedContact!.name}'),
        backgroundColor: const Color(0xFF9C27B0),
      ),
    );
    setState(() {
      _selectedContact = null;
      _amountController.clear();
      _noteController.clear();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }
}
