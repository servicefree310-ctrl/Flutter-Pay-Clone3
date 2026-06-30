import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../providers/payment_provider.dart';
import '../../models/transaction_model.dart';

class SpendingAnalyticsScreen extends StatefulWidget {
  const SpendingAnalyticsScreen({super.key});

  @override
  State<SpendingAnalyticsScreen> createState() => _SpendingAnalyticsScreenState();
}

class _SpendingAnalyticsScreenState extends State<SpendingAnalyticsScreen> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final payments = context.watch<PaymentProvider>();
    final monthlyData = payments.monthlySpending;
    final entries = monthlyData.entries.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text('Spending Analytics', style: TextStyle(fontWeight: FontWeight.w700)),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSpendingOverview(payments),
            const SizedBox(height: 20),
            _buildBarChart(entries),
            const SizedBox(height: 20),
            _buildPieChart(payments),
            const SizedBox(height: 20),
            _buildInsights(payments),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSpendingOverview(PaymentProvider payments) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A73E8), Color(0xFF0D47A1)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('This Month', style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 8),
          Text(
            '₹${payments.totalSent.toStringAsFixed(0)}',
            style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          const Text('Total Spent', style: TextStyle(color: Colors.white70, fontSize: 13)),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: _overviewStat('Received', '₹${payments.totalReceived.toStringAsFixed(0)}', Icons.arrow_downward_rounded)),
              const SizedBox(width: 12),
              Expanded(child: _overviewStat('Transactions', '${payments.transactions.length}', Icons.receipt_long_rounded)),
              const SizedBox(width: 12),
              Expanded(child: _overviewStat('Avg/Txn', '₹${payments.transactions.isEmpty ? 0 : (payments.totalSent / payments.transactions.length).toStringAsFixed(0)}', Icons.analytics_rounded)),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1);
  }

  Widget _overviewStat(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
          Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildBarChart(List<MapEntry<String, double>> entries) {
    final maxY = entries.isEmpty ? 100.0 : entries.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    final labels = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Monthly Spending', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          const Text('Last 6 months overview', style: TextStyle(fontSize: 12, color: Color(0xFF9AA0A6))),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: BarChart(
              BarChartData(
                maxY: maxY == 0 ? 100 : maxY * 1.2,
                minY: 0,
                barGroups: entries.asMap().entries.map((e) {
                  final monthKey = e.value.key;
                  final monthNum = int.tryParse(monthKey.split('-').last) ?? 1;
                  return BarChartGroupData(
                    x: e.key,
                    barRods: [
                      BarChartRodData(
                        toY: e.value.value,
                        gradient: LinearGradient(
                          colors: e.value.value > 0
                              ? [const Color(0xFF1A73E8), const Color(0xFF4285F4)]
                              : [Colors.grey.shade200, Colors.grey.shade300],
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                        ),
                        width: 28,
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                      ),
                    ],
                  );
                }).toList(),
                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() >= entries.length) return const SizedBox.shrink();
                        final monthKey = entries[value.toInt()].key;
                        final monthNum = int.tryParse(monthKey.split('-').last) ?? 1;
                        return Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(labels[monthNum - 1],
                              style: const TextStyle(fontSize: 11, color: Color(0xFF9AA0A6))),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (_) => FlLine(color: Colors.grey.shade100, strokeWidth: 1),
                ),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        '₹${rod.toY.toStringAsFixed(0)}',
                        const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1, duration: 400.ms, delay: 100.ms).fadeIn();
  }

  Widget _buildPieChart(PaymentProvider payments) {
    final categories = {
      'Sent': payments.transactions.where((t) => t.type == TransactionType.sent).fold(0.0, (s, t) => s + t.amount),
      'Recharge': payments.transactions.where((t) => t.type == TransactionType.recharge).fold(0.0, (s, t) => s + t.amount),
      'Bills': payments.transactions.where((t) => t.type == TransactionType.bill).fold(0.0, (s, t) => s + t.amount),
    };
    final total = categories.values.fold(0.0, (a, b) => a + b);
    final colors = [const Color(0xFF1A73E8), const Color(0xFFE91E63), const Color(0xFFFBBC04)];
    final catList = categories.entries.toList();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Spending Breakdown', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 24),
          Row(
            children: [
              SizedBox(
                width: 140,
                height: 140,
                child: PieChart(
                  PieChartData(
                    sections: catList.asMap().entries.map((e) {
                      final pct = total > 0 ? (e.value.value / total * 100) : 0.0;
                      final isTouched = _touchedIndex == e.key;
                      return PieChartSectionData(
                        value: e.value.value > 0 ? e.value.value : 1,
                        color: colors[e.key % colors.length],
                        radius: isTouched ? 60 : 50,
                        title: '${pct.toStringAsFixed(0)}%',
                        titleStyle: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white),
                        showTitle: e.value.value > 0,
                      );
                    }).toList(),
                    pieTouchData: PieTouchData(
                      touchCallback: (event, response) {
                        if (!event.isInterestedForInteractions || response == null || response.touchedSection == null) {
                          setState(() => _touchedIndex = -1);
                          return;
                        }
                        setState(() => _touchedIndex = response.touchedSection!.touchedSectionIndex);
                      },
                    ),
                    sectionsSpace: 2,
                    centerSpaceRadius: 30,
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: catList.asMap().entries.map((e) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Container(
                            width: 12, height: 12,
                            decoration: BoxDecoration(
                              color: colors[e.key % colors.length],
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(e.value.key,
                                style: const TextStyle(fontSize: 13, color: Color(0xFF5F6368))),
                          ),
                          Text('₹${e.value.value.toStringAsFixed(0)}',
                              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().slideY(begin: 0.1, duration: 400.ms, delay: 200.ms).fadeIn();
  }

  Widget _buildInsights(PaymentProvider payments) {
    final insights = [
      _Insight('💡', 'Highest spend', 'You spent the most on bills this month — ₹${payments.transactions.where((t) => t.type == TransactionType.bill).fold(0.0, (s, t) => s + t.amount).toStringAsFixed(0)}'),
      _Insight('📈', 'Frequent payment', 'You\'ve made ${payments.transactions.where((t) => t.type == TransactionType.sent).length} person-to-person transfers'),
      _Insight('🎉', 'Cashback earned', 'You earned ₹${payments.transactions.where((t) => t.type == TransactionType.cashback).fold(0.0, (s, t) => s + t.amount).toStringAsFixed(0)} in cashbacks this month'),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Insights', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          ...insights.map((i) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                Text(i.emoji, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(i.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF5F6368))),
                      Text(i.description, style: const TextStyle(fontSize: 13, color: Color(0xFF202124))),
                    ],
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    ).animate().slideY(begin: 0.1, duration: 400.ms, delay: 300.ms).fadeIn();
  }
}

class _Insight {
  final String emoji;
  final String title;
  final String description;
  _Insight(this.emoji, this.title, this.description);
}
