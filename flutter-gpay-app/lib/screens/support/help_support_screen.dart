import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  String _searchQuery = '';
  int? _expandedFaq;

  final List<_Faq> _faqs = [
    _Faq('How do I send money to someone?',
        'Tap "Send Money" on the home screen. Search for a contact or enter UPI ID/mobile number. Enter the amount and tap Pay Now. Your payment is processed instantly.'),
    _Faq('What is UPI and how does it work?',
        'UPI (Unified Payments Interface) lets you transfer money directly between bank accounts using a UPI ID or mobile number 24×7, instantly, and for free.'),
    _Faq('How do I add a bank account?',
        'Go to Profile → Bank Accounts & UPI → Add New Bank Account. Enter your account number and IFSC code. Your account will be verified and linked automatically.'),
    _Faq('My payment failed. What should I do?',
        'Wait 24–48 hours – the amount will auto-refund to your bank. If not, go to Transaction History, tap the failed transaction, and use "Report an Issue".'),
    _Faq('How do I change my UPI PIN?',
        'Go to Profile → Privacy & Security → Change UPI PIN. Enter your current PIN and set a new 4 or 6-digit PIN. Your debit card details will be required.'),
    _Faq('Is GPay safe to use?',
        'Yes. GPay uses 256-bit encryption, two-factor authentication, and is regulated by RBI and NPCI. Your card/account details are never stored on our servers.'),
    _Faq('What are the transaction limits?',
        'Standard UPI limit is ₹1 lakh per transaction / ₹10 lakh per day. For IMPS: up to ₹5 lakh. RTGS requires a minimum of ₹2 lakh.'),
    _Faq('How do I get cashback and rewards?',
        'Cashback is credited automatically for eligible transactions. Go to Offers & Rewards to see active offers. Scratch cards are earned every 3rd transaction.'),
    _Faq('Can I pay international merchants?',
        'GPay currently supports domestic payments only (India). International payments are not supported at this time.'),
    _Faq('How do I set up payment reminders?',
        'Go to Profile → Payment Reminders to add recurring bill reminders. You can set custom amounts, frequency, and notification times.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Help & Support', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSupportHeader().animate().fadeIn(duration: 400.ms),
            _buildQuickActions().animate().slideY(begin: 0.1, duration: 400.ms, delay: 100.ms).fadeIn(),
            _buildFaqSection().animate().slideY(begin: 0.1, duration: 400.ms, delay: 200.ms).fadeIn(),
            _buildContactSection().animate().slideY(begin: 0.1, duration: 400.ms, delay: 300.ms).fadeIn(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1A73E8), Color(0xFF0D47A1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('How can we help?',
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const Text('Search for answers or contact our support team',
              style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 16),
          TextField(
            onChanged: (v) => setState(() => _searchQuery = v),
            decoration: InputDecoration(
              hintText: 'Search for help...',
              prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF1A73E8)),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      _SupportAction(Icons.chat_bubble_rounded, 'Live Chat', 'Talk to an agent', const Color(0xFF1A73E8)),
      _SupportAction(Icons.phone_rounded, 'Call Support', '1800-xxx-xxxx', const Color(0xFF34A853)),
      _SupportAction(Icons.email_rounded, 'Email Us', 'support@gpay.in', const Color(0xFFE91E63)),
      _SupportAction(Icons.bug_report_rounded, 'Report Bug', 'Found an issue?', const Color(0xFFF57C00)),
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Quick Support', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.4,
            children: actions.map((a) => _buildSupportActionCard(a)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportActionCard(_SupportAction action) {
    return GestureDetector(
      onTap: () => _onSupportTap(action),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
        ),
        child: Row(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: action.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(action.icon, color: action.color, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(action.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                  Text(action.subtitle, style: const TextStyle(fontSize: 10, color: Color(0xFF9AA0A6))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqSection() {
    final filtered = _searchQuery.isEmpty
        ? _faqs
        : _faqs.where((f) =>
            f.question.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            f.answer.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Frequently Asked Questions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('No results for "$_searchQuery"',
                    style: const TextStyle(color: Color(0xFF9AA0A6))),
              ),
            )
          else
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                children: filtered.asMap().entries.map((e) {
                  final faq = e.value;
                  final idx = e.key;
                  final isExpanded = _expandedFaq == idx;
                  final isLast = idx == filtered.length - 1;
                  return Column(
                    children: [
                      InkWell(
                        onTap: () => setState(() => _expandedFaq = isExpanded ? null : idx),
                        borderRadius: BorderRadius.only(
                          topLeft: idx == 0 ? const Radius.circular(16) : Radius.zero,
                          topRight: idx == 0 ? const Radius.circular(16) : Radius.zero,
                          bottomLeft: isLast ? const Radius.circular(16) : Radius.zero,
                          bottomRight: isLast ? const Radius.circular(16) : Radius.zero,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const Icon(Icons.help_outline_rounded, color: Color(0xFF1A73E8), size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(faq.question,
                                    style: TextStyle(
                                      fontWeight: isExpanded ? FontWeight.w700 : FontWeight.w600,
                                      fontSize: 14,
                                      color: isExpanded ? const Color(0xFF1A73E8) : const Color(0xFF202124),
                                    )),
                              ),
                              Icon(
                                isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                                color: const Color(0xFF9AA0A6),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (isExpanded)
                        Container(
                          padding: const EdgeInsets.fromLTRB(48, 0, 16, 16),
                          child: Text(faq.answer,
                              style: const TextStyle(fontSize: 13, color: Color(0xFF5F6368), height: 1.6)),
                        ),
                      if (!isLast) const Divider(height: 1, indent: 48, endIndent: 16),
                    ],
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFF3E5F5), Color(0xFFE8EAF6)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    color: const Color(0xFF9C27B0).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.support_agent_rounded, color: Color(0xFF9C27B0), size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Still need help?', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                      const Text('Our team is available 24/7 to assist you.',
                          style: TextStyle(fontSize: 12, color: Color(0xFF5F6368))),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => _startLiveChat(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9C27B0),
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text('Start Live Chat', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _onSupportTap(_SupportAction action) {
    final messages = {
      'Live Chat': 'Connecting to a support agent...',
      'Call Support': 'Initiating call to 1800-xxx-xxxx',
      'Email Us': 'Opening email to support@gpay.in',
      'Report Bug': 'Opening bug report form...',
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(messages[action.title] ?? action.title)),
    );
  }

  void _startLiveChat() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Live chat – connecting to support agent...')),
    );
  }
}

class _Faq {
  final String question;
  final String answer;
  _Faq(this.question, this.answer);
}

class _SupportAction {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  _SupportAction(this.icon, this.title, this.subtitle, this.color);
}
