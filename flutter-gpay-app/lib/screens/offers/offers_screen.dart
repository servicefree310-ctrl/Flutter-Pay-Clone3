import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class OffersScreen extends StatefulWidget {
  const OffersScreen({super.key});

  @override
  State<OffersScreen> createState() => _OffersScreenState();
}

class _OffersScreenState extends State<OffersScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_Offer> _offers = [
    _Offer('Flat ₹50 Cashback', 'Pay bills above ₹500 and get ₹50 cashback', '🎁', const Color(0xFF1A73E8), 'Bills', '31 Jul 2026', true),
    _Offer('5% Extra on Recharge', 'Get 5% extra data on Jio prepaid recharge', '📱', const Color(0xFFE91E63), 'Recharge', '15 Jul 2026', false),
    _Offer('₹100 on First Transfer', 'Send money to a new contact & earn ₹100', '💸', const Color(0xFF34A853), 'P2P', '30 Jun 2026', true),
    _Offer('Win up to ₹1000', 'Scratch card on every 3rd transaction', '🎰', const Color(0xFFFBBC04), 'All', '31 Jul 2026', false),
    _Offer('Free DTH Month', 'Pay 2 months DTH get 1 month free', '📺', const Color(0xFF9C27B0), 'DTH', '31 Aug 2026', true),
    _Offer('10% on Electricity', 'Flat 10% cashback on first electricity bill', '⚡', const Color(0xFFF57C00), 'Bills', '31 Jul 2026', false),
  ];

  final List<_ScratchCard> _scratchCards = [
    _ScratchCard('₹25', true, const Color(0xFF34A853)),
    _ScratchCard('Try Again', false, const Color(0xFF9AA0A6)),
    _ScratchCard('₹10', false, const Color(0xFF1A73E8)),
    _ScratchCard('₹50', false, const Color(0xFFE91E63)),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Offers & Rewards', style: TextStyle(fontWeight: FontWeight.w700)),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF1A73E8),
          unselectedLabelColor: const Color(0xFF5F6368),
          indicatorColor: const Color(0xFF1A73E8),
          tabs: const [
            Tab(text: 'Offers'),
            Tab(text: 'Scratch Cards'),
            Tab(text: 'Rewards'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildOffersTab(), _buildScratchCardsTab(), _buildRewardsTab()],
      ),
    );
  }

  Widget _buildOffersTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFeaturedOffer(),
          const SizedBox(height: 20),
          const Text('All Offers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ..._offers.asMap().entries.map((e) => _buildOfferCard(e.value, e.key)),
        ],
      ),
    );
  }

  Widget _buildFeaturedOffer() {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A73E8), Color(0xFF4285F4), Color(0xFF9C27B0)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30, top: -30,
            child: Container(
              width: 150, height: 150,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 20, bottom: -20,
            child: Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.07),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text('🔥 HOT DEAL',
                      style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: 10),
                const Text('Win up to ₹10,000!',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                const Text('Pay any bill & win big rewards',
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1A73E8),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  child: const Text('Claim Now', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().scale(duration: 400.ms, curve: Curves.easeOut);
  }

  Widget _buildOfferCard(_Offer offer, int index) {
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
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: offer.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(child: Text(offer.emoji, style: const TextStyle(fontSize: 28))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(offer.title,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    ),
                    if (offer.isNew)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF34A853),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text('NEW',
                            style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(offer.description,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF5F6368))),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: offer.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(offer.category,
                          style: TextStyle(color: offer.color, fontSize: 10, fontWeight: FontWeight.w600)),
                    ),
                    const SizedBox(width: 8),
                    Text('Valid till ${offer.validTill}',
                        style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 10)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().slideX(begin: 0.05, duration: Duration(milliseconds: 250 + index * 40));
  }

  Widget _buildScratchCardsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Your Scratch Cards',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text('Tap to reveal your reward!',
              style: TextStyle(color: Color(0xFF5F6368), fontSize: 14)),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _scratchCards.length,
            itemBuilder: (ctx, i) => _buildScratchCard(_scratchCards[i], i),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0FE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline_rounded, color: Color(0xFF1A73E8)),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'You earn 1 scratch card for every 3 transactions. Make transactions to earn more!',
                    style: TextStyle(color: Color(0xFF1A73E8), fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScratchCard(_ScratchCard card, int index) {
    return GestureDetector(
      onTap: card.isScratched
          ? null
          : () => setState(() => _scratchCards[index] = _ScratchCard(card.reward, true, card.color)),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: card.isScratched
                ? [card.color, card.color.withOpacity(0.7)]
                : [const Color(0xFFDADCE0), const Color(0xFFBDC1C6)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
        ),
        child: Center(
          child: card.isScratched
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(card.reward,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                    if (card.reward != 'Try Again')
                      const Text('Cashback!',
                          style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                )
              : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.touch_app_rounded, color: Colors.white, size: 32),
                    SizedBox(height: 8),
                    Text('Scratch Me!',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
                  ],
                ),
        ),
      ),
    ).animate().scale(duration: Duration(milliseconds: 300 + index * 50), curve: Curves.easeOut);
  }

  Widget _buildRewardsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFBBC04), Color(0xFFF57C00)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GPay Coins', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Text('1,250', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w800)),
                    Text('≈ ₹125 value', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 72, height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(child: Text('🪙', style: TextStyle(fontSize: 36))),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Reward History', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...[
            {'icon': '🎁', 'title': 'Scratch Card Reward', 'coins': '+25', 'date': 'Today'},
            {'icon': '📱', 'title': 'Mobile Recharge Bonus', 'coins': '+50', 'date': 'Yesterday'},
            {'icon': '💡', 'title': 'Bill Payment Reward', 'coins': '+100', 'date': '3 days ago'},
            {'icon': '🎉', 'title': 'Referral Bonus', 'coins': '+500', 'date': '1 week ago'},
          ].map((r) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
            ),
            child: Row(
              children: [
                Text(r['icon'] as String, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r['title'] as String,
                          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                      Text(r['date'] as String,
                          style: const TextStyle(color: Color(0xFF9AA0A6), fontSize: 12)),
                    ],
                  ),
                ),
                Text(r['coins'] as String,
                    style: const TextStyle(
                        color: Color(0xFFFBBC04), fontWeight: FontWeight.w800, fontSize: 16)),
                const Text(' 🪙', style: TextStyle(fontSize: 14)),
              ],
            ),
          )),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

class _Offer {
  final String title;
  final String description;
  final String emoji;
  final Color color;
  final String category;
  final String validTill;
  final bool isNew;
  _Offer(this.title, this.description, this.emoji, this.color, this.category, this.validTill, this.isNew);
}

class _ScratchCard {
  final String reward;
  final bool isScratched;
  final Color color;
  _ScratchCard(this.reward, this.isScratched, this.color);
}
