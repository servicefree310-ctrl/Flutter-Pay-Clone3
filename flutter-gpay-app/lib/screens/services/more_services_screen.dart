import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MoreServicesScreen extends StatefulWidget {
  const MoreServicesScreen({super.key});

  @override
  State<MoreServicesScreen> createState() => _MoreServicesScreenState();
}

class _MoreServicesScreenState extends State<MoreServicesScreen> {
  String _searchQuery = '';

  final List<_ServiceCategory> _categories = [
    _ServiceCategory('Finance & Investments', [
      _Service('Mutual Funds', Icons.trending_up_rounded, const Color(0xFF1A73E8), const Color(0xFFE8F0FE)),
      _Service('Fixed Deposit', Icons.account_balance_rounded, const Color(0xFF34A853), const Color(0xFFE6F4EA)),
      _Service('Digital Gold', Icons.monetization_on_rounded, const Color(0xFFFBBC04), const Color(0xFFFFF8E1)),
      _Service('Stocks & Shares', Icons.bar_chart_rounded, const Color(0xFFE91E63), const Color(0xFFFCE4EC)),
      _Service('Insurance', Icons.health_and_safety_rounded, const Color(0xFF9C27B0), const Color(0xFFF3E5F5)),
      _Service('Loans & EMI', Icons.credit_score_rounded, const Color(0xFF00ACC1), const Color(0xFFE0F7FA)),
    ]),
    _ServiceCategory('Travel & Transit', [
      _Service('Flight Tickets', Icons.flight_rounded, const Color(0xFF1A73E8), const Color(0xFFE8F0FE)),
      _Service('Train Tickets', Icons.train_rounded, const Color(0xFF34A853), const Color(0xFFE6F4EA)),
      _Service('Bus Tickets', Icons.directions_bus_rounded, const Color(0xFFF57C00), const Color(0xFFFFF3E0)),
      _Service('Metro Card', Icons.directions_subway_rounded, const Color(0xFF5C6BC0), const Color(0xFFE8EAF6)),
      _Service('Hotel Booking', Icons.hotel_rounded, const Color(0xFFE91E63), const Color(0xFFFCE4EC)),
      _Service('FASTag Recharge', Icons.local_shipping_rounded, const Color(0xFF00897B), const Color(0xFFE0F2F1)),
    ]),
    _ServiceCategory('Shopping & Lifestyle', [
      _Service('Online Shopping', Icons.shopping_bag_rounded, const Color(0xFFE91E63), const Color(0xFFFCE4EC)),
      _Service('Food & Dining', Icons.restaurant_rounded, const Color(0xFFF57C00), const Color(0xFFFFF3E0)),
      _Service('Movie Tickets', Icons.movie_rounded, const Color(0xFF9C27B0), const Color(0xFFF3E5F5)),
      _Service('Event Tickets', Icons.event_rounded, const Color(0xFFFBBC04), const Color(0xFFFFF8E1)),
      _Service('Groceries', Icons.local_grocery_store_rounded, const Color(0xFF34A853), const Color(0xFFE6F4EA)),
      _Service('Pharmacy', Icons.local_pharmacy_rounded, const Color(0xFFEA4335), const Color(0xFFFFEBEE)),
    ]),
    _ServiceCategory('Health & Wellness', [
      _Service('Health Insurance', Icons.favorite_rounded, const Color(0xFFEA4335), const Color(0xFFFFEBEE)),
      _Service('Lab Tests', Icons.biotech_rounded, const Color(0xFF00897B), const Color(0xFFE0F2F1)),
      _Service('Doctor Consult', Icons.medical_services_rounded, const Color(0xFF1A73E8), const Color(0xFFE8F0FE)),
      _Service('Gym & Fitness', Icons.fitness_center_rounded, const Color(0xFFE91E63), const Color(0xFFFCE4EC)),
    ]),
    _ServiceCategory('Education', [
      _Service('School Fees', Icons.school_rounded, const Color(0xFF1A73E8), const Color(0xFFE8F0FE)),
      _Service('Online Courses', Icons.laptop_rounded, const Color(0xFF9C27B0), const Color(0xFFF3E5F5)),
      _Service('Exam Fees', Icons.assignment_rounded, const Color(0xFFF57C00), const Color(0xFFFFF3E0)),
    ]),
    _ServiceCategory('Government & Utilities', [
      _Service('Aadhaar Services', Icons.badge_rounded, const Color(0xFF1A73E8), const Color(0xFFE8F0FE)),
      _Service('Income Tax', Icons.account_balance_rounded, const Color(0xFF5C6BC0), const Color(0xFFE8EAF6)),
      _Service('Vehicle Challan', Icons.directions_car_rounded, const Color(0xFFEA4335), const Color(0xFFFFEBEE)),
      _Service('Property Tax', Icons.home_work_rounded, const Color(0xFF795548), const Color(0xFFEFEBE9)),
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('More Services', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v),
              decoration: const InputDecoration(
                hintText: 'Search services...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _buildFilteredCategories(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildFilteredCategories() {
    final result = <Widget>[];
    for (final cat in _categories) {
      final filtered = _searchQuery.isEmpty
          ? cat.services
          : cat.services
              .where((s) => s.name.toLowerCase().contains(_searchQuery.toLowerCase()))
              .toList();
      if (filtered.isEmpty) continue;

      result.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(cat.title,
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF202124))),
              const SizedBox(height: 10),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 1.05,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: filtered.length,
                itemBuilder: (ctx, i) => _buildServiceCard(filtered[i], i),
              ),
            ],
          ),
        ).animate().slideY(begin: 0.05, duration: 350.ms).fadeIn(),
      );
    }
    if (result.isEmpty) {
      result.add(Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            Icon(Icons.search_off_rounded, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text('No services found for "$_searchQuery"',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 15)),
          ],
        ),
      ));
    }
    return result;
  }

  Widget _buildServiceCard(_Service service, int index) {
    return GestureDetector(
      onTap: () => _onServiceTap(service),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6)],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                color: service.bgColor,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(service.icon, color: service.color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              service.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF202124), height: 1.3),
            ),
          ],
        ),
      ).animate().scale(duration: Duration(milliseconds: 280 + index * 25), curve: Curves.easeOut),
    );
  }

  void _onServiceTap(_Service service) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${service.name} – Coming soon!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _ServiceCategory {
  final String title;
  final List<_Service> services;
  _ServiceCategory(this.title, this.services);
}

class _Service {
  final String name;
  final IconData icon;
  final Color color;
  final Color bgColor;
  _Service(this.name, this.icon, this.color, this.bgColor);
}
