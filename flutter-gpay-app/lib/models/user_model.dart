class UserModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String upiId;
  final String avatarUrl;
  final double walletBalance;
  final List<BankAccount> bankAccounts;

  UserModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.upiId,
    this.avatarUrl = '',
    this.walletBalance = 0.0,
    this.bankAccounts = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      email: json['email'],
      upiId: json['upiId'],
      avatarUrl: json['avatarUrl'] ?? '',
      walletBalance: (json['walletBalance'] ?? 0.0).toDouble(),
      bankAccounts: (json['bankAccounts'] as List<dynamic>?)
              ?.map((e) => BankAccount.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'email': email,
        'upiId': upiId,
        'avatarUrl': avatarUrl,
        'walletBalance': walletBalance,
        'bankAccounts': bankAccounts.map((e) => e.toJson()).toList(),
      };

  UserModel copyWith({
    String? name,
    String? email,
    String? avatarUrl,
    double? walletBalance,
    List<BankAccount>? bankAccounts,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      phone: phone,
      email: email ?? this.email,
      upiId: upiId,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      walletBalance: walletBalance ?? this.walletBalance,
      bankAccounts: bankAccounts ?? this.bankAccounts,
    );
  }
}

class BankAccount {
  final String id;
  final String bankName;
  final String accountNumber;
  final String ifscCode;
  final String accountType;
  final bool isDefault;
  final String bankLogoColor;

  BankAccount({
    required this.id,
    required this.bankName,
    required this.accountNumber,
    required this.ifscCode,
    required this.accountType,
    this.isDefault = false,
    this.bankLogoColor = '#1A73E8',
  });

  factory BankAccount.fromJson(Map<String, dynamic> json) {
    return BankAccount(
      id: json['id'],
      bankName: json['bankName'],
      accountNumber: json['accountNumber'],
      ifscCode: json['ifscCode'],
      accountType: json['accountType'],
      isDefault: json['isDefault'] ?? false,
      bankLogoColor: json['bankLogoColor'] ?? '#1A73E8',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'bankName': bankName,
        'accountNumber': accountNumber,
        'ifscCode': ifscCode,
        'accountType': accountType,
        'isDefault': isDefault,
        'bankLogoColor': bankLogoColor,
      };

  String get maskedAccountNumber =>
      '****${accountNumber.substring(accountNumber.length - 4)}';
}
