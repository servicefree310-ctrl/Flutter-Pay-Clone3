import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      icon: Icons.flash_on_rounded,
      color: const Color(0xFF1A73E8),
      gradientColors: [const Color(0xFF1A73E8), const Color(0xFF4285F4)],
      title: 'Fast & Secure\nPayments',
      description: 'Send and receive money instantly with bank-grade encryption. Your money is always safe with us.',
    ),
    OnboardingPage(
      icon: Icons.qr_code_scanner_rounded,
      color: const Color(0xFF34A853),
      gradientColors: [const Color(0xFF34A853), const Color(0xFF00C853)],
      title: 'Scan & Pay\nAnywhere',
      description: 'Pay any UPI QR code with just a scan. Works at millions of shops, restaurants and online stores.',
    ),
    OnboardingPage(
      icon: Icons.receipt_long_rounded,
      color: const Color(0xFFE91E63),
      gradientColors: [const Color(0xFFE91E63), const Color(0xFFFF4081)],
      title: 'Bills, Recharges\n& More',
      description: 'Pay all your bills, recharge mobile, DTH from one place. Never miss a due date again.',
    ),
    OnboardingPage(
      icon: Icons.card_giftcard_rounded,
      color: const Color(0xFFFBBC04),
      gradientColors: [const Color(0xFFF57C00), const Color(0xFFFBBC04)],
      title: 'Earn Rewards\n& Cashbacks',
      description: 'Get exciting cashbacks, scratch cards and rewards on every transaction you make.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => _goToLogin(),
                child: const Text('Skip', style: TextStyle(color: Color(0xFF5F6368))),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return _buildPage(page);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  SmoothPageIndicator(
                    controller: _controller,
                    count: _pages.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      activeDotColor: _pages[_currentPage].color,
                      dotColor: Colors.grey.shade200,
                      expansionFactor: 4,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage == _pages.length - 1) {
                          _goToLogin();
                        } else {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _pages[_currentPage].color,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        _currentPage == _pages.length - 1 ? 'Get Started' : 'Next',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: page.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(50),
              boxShadow: [
                BoxShadow(
                  color: page.color.withOpacity(0.3),
                  blurRadius: 40,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            child: Icon(page.icon, size: 80, color: Colors.white),
          ).animate().scale(duration: 500.ms, curve: Curves.elasticOut),
          const SizedBox(height: 48),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: Color(0xFF202124),
            ),
          ).animate().slideY(begin: 0.2, duration: 400.ms).fadeIn(),
          const SizedBox(height: 16),
          Text(
            page.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF5F6368),
              height: 1.6,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
        ],
      ),
    );
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class OnboardingPage {
  final IconData icon;
  final Color color;
  final List<Color> gradientColors;
  final String title;
  final String description;

  OnboardingPage({
    required this.icon,
    required this.color,
    required this.gradientColors,
    required this.title,
    required this.description,
  });
}
