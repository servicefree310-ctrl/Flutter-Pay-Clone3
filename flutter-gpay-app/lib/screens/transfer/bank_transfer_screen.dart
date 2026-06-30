import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/payment_provider.dart';
import '../../providers/auth_provider.dart';

class BankTransferScreen extends StatefulWidget {
  const BankTransferScreen({super.key});

  @override
  State<BankTransferScreen> createState() => _BankTransferScreenState();
}

class _BankTransferScreenState extends State<BankTransferScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _accountController = TextEditingController();
  final _ifscController = TextEditingController();
  final _nameController = TextEditingController();
  final _amountController = TextEditingController();
  final _remarkController = TextEditingController();
  String _selectedMode = 'IMPS';
  bool _isLoading = false;
  bool _beneficiaryVerified = false;

  final _transferModes = [
    {'mode': 'IMPS', 'desc': 'Instant • 24×7 • Up to ₹5L', 'icon': Icons.flash_on_rounded, 'color': const Color(0xFF1A73E8)},
    {'mode': 'NEFT', 'desc': 'Batch settlement • Mon–Sat', 'icon': Icons.schedule_rounded, 'color': const Color(0xFF34A853)},
    {'mode': 'RTGS', 'desc': 'Real-time • Min ₹2L', 'icon': Icons.account_balance_rounded, 'color': const Color(0xFF9C27B0)},
  ];

  final _recentBeneficiaries = [
    {'name': 'Priya Mehta', 'bank': 'ICICI Bank', 'account': '****1234', 'ifsc': 'ICIC0001234', 'color': const Color(0xFF1A73E8)},
    {'name': 'Amit Kumar', 'bank': 'SBI Bank', 'account': '****5678', 'ifsc': 'SBIN0001234', 'color': const Color(0xFF34A853)},
    {'name': 'Sunita Rao', 'bank': 'Axis Bank', 'account': '****9012', 'ifsc': 'UTIB0001234', 'color': const Color(0xFFE91E63)},
  ];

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
        title: const Text('Bank Transfer', style: TextStyle(fontWeight: FontWeight.w700)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1A73E8),
          unselectedLabelColor: const Color(0xFF5F6368),
          indicatorColor: const Color(0xFF1A73E8),
          tabs: const [Tab(text: 'New Transfer'), Tab(text: 'Beneficiaries')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildNewTransferTab(), _buildBeneficiariesTab()],
      ),
    );
  }

  Widget _buildNewTransferTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTransferModeSelector().animate().slideY(begin: 0.1, duration: 400.ms).fadeIn(),
          const SizedBox(height: 16),
          _buildBeneficiaryForm().animate().slideY(begin: 0.1, duration: 400.ms, delay: 100.ms).fadeIn(),
          const SizedBox(height: 16),
          if (_beneficiaryVerified) ...[
            _buildAmountCard().animate().slideY(begin: 0.1, duration: 400.ms).fadeIn(),
            const SizedBox(height: 16),
          ],
          _buildTransferLimits().animate().slideY(begin: 0.1, duration: 400.ms, delay: 200.ms).fadeIn(),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _processTransfer,
              child: _isLoading
                  ? const SizedBox(width: 24, height: 24,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Text('Proceed to Transfer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferModeSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Transfer Mode', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 12),
          ..._transferModes.map((m) {
            final isSelected = _selectedMode == m['mode'];
            return GestureDetector(
              onTap: () => setState(() => _selectedMode = m['mode'] as String),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected ? (m['color'] as Color).withOpacity(0.08) : const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? m['color'] as Color : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: (m['color'] as Color).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(m['icon'] as IconData, color: m['color'] as Color, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m['mode'] as String,
                              style: TextStyle(fontWeight: FontWeight.w700,
                                  color: isSelected ? m['color'] as Color : const Color(0xFF202124))),
                          Text(m['desc'] as String,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
                        ],
                      ),
                    ),
                    if (isSelected) Icon(Icons.check_circle_rounded, color: m['color'] as Color),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildBeneficiaryForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Beneficiary Details', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 16),
          TextField(
            controller: _accountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelText: 'Account Number',
              prefixIcon: Icon(Icons.numbers_rounded),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _ifscController,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(
              labelText: 'IFSC Code',
              prefixIcon: Icon(Icons.account_balance_rounded),
              suffixIcon: Icon(Icons.qr_code_scanner_rounded, color: Color(0xFF1A73E8)),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Account Holder Name',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _verifyBeneficiary,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  backgroundColor: const Color(0xFF34A853),
                ),
                child: const Text('Verify', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
          if (_beneficiaryVerified) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EA),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Color(0xFF34A853), size: 18),
                  const SizedBox(width: 8),
                  Text('Account verified: ${_nameController.text.isEmpty ? 'Rahul Sharma' : _nameController.text}',
                      style: const TextStyle(color: Color(0xFF34A853), fontWeight: FontWeight.w600, fontSize: 13)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAmountCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Transfer Amount', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 16),
          Row(
            children: [
              const Text('₹', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w700)),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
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
          const SizedBox(height: 12),
          TextField(
            controller: _remarkController,
            decoration: const InputDecoration(
              hintText: 'Remarks (optional)',
              prefixIcon: Icon(Icons.note_alt_outlined),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransferLimits() {
    final limits = {
      'IMPS': 'Up to ₹5,00,000 per transaction',
      'NEFT': 'No limit • Batch processing',
      'RTGS': 'Minimum ₹2,00,000 • No upper limit',
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F0FE),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: Color(0xFF1A73E8), size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$_selectedMode: ${limits[_selectedMode]}',
              style: const TextStyle(color: Color(0xFF1A73E8), fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBeneficiariesTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TextField(
            decoration: InputDecoration(
              hintText: 'Search beneficiaries...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Recent Beneficiaries', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ..._recentBeneficiaries.asMap().entries.map((e) =>
              _buildBeneficiaryCard(e.value, e.key)),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _tabController.animateTo(0),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add New Beneficiary'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Color(0xFF1A73E8)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBeneficiaryCard(Map<String, dynamic> b, int index) {
    final color = b['color'] as Color;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: color.withOpacity(0.15),
            child: Text((b['name'] as String)[0],
                style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 18)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(b['name'] as String, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                Text('${b['bank']} • ${b['account']}',
                    style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 12)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              _accountController.text = b['account'] as String;
              _ifscController.text = b['ifsc'] as String;
              _nameController.text = b['name'] as String;
              _beneficiaryVerified = true;
              _tabController.animateTo(0);
              setState(() {});
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            ),
            child: const Text('Transfer', style: TextStyle(fontSize: 13, color: Colors.white)),
          ),
        ],
      ),
    ).animate().slideX(begin: 0.05, duration: Duration(milliseconds: 250 + index * 50));
  }

  void _verifyBeneficiary() async {
    if (_accountController.text.isEmpty || _ifscController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter account number and IFSC')),
      );
      return;
    }
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() { _isLoading = false; _beneficiaryVerified = true; });
    if (_nameController.text.isEmpty) _nameController.text = 'Verified Account Holder';
  }

  Future<void> _processTransfer() async {
    if (_amountController.text.isEmpty || !_beneficiaryVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please verify beneficiary and enter amount')),
      );
      return;
    }
    setState(() => _isLoading = true);
    final amount = double.tryParse(_amountController.text) ?? 0;
    await context.read<PaymentProvider>().initiatePayment(
      receiverUpiId: '${_accountController.text}@bank',
      receiverName: _nameController.text,
      amount: amount,
      note: _remarkController.text,
    );
    await context.read<AuthProvider>().deductBalance(amount);
    setState(() => _isLoading = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('₹$amount transferred via $_selectedMode successfully!'),
          backgroundColor: const Color(0xFF34A853),
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _accountController.dispose();
    _ifscController.dispose();
    _nameController.dispose();
    _amountController.dispose();
    _remarkController.dispose();
    super.dispose();
  }
}
