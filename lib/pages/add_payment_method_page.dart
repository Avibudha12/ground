import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/payment_method.dart';
import '../services/payment_service.dart';

class AddPaymentMethodPage extends StatefulWidget {
  const AddPaymentMethodPage({super.key});

  @override
  State<AddPaymentMethodPage> createState() => _AddPaymentMethodPageState();
}

class _AddPaymentMethodPageState extends State<AddPaymentMethodPage> {
  final PaymentService _paymentService = PaymentService();
  final _formKey = GlobalKey<FormState>();

  String _selectedType = 'card';
  String _name = '';
  String _cardNumber = '';
  String _cardType = 'visa';
  String _expiryDate = '';
  String _cvv = '';
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Payment Method'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Payment Type Selection
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Payment Method Type',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      _buildPaymentTypeSelector(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Payment Method Details
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Payment Method Details',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      _buildPaymentDetailsForm(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitForm,
                  child: _isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Add Payment Method'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentTypeSelector() {
    return Column(
      children: [
        _buildPaymentTypeOption(
            'card', '💳 Credit/Debit Card', 'Add a credit or debit card'),
        const SizedBox(height: 8),
        _buildPaymentTypeOption(
            'paypal', '🔵 PayPal', 'Connect your PayPal account'),
        const SizedBox(height: 8),
        _buildPaymentTypeOption(
            'bank_transfer', '🏦 Bank Transfer', 'Pay via bank transfer'),
        const SizedBox(height: 8),
        _buildPaymentTypeOption(
            'cash', '💵 Cash Payment', 'Pay in cash at the venue'),
      ],
    );
  }

  Widget _buildPaymentTypeOption(String type, String title, String subtitle) {
    final isSelected = _selectedType == type;
    return InkWell(
      onTap: () => setState(() => _selectedType = type),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primaryContainer
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.grey[300]!,
          ),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: type,
              groupValue: _selectedType,
              onChanged: (value) => setState(() => _selectedType = value!),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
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

  Widget _buildPaymentDetailsForm() {
    switch (_selectedType) {
      case 'card':
        return Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Cardholder Name',
                hintText: 'Enter cardholder name',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter cardholder name';
                }
                return null;
              },
              onChanged: (value) => _name = value,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Card Number',
                hintText: '1234 5678 9012 3456',
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter card number';
                }
                if (value.replaceAll(' ', '').length < 13) {
                  return 'Please enter a valid card number';
                }
                return null;
              },
              onChanged: (value) => _cardNumber = value.replaceAll(' ', ''),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Card Type',
                    ),
                    value: _cardType,
                    items: const [
                      DropdownMenuItem(value: 'visa', child: Text('Visa')),
                      DropdownMenuItem(
                          value: 'mastercard', child: Text('Mastercard')),
                      DropdownMenuItem(
                          value: 'amex', child: Text('American Express')),
                    ],
                    onChanged: (value) => setState(() => _cardType = value!),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Expiry Date',
                      hintText: 'MM/YY',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                    onChanged: (value) => _expiryDate = value,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'CVV',
                      hintText: '123',
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Required';
                      }
                      return null;
                    },
                    onChanged: (value) => _cvv = value,
                  ),
                ),
              ],
            ),
          ],
        );
      case 'paypal':
        return Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'PayPal Email',
                hintText: 'Enter your PayPal email',
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter PayPal email';
                }
                return null;
              },
              onChanged: (value) => _name = value,
            ),
          ],
        );
      case 'bank_transfer':
        return Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Account Holder Name',
                hintText: 'Enter account holder name',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter account holder name';
                }
                return null;
              },
              onChanged: (value) => _name = value,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Bank Account Number',
                hintText: 'Enter bank account number',
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter bank account number';
                }
                return null;
              },
              onChanged: (value) => _cardNumber = value,
            ),
          ],
        );
      case 'cash':
        return Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Contact Name',
                hintText: 'Enter your full name',
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
              onChanged: (value) => _name = value,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.info, color: Colors.orange[700]),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'You will pay in cash when you arrive at the venue',
                      style: TextStyle(color: Colors.orange[700]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception('User not logged in');

      final paymentMethod = PaymentMethod(
        id: '',
        userId: user.uid,
        type: _selectedType,
        name: _name,
        cardNumber: _selectedType == 'card' ? _cardNumber : null,
        cardType: _selectedType == 'card' ? _cardType : null,
        expiryDate: _selectedType == 'card' ? _expiryDate : null,
        cvv: _selectedType == 'card' ? _cvv : null,
        createdAt: DateTime.now(),
      );

      final success = await _paymentService.addPaymentMethod(paymentMethod);

      if (!mounted) return;

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment method added successfully'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to add payment method'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
