import 'package:flutter/foundation.dart';
import '../models/transaction_model.dart';

class PaymentProvider extends ChangeNotifier {
  List<TransactionModel> _transactions = [];
  List<ContactModel> _contacts = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<TransactionModel> get transactions => _transactions;
  List<TransactionModel> get recentTransactions => _transactions.take(5).toList();
  List<ContactModel> get contacts => _contacts;
  List<ContactModel> get recentContacts =>
      _contacts.where((c) => c.isRecent).take(6).toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  double get totalSent => _transactions
      .where((t) => t.isDebit && t.status == TransactionStatus.success)
      .fold(0, (sum, t) => sum + t.amount);

  double get totalReceived => _transactions
      .where((t) => t.isCredit && t.status == TransactionStatus.success)
      .fold(0, (sum, t) => sum + t.amount);

  Map<String, double> get monthlySpending {
    final Map<String, double> result = {};
    final now = DateTime.now();
    for (int i = 5; i >= 0; i--) {
      final month = DateTime(now.year, now.month - i, 1);
      final monthKey = '${month.year}-${month.month.toString().padLeft(2, '0')}';
      result[monthKey] = 0;
    }
    for (final t in _transactions) {
      if (t.isDebit && t.status == TransactionStatus.success) {
        final monthKey =
            '${t.dateTime.year}-${t.dateTime.month.toString().padLeft(2, '0')}';
        if (result.containsKey(monthKey)) {
          result[monthKey] = (result[monthKey] ?? 0) + t.amount;
        }
      }
    }
    return result;
  }

  PaymentProvider() {
    _loadDemoData();
  }

  void _loadDemoData() {
    _contacts = [
      ContactModel(id: '1', name: 'Priya Mehta', phone: '9876543211', upiId: 'priya@okicici', isRecent: true, isFavorite: true),
      ContactModel(id: '2', name: 'Amit Kumar', phone: '9876543212', upiId: 'amit@oksbi', isRecent: true, isFavorite: false),
      ContactModel(id: '3', name: 'Sunita Rao', phone: '9876543213', upiId: 'sunita@okaxis', isRecent: true, isFavorite: true),
      ContactModel(id: '4', name: 'Vikram Singh', phone: '9876543214', upiId: 'vikram@ybl', isRecent: true, isFavorite: false),
      ContactModel(id: '5', name: 'Kavya Nair', phone: '9876543215', upiId: 'kavya@okhdfc', isRecent: true, isFavorite: true),
      ContactModel(id: '6', name: 'Rohan Das', phone: '9876543216', upiId: 'rohan@okaxis', isRecent: true, isFavorite: false),
      ContactModel(id: '7', name: 'Deepa Sharma', phone: '9876543217', upiId: 'deepa@ybl', isRecent: false, isFavorite: false),
      ContactModel(id: '8', name: 'Nikhil Gupta', phone: '9876543218', upiId: 'nikhil@oksbi', isRecent: false, isFavorite: false),
    ];

    _transactions = [
      TransactionModel(
        id: 't1', title: 'Priya Mehta', subtitle: 'Sent to Priya',
        amount: 500.0, type: TransactionType.sent, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(hours: 2)),
        receiverUpiId: 'priya@okicici', upiTransactionId: 'UPI123456789',
      ),
      TransactionModel(
        id: 't2', title: 'Amit Kumar', subtitle: 'Received from Amit',
        amount: 1200.0, type: TransactionType.received, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(hours: 5)),
        receiverUpiId: 'rahul@okaxis', upiTransactionId: 'UPI987654321',
      ),
      TransactionModel(
        id: 't3', title: 'Jio Mobile Recharge', subtitle: '+91 9876543210',
        amount: 299.0, type: TransactionType.recharge, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 1)),
        receiverUpiId: 'jio@icici', upiTransactionId: 'UPI456789123',
      ),
      TransactionModel(
        id: 't4', title: 'Electricity Bill', subtitle: 'MSEB - Consumer 12345',
        amount: 1450.0, type: TransactionType.bill, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 2)),
        receiverUpiId: 'mseb@icici', upiTransactionId: 'UPI789123456',
      ),
      TransactionModel(
        id: 't5', title: 'Cashback Reward', subtitle: 'Scratch card reward',
        amount: 25.0, type: TransactionType.cashback, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 3)),
        receiverUpiId: 'rahul@okaxis',
      ),
      TransactionModel(
        id: 't6', title: 'Vikram Singh', subtitle: 'Sent to Vikram',
        amount: 3000.0, type: TransactionType.sent, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 4)),
        receiverUpiId: 'vikram@ybl', upiTransactionId: 'UPI321654987',
        note: 'Rent share',
      ),
      TransactionModel(
        id: 't7', title: 'Sunita Rao', subtitle: 'Received from Sunita',
        amount: 850.0, type: TransactionType.received, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 5)),
        receiverUpiId: 'rahul@okaxis', upiTransactionId: 'UPI654321987',
      ),
      TransactionModel(
        id: 't8', title: 'DTH Recharge', subtitle: 'Tata Play - ID 456789',
        amount: 399.0, type: TransactionType.recharge, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 7)),
        receiverUpiId: 'tataplay@icici', upiTransactionId: 'UPI147258369',
      ),
      TransactionModel(
        id: 't9', title: 'Gas Bill', subtitle: 'Indane Gas - CA 789456',
        amount: 750.0, type: TransactionType.bill, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 10)),
        receiverUpiId: 'indane@axis', upiTransactionId: 'UPI963852741',
      ),
      TransactionModel(
        id: 't10', title: 'Rohan Das', subtitle: 'Payment failed',
        amount: 200.0, type: TransactionType.failed, status: TransactionStatus.failed,
        dateTime: DateTime.now().subtract(const Duration(days: 12)),
        receiverUpiId: 'rohan@okaxis',
      ),
      TransactionModel(
        id: 't11', title: 'Kavya Nair', subtitle: 'Sent to Kavya',
        amount: 600.0, type: TransactionType.sent, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 15)),
        receiverUpiId: 'kavya@okhdfc', upiTransactionId: 'UPI741852963',
        note: 'Dinner split',
      ),
      TransactionModel(
        id: 't12', title: 'Water Bill', subtitle: 'Municipal Water Board',
        amount: 320.0, type: TransactionType.bill, status: TransactionStatus.success,
        dateTime: DateTime.now().subtract(const Duration(days: 18)),
        receiverUpiId: 'water@sbi', upiTransactionId: 'UPI852963741',
      ),
    ];
    notifyListeners();
  }

  Future<Map<String, dynamic>> initiatePayment({
    required String receiverUpiId,
    required String receiverName,
    required double amount,
    String? note,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final bool success = true;
    _isLoading = false;

    if (success) {
      final newTransaction = TransactionModel(
        id: 't${_transactions.length + 1}',
        title: receiverName,
        subtitle: 'Sent to $receiverName',
        amount: amount,
        type: TransactionType.sent,
        status: TransactionStatus.success,
        dateTime: DateTime.now(),
        receiverUpiId: receiverUpiId,
        upiTransactionId: 'UPI${DateTime.now().millisecondsSinceEpoch}',
        note: note,
      );
      _transactions.insert(0, newTransaction);
      notifyListeners();
      return {'success': true, 'transaction': newTransaction};
    } else {
      _errorMessage = 'Payment failed. Please try again.';
      notifyListeners();
      return {'success': false, 'error': _errorMessage};
    }
  }

  Future<Map<String, dynamic>> rechargePhone({
    required String operator,
    required String phone,
    required double amount,
  }) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;

    final newTransaction = TransactionModel(
      id: 't${_transactions.length + 1}',
      title: '$operator Recharge',
      subtitle: '+91 $phone',
      amount: amount,
      type: TransactionType.recharge,
      status: TransactionStatus.success,
      dateTime: DateTime.now(),
      receiverUpiId: '${operator.toLowerCase()}@icici',
      upiTransactionId: 'UPI${DateTime.now().millisecondsSinceEpoch}',
    );
    _transactions.insert(0, newTransaction);
    notifyListeners();
    return {'success': true, 'transaction': newTransaction};
  }

  Future<Map<String, dynamic>> payBill({
    required String billType,
    required String consumer,
    required double amount,
  }) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
    _isLoading = false;

    final newTransaction = TransactionModel(
      id: 't${_transactions.length + 1}',
      title: billType,
      subtitle: consumer,
      amount: amount,
      type: TransactionType.bill,
      status: TransactionStatus.success,
      dateTime: DateTime.now(),
      receiverUpiId: '${billType.toLowerCase()}@axis',
      upiTransactionId: 'UPI${DateTime.now().millisecondsSinceEpoch}',
    );
    _transactions.insert(0, newTransaction);
    notifyListeners();
    return {'success': true, 'transaction': newTransaction};
  }

  List<TransactionModel> searchTransactions(String query) {
    if (query.isEmpty) return _transactions;
    return _transactions
        .where((t) =>
            t.title.toLowerCase().contains(query.toLowerCase()) ||
            t.subtitle.toLowerCase().contains(query.toLowerCase()) ||
            t.amount.toString().contains(query))
        .toList();
  }
}
