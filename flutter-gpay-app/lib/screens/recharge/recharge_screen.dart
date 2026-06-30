import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/payment_provider.dart';
import '../../providers/auth_provider.dart';

class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key});

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _phoneController = TextEditingController();
  String _selectedOperator = 'Jio';
  String _selectedPlan = '';
  double _selectedAmount = 0;
  bool _isLoading = false;

  final List<Map<String, dynamic>> _operators = [
    {'name': 'Jio', 'color': const Color(0xFF003087), 'icon': Icons.signal_cellular_alt},
    {'name': 'Airtel', 'color': const Color(0xFFE40000), 'icon': Icons.signal_cellular_alt},
    {'name': 'Vi', 'color': const Color(0xFFEE1B24), 'icon': Icons.signal_cellular_alt},
    {'name': 'BSNL', 'color': const Color(0xFF0B6E4F), 'icon': Icons.signal_cellular_alt},
  ];

  final List<Map<String, dynamic>> _plans = [
    {'validity': '28 days', 'data': '2GB/day', 'calls': 'Unlimited', 'amount': 239, 'tag': 'Popular'},
    {'validity': '56 days', 'data': '2GB/day', 'calls': 'Unlimited', 'amount': 479, 'tag': 'Best Value'},
    {'validity': '84 days', 'data': '2GB/day', 'calls': 'Unlimited', 'amount': 719, 'tag': ''},
    {'validity': '28 days', 'data': '1.5GB/day', 'calls': 'Unlimited', 'amount': 199, 'tag': ''},
    {'validity': '1 day', 'data': '3GB', 'calls': 'Unlimited', 'amount': 19, 'tag': ''},
    {'validity': '28 days', 'data': 'Unlimited', 'calls': 'Unlimited', 'amount': 299, 'tag': ''},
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
        title: const Text('Recharge', style: TextStyle(fontWeight: FontWeight.w700)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1A73E8),
          unselectedLabelColor: const Color(0xFF5F6368),
          indicatorColor: const Color(0xFF1A73E8),
          tabs: const [Tab(text: 'Mobile'), Tab(text: 'DTH')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildMobileTab(), _buildDthTab()],
      ),
    );
  }

  Widget _buildMobileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPhoneInput(),
          const SizedBox(height: 16),
          _buildOperatorSelector(),
          const SizedBox(height: 20),
          const Text('Available Plans',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ..._plans.asMap().entries.map((e) => _buildPlanCard(e.value, e.key)).toList(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildPhoneInput() {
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
          const Text('Mobile Number',
              style: TextStyle(fontSize: 13, color: Color(0xFF5F6368), fontWeight: FontWeight.w500)),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F4),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('+91', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  decoration: const InputDecoration(
                    hintText: 'Enter mobile number',
                    border: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                  ),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.contacts_rounded, color: Color(0xFF1A73E8)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildOperatorSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Operator',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        Row(
          children: _operators.map((op) {
            final isSelected = _selectedOperator == op['name'];
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selectedOperator = op['name']),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected ? (op['color'] as Color).withOpacity(0.1) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? op['color'] as Color : Colors.grey.shade200,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(op['icon'] as IconData,
                          color: isSelected ? op['color'] as Color : Colors.grey, size: 20),
                      const SizedBox(height: 4),
                      Text(
                        op['name'] as String,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isSelected ? op['color'] as Color : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildPlanCard(Map<String, dynamic> plan, int index) {
    final isSelected = _selectedPlan == plan['amount'].toString();
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPlan = plan['amount'].toString();
          _selectedAmount = (plan['amount'] as int).toDouble();
        });
        if (_phoneController.text.length == 10) {
          _showPaymentConfirmation(plan);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please enter a valid mobile number')),
          );
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF1A73E8) : Colors.transparent,
            width: 2,
          ),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      '₹${plan['amount']}',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF1A73E8)),
                    ),
                    if (plan['tag'] != '') ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF34A853),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          plan['tag'] as String,
                          style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${plan['data']} • ${plan['calls']} Calls • ${plan['validity']}',
                  style: const TextStyle(fontSize: 13, color: Color(0xFF5F6368)),
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                if (_phoneController.text.length == 10) {
                  _showPaymentConfirmation(plan);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter mobile number first')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
              child: const Text('Recharge', style: TextStyle(fontSize: 13)),
            ),
          ],
        ),
      ).animate().slideX(begin: 0.1, duration: Duration(milliseconds: 300 + index * 50)),
    );
  }

  Widget _buildDthTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('DTH Provider', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                const SizedBox(height: 12),
                _buildDthProviderGrid(),
                const SizedBox(height: 20),
                const TextField(
                  decoration: InputDecoration(
                    labelText: 'Customer ID / Subscriber ID',
                    prefixIcon: Icon(Icons.tv_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text('Fetch Account Details'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDthProviderGrid() {
    final providers = [
      {'name': 'Tata Play', 'color': const Color(0xFF003087)},
      {'name': 'Airtel DTH', 'color': const Color(0xFFE40000)},
      {'name': 'Dish TV', 'color': const Color(0xFFFF6600)},
      {'name': 'Sun Direct', 'color': const Color(0xFF00AA44)},
    ];
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 0.85,
      children: providers.map((p) {
        return GestureDetector(
          onTap: () {},
          child: Column(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: (p['color'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.live_tv_rounded, color: p['color'] as Color, size: 24),
              ),
              const SizedBox(height: 6),
              Text(p['name'] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500)),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showPaymentConfirmation(Map<String, dynamic> plan) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: EdgeInsets.only(
          left: 24, right: 24, top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.phone_android_rounded, size: 48, color: Color(0xFF1A73E8)),
            const SizedBox(height: 12),
            Text('+91 ${_phoneController.text}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text('$_selectedOperator Recharge',
                style: const TextStyle(color: Color(0xFF5F6368))),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  _infoRow('Plan', '₹${plan['amount']}'),
                  _infoRow('Data', plan['data'] as String),
                  _infoRow('Validity', plan['validity'] as String),
                  _infoRow('Calls', plan['calls'] as String),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : () => _processRecharge(plan),
                child: _isLoading
                    ? const SizedBox(width: 24, height: 24,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : Text('Pay ₹${plan['amount']}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF5F6368))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Future<void> _processRecharge(Map<String, dynamic> plan) async {
    setState(() => _isLoading = true);
    final result = await context.read<PaymentProvider>().rechargePhone(
      operator: _selectedOperator,
      phone: _phoneController.text,
      amount: (plan['amount'] as int).toDouble(),
    );
    await context.read<AuthProvider>().deductBalance((plan['amount'] as int).toDouble());
    setState(() => _isLoading = false);
    if (mounted) {
      Navigator.pop(context);
      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Recharge of ₹${plan['amount']} successful!'),
            backgroundColor: const Color(0xFF34A853),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
