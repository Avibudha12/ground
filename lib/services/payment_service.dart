import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/payment_method.dart';

class PaymentService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get user's payment methods
  Future<List<PaymentMethod>> getUserPaymentMethods() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return [];

      final querySnapshot = await _firestore
          .collection('payment_methods')
          .where('userId', isEqualTo: user.uid)
          .orderBy('createdAt', descending: true)
          .get();

      final methods = querySnapshot.docs
          .map((doc) => PaymentMethod.fromMap({...doc.data(), 'id': doc.id}))
          .toList();

      // If no payment methods found, return demo payment method for prototype
      if (methods.isEmpty) {
        return _getDemoPaymentMethods();
      }

      return methods;
    } catch (e) {
      debugPrint('Error getting payment methods: $e');
      // Return demo payment methods if there's an error
      return _getDemoPaymentMethods();
    }
  }

  // Get demo payment methods for prototype
  List<PaymentMethod> _getDemoPaymentMethods() {
    return [
      PaymentMethod(
        id: 'demo_card_1',
        userId: 'demo_user',
        type: 'card',
        name: 'John Doe',
        cardNumber: '4111111111111111',
        cardType: 'visa',
        expiryDate: '12/25',
        cvv: '123',
        isDefault: true,
        createdAt: DateTime.now(),
      ),
      PaymentMethod(
        id: 'demo_paypal_1',
        userId: 'demo_user',
        type: 'paypal',
        name: 'john.doe@example.com',
        isDefault: false,
        createdAt: DateTime.now(),
      ),
    ];
  }

  // Add new payment method
  Future<bool> addPaymentMethod(PaymentMethod paymentMethod) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // If this is the first payment method, make it default
      final existingMethods = await getUserPaymentMethods();
      if (existingMethods.isEmpty) {
        paymentMethod = paymentMethod.copyWith(isDefault: true);
      }

      await _firestore.collection('payment_methods').add(paymentMethod.toMap());
      debugPrint('Payment method added successfully');
      return true;
    } catch (e) {
      debugPrint('Error adding payment method: $e');
      return false;
    }
  }

  // Update payment method
  Future<bool> updatePaymentMethod(PaymentMethod paymentMethod) async {
    try {
      await _firestore
          .collection('payment_methods')
          .doc(paymentMethod.id)
          .update(paymentMethod.toMap());
      debugPrint('Payment method updated successfully');
      return true;
    } catch (e) {
      debugPrint('Error updating payment method: $e');
      return false;
    }
  }

  // Delete payment method
  Future<bool> deletePaymentMethod(String paymentMethodId) async {
    try {
      await _firestore
          .collection('payment_methods')
          .doc(paymentMethodId)
          .delete();
      debugPrint('Payment method deleted successfully');
      return true;
    } catch (e) {
      debugPrint('Error deleting payment method: $e');
      return false;
    }
  }

  // Set default payment method
  Future<bool> setDefaultPaymentMethod(String paymentMethodId) async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      // Remove default from all other payment methods
      final batch = _firestore.batch();
      final querySnapshot = await _firestore
          .collection('payment_methods')
          .where('userId', isEqualTo: user.uid)
          .get();

      for (final doc in querySnapshot.docs) {
        batch.update(doc.reference, {'isDefault': false});
      }

      // Set the new default
      batch.update(
        _firestore.collection('payment_methods').doc(paymentMethodId),
        {'isDefault': true},
      );

      await batch.commit();
      debugPrint('Default payment method set successfully');
      return true;
    } catch (e) {
      debugPrint('Error setting default payment method: $e');
      return false;
    }
  }

  // Process payment
  Future<bool> processPayment({
    required String bookingId,
    required String paymentMethodId,
    required double amount,
    required String currency,
  }) async {
    try {
      // Simulate payment processing
      await Future.delayed(const Duration(seconds: 2));

      // Create payment record
      final payment = {
        'bookingId': bookingId,
        'paymentMethodId': paymentMethodId,
        'amount': amount,
        'currency': currency,
        'status': 'completed',
        'processedAt': Timestamp.fromDate(DateTime.now()),
      };

      await _firestore.collection('payments').add(payment);

      // Update booking status
      await _firestore
          .collection('bookings')
          .doc(bookingId)
          .update({'status': 'confirmed'});

      debugPrint('Payment processed successfully');
      return true;
    } catch (e) {
      debugPrint('Error processing payment: $e');
      return false;
    }
  }

  // Get payment history
  Future<List<Map<String, dynamic>>> getPaymentHistory() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return [];

      final querySnapshot = await _firestore
          .collection('payments')
          .where('userId', isEqualTo: user.uid)
          .orderBy('processedAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => {...doc.data(), 'id': doc.id})
          .toList();
    } catch (e) {
      debugPrint('Error getting payment history: $e');
      return [];
    }
  }
}
