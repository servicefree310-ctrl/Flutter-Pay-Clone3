import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../send_money/payment_screen.dart';
import '../transactions/all_transactions_screen.dart';
import 'generate_qr_screen.dart';

class ScanPayScreen extends StatefulWidget {
  const ScanPayScreen({super.key});

  @override
  State<ScanPayScreen> createState() => _ScanPayScreenState();
}

class _ScanPayScreenState extends State<ScanPayScreen> {
  final MobileScannerController _controller = MobileScannerController();
  bool _isProcessing = false;
  bool _torchOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Scan QR Code',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            onPressed: () {
              _controller.toggleTorch();
              setState(() => _torchOn = !_torchOn);
            },
            icon: Icon(
              _torchOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
              color: _torchOn ? const Color(0xFFFBBC04) : Colors.white,
            ),
          ),
          IconButton(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const GenerateQrScreen())),
            icon: const Icon(Icons.qr_code_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: (capture) {
              if (_isProcessing) return;
              final barcode = capture.barcodes.firstOrNull;
              if (barcode?.rawValue != null) {
                _handleQrCode(barcode!.rawValue!);
              }
            },
          ),
          _buildOverlay(),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildOverlay() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Stack(
              children: [
                Positioned(top: 0, left: 0, child: _corner(topLeft: true)),
                Positioned(top: 0, right: 0, child: _corner(topRight: true)),
                Positioned(bottom: 0, left: 0, child: _corner(bottomLeft: true)),
                Positioned(bottom: 0, right: 0, child: _corner(bottomRight: true)),
                Center(
                  child: Container(
                    width: 2,
                    height: 200,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color(0xFF1A73E8).withOpacity(0),
                          const Color(0xFF1A73E8),
                          const Color(0xFF1A73E8).withOpacity(0),
                        ],
                      ),
                    ),
                  )
                      .animate(onPlay: (c) => c.repeat())
                      .moveY(begin: -100, end: 100, duration: 1500.ms, curve: Curves.easeInOut),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Align QR code within the frame',
            style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 15),
          ),
          const SizedBox(height: 8),
          Text(
            'Works with all UPI apps',
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _corner({bool topLeft = false, bool topRight = false, bool bottomLeft = false, bool bottomRight = false}) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        border: Border(
          top: topLeft || topRight ? const BorderSide(color: Color(0xFF1A73E8), width: 3) : BorderSide.none,
          bottom: bottomLeft || bottomRight ? const BorderSide(color: Color(0xFF1A73E8), width: 3) : BorderSide.none,
          left: topLeft || bottomLeft ? const BorderSide(color: Color(0xFF1A73E8), width: 3) : BorderSide.none,
          right: topRight || bottomRight ? const BorderSide(color: Color(0xFF1A73E8), width: 3) : BorderSide.none,
        ),
        borderRadius: BorderRadius.only(
          topLeft: topLeft ? const Radius.circular(6) : Radius.zero,
          topRight: topRight ? const Radius.circular(6) : Radius.zero,
          bottomLeft: bottomLeft ? const Radius.circular(6) : Radius.zero,
          bottomRight: bottomRight ? const Radius.circular(6) : Radius.zero,
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: const EdgeInsets.fromLTRB(32, 20, 32, 40),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildBottomAction(Icons.photo_library_rounded, 'Gallery', () => _pickFromGallery()),
                _buildBottomAction(Icons.qr_code_rounded, 'My QR', () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const GenerateQrScreen()));
                }),
                _buildBottomAction(Icons.history_rounded, 'History', () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AllTransactionsScreen()));
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomAction(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  void _pickFromGallery() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Gallery QR scan — tap a QR code image to scan'),
        backgroundColor: Color(0xFF1A73E8),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _handleQrCode(String data) {
    setState(() => _isProcessing = true);
    _controller.stop();

    String upiId = data;
    String name = 'Unknown';
    double? amount;

    if (data.startsWith('upi://pay')) {
      final uri = Uri.parse(data);
      upiId = uri.queryParameters['pa'] ?? data;
      name = uri.queryParameters['pn'] ?? 'Merchant';
      final amtStr = uri.queryParameters['am'];
      if (amtStr != null) amount = double.tryParse(amtStr);
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentScreen(
          receiverUpiId: upiId,
          receiverName: name,
        ),
      ),
    ).then((_) {
      setState(() => _isProcessing = false);
      _controller.start();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
