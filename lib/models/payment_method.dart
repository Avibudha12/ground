import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentMethod {
  final String id;
  final String userId;
  final String type; // 'card', 'paypal', 'bank_transfer', 'cash'
  final String name;
  final String? cardNumber;
  final String? cardType; // 'visa', 'mastercard', 'amex'
  final String? expiryDate;
  final String? cvv;
  final bool isDefault;
  final DateTime createdAt;
  final DateTime? updatedAt;

  PaymentMethod({
    required this.id,
    required this.userId,
    required this.type,
    required this.name,
    this.cardNumber,
    this.cardType,
    this.expiryDate,
    this.cvv,
    this.isDefault = false,
    required this.createdAt,
    this.updatedAt,
  });

  factory PaymentMethod.fromMap(Map<String, dynamic> map) {
    return PaymentMethod(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      type: map['type'] ?? '',
      name: map['name'] ?? '',
      cardNumber: map['cardNumber'],
      cardType: map['cardType'],
      expiryDate: map['expiryDate'],
      cvv: map['cvv'],
      isDefault: map['isDefault'] ?? false,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt: map['updatedAt'] != null 
          ? (map['updatedAt'] as Timestamp).toDate() 
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'type': type,
      'name': name,
      'cardNumber': cardNumber,
      'cardType': cardType,
      'expiryDate': expiryDate,
      'cvv': cvv,
      'isDefault': isDefault,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  PaymentMethod copyWith({
    String? id,
    String? userId,
    String? type,
    String? name,
    String? cardNumber,
    String? cardType,
    String? expiryDate,
    String? cvv,
    bool? isDefault,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PaymentMethod(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      type: type ?? this.type,
      name: name ?? this.name,
      cardNumber: cardNumber ?? this.cardNumber,
      cardType: cardType ?? this.cardType,
      expiryDate: expiryDate ?? this.expiryDate,
      cvv: cvv ?? this.cvv,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get maskedCardNumber {
    if (cardNumber == null || cardNumber!.isEmpty) return '';
    if (cardNumber!.length < 4) return cardNumber!;
    return '**** **** **** ${cardNumber!.substring(cardNumber!.length - 4)}';
  }

  String get displayName {
    switch (type) {
      case 'card':
        return '$cardType • $maskedCardNumber';
      case 'paypal':
        return 'PayPal';
      case 'bank_transfer':
        return 'Bank Transfer';
      case 'cash':
        return 'Cash Payment';
      default:
        return name;
    }
  }

  String get icon {
    switch (type) {
      case 'card':
        switch (cardType) {
          case 'visa':
            return '💳';
          case 'mastercard':
            return '💳';
          case 'amex':
            return '💳';
          default:
            return '💳';
        }
      case 'paypal':
        return '🔵';
      case 'bank_transfer':
        return '🏦';
      case 'cash':
        return '💵';
      default:
        return '💳';
    }
  }
} 