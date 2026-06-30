import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isBiometricEnabled = false;
  UserModel? _currentUser;
  final LocalAuthentication _localAuth = LocalAuthentication();

  bool get isLoggedIn => _isLoggedIn;
  bool get isBiometricEnabled => _isBiometricEnabled;
  UserModel? get currentUser => _currentUser;

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _isBiometricEnabled = prefs.getBool('biometricEnabled') ?? false;
    if (_isLoggedIn) {
      _currentUser = UserModel(
        id: prefs.getString('userId') ?? '1',
        name: prefs.getString('userName') ?? 'Rahul Sharma',
        phone: prefs.getString('userPhone') ?? '9876543210',
        email: prefs.getString('userEmail') ?? 'rahul@example.com',
        upiId: prefs.getString('userUpiId') ?? 'rahul@okaxis',
        walletBalance: prefs.getDouble('walletBalance') ?? 12580.50,
        bankAccounts: [
          BankAccount(
            id: '1',
            bankName: 'HDFC Bank',
            accountNumber: '50100123456789',
            ifscCode: 'HDFC0001234',
            accountType: 'Savings',
            isDefault: true,
            bankLogoColor: '#004C8F',
          ),
          BankAccount(
            id: '2',
            bankName: 'SBI Bank',
            accountNumber: '31234567890',
            ifscCode: 'SBIN0001234',
            accountType: 'Savings',
            isDefault: false,
            bankLogoColor: '#22409A',
          ),
        ],
      );
    }
    notifyListeners();
  }

  Future<bool> sendOtp(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 2));
    return true;
  }

  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    await Future.delayed(const Duration(seconds: 1));
    if (otp == '123456' || otp.length == 6) {
      _isLoggedIn = true;
      _currentUser = UserModel(
        id: '1',
        name: 'Rahul Sharma',
        phone: phoneNumber,
        email: 'rahul@example.com',
        upiId: '${phoneNumber.substring(0, 5)}@okaxis',
        walletBalance: 12580.50,
        bankAccounts: [
          BankAccount(
            id: '1',
            bankName: 'HDFC Bank',
            accountNumber: '50100123456789',
            ifscCode: 'HDFC0001234',
            accountType: 'Savings',
            isDefault: true,
            bankLogoColor: '#004C8F',
          ),
        ],
      );
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userId', '1');
      await prefs.setString('userName', 'Rahul Sharma');
      await prefs.setString('userPhone', phoneNumber);
      await prefs.setString('userEmail', 'rahul@example.com');
      await prefs.setString('userUpiId', '${phoneNumber.substring(0, 5)}@okaxis');
      await prefs.setDouble('walletBalance', 12580.50);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> authenticateWithBiometric() async {
    try {
      final bool canAuthenticate = await _localAuth.canCheckBiometrics;
      if (!canAuthenticate) return false;
      return await _localAuth.authenticate(
        localizedReason: 'Authenticate to access GPay',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }

  Future<void> toggleBiometric(bool value) async {
    _isBiometricEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('biometricEnabled', value);
    notifyListeners();
  }

  Future<void> updateUser(UserModel updatedUser) async {
    _currentUser = updatedUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userName', updatedUser.name);
    await prefs.setString('userEmail', updatedUser.email);
    await prefs.setDouble('walletBalance', updatedUser.walletBalance);
    notifyListeners();
  }

  Future<void> deductBalance(double amount) async {
    if (_currentUser != null) {
      final newBalance = _currentUser!.walletBalance - amount;
      _currentUser = _currentUser!.copyWith(walletBalance: newBalance);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('walletBalance', newBalance);
      notifyListeners();
    }
  }

  Future<void> addBalance(double amount) async {
    if (_currentUser != null) {
      final newBalance = _currentUser!.walletBalance + amount;
      _currentUser = _currentUser!.copyWith(walletBalance: newBalance);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setDouble('walletBalance', newBalance);
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}
