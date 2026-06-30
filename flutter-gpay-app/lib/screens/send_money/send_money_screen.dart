import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/transaction_model.dart';
import '../../providers/payment_provider.dart';
import '../../providers/auth_provider.dart';
import 'payment_screen.dart';

class SendMoneyScreen extends StatefulWidget {
  final ContactModel? prefilledContact;
  const SendMoneyScreen({super.key, this.prefilledContact});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _upiController = TextEditingController();
  final _phoneController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    if (widget.prefilledContact != null) {
      _proceedWithContact(widget.prefilledContact!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final payments = context.watch<PaymentProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Send Money',
            style: TextStyle(fontWeight: FontWeight.w700)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1A73E8),
          unselectedLabelColor: const Color(0xFF5F6368),
          indicatorColor: const Color(0xFF1A73E8),
          tabs: const [
            Tab(text: 'Contacts'),
            Tab(text: 'UPI ID'),
            Tab(text: 'Phone'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildContactsTab(payments),
          _buildUpiIdTab(),
          _buildPhoneTab(),
        ],
      ),
    );
  }

  Widget _buildContactsTab(PaymentProvider payments) {
    final filtered = _searchQuery.isEmpty
        ? payments.contacts
        : payments.contacts
            .where((c) =>
                c.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                c.phone.contains(_searchQuery))
            .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: const InputDecoration(
              hintText: 'Search contacts...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          ),
        ),
        if (payments.recentContacts.isNotEmpty && _searchQuery.isEmpty) ...[
          _buildSectionHeader('Recent'),
          SizedBox(
            height: 88,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: payments.recentContacts.length,
              itemBuilder: (ctx, i) {
                final c = payments.recentContacts[i];
                return _buildContactChip(c);
              },
            ),
          ),
          _buildSectionHeader('All Contacts'),
        ],
        Expanded(
          child: ListView.builder(
            itemCount: filtered.length,
            itemBuilder: (ctx, i) => _buildContactListTile(filtered[i]),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF9AA0A6),
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildContactChip(ContactModel contact) {
    final colors = [
      const Color(0xFF1A73E8), const Color(0xFF34A853),
      const Color(0xFFE91E63), const Color(0xFFF57C00),
    ];
    final color = colors[contact.name.codeUnitAt(0) % colors.length];
    return GestureDetector(
      onTap: () => _proceedWithContact(contact),
      child: Container(
        width: 64,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(0.15),
              child: Text(contact.initials,
                  style: TextStyle(
                      color: color, fontWeight: FontWeight.w700, fontSize: 16)),
            ),
            const SizedBox(height: 6),
            Text(contact.name.split(' ')[0],
                style:
                    const TextStyle(fontSize: 11, color: Color(0xFF202124)),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  Widget _buildContactListTile(ContactModel contact) {
    final colors = [
      const Color(0xFF1A73E8), const Color(0xFF34A853),
      const Color(0xFFE91E63), const Color(0xFFF57C00),
    ];
    final color = colors[contact.name.codeUnitAt(0) % colors.length];
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.15),
        child: Text(contact.initials,
            style: TextStyle(
                color: color, fontWeight: FontWeight.w700, fontSize: 14)),
      ),
      title: Text(contact.name,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
      subtitle: Text(contact.upiId,
          style: const TextStyle(fontSize: 13, color: Color(0xFF9AA0A6))),
      trailing: contact.isFavorite
          ? const Icon(Icons.star_rounded, color: Color(0xFFFBBC04), size: 20)
          : null,
      onTap: () => _proceedWithContact(contact),
    );
  }

  Widget _buildUpiIdTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Enter UPI ID',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Example: name@okaxis, phone@upi',
              style: TextStyle(color: Color(0xFF5F6368))),
          const SizedBox(height: 24),
          TextField(
            controller: _upiController,
            decoration: const InputDecoration(
              hintText: 'Enter UPI ID',
              prefixIcon: Icon(Icons.account_circle_outlined),
              suffixIcon: Icon(Icons.qr_code_scanner_rounded, color: Color(0xFF1A73E8)),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_upiController.text.contains('@')) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentScreen(
                        receiverName: _upiController.text.split('@').first,
                        receiverUpiId: _upiController.text,
                      ),
                    ),
                  );
                }
              },
              child: const Text('Verify & Proceed'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Enter Phone Number',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Pay directly to any UPI registered mobile number',
              style: TextStyle(color: Color(0xFF5F6368))),
          const SizedBox(height: 24),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            decoration: const InputDecoration(
              hintText: 'Enter mobile number',
              prefixIcon: Icon(Icons.phone_rounded),
              prefixText: '+91  ',
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_phoneController.text.length == 10) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentScreen(
                        receiverName: _phoneController.text,
                        receiverUpiId: '${_phoneController.text}@upi',
                      ),
                    ),
                  );
                }
              },
              child: const Text('Proceed to Pay'),
            ),
          ),
        ],
      ),
    );
  }

  void _proceedWithContact(ContactModel contact) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentScreen(
          receiverName: contact.name,
          receiverUpiId: contact.upiId,
          contact: contact,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    _upiController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
