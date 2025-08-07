import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/ground.dart';
import '../models/payment_method.dart';
import '../services/payment_service.dart';
import '../services/booking_service.dart';
import 'payment_methods_page.dart';

class BookingConfirmationPage extends StatefulWidget {
  final Ground ground;
  final DateTime selectedDate;
  final String startTime;
  final String endTime;
  final double totalPrice;

  const BookingConfirmationPage({
    super.key,
    required this.ground,
    required this.selectedDate,
    required this.startTime,
    required this.endTime,
    required this.totalPrice,
  });

  @override
  State<BookingConfirmationPage> createState() =>
      _BookingConfirmationPageState();
}

class _BookingConfirmationPageState extends State<BookingConfirmationPage> {
  final PaymentService _paymentService = PaymentService();
  final BookingService _bookingService = BookingService();

  List<PaymentMethod> _paymentMethods = [];
  PaymentMethod? _selectedPaymentMethod;
  bool _isLoading = true;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    _loadPaymentMethods();
  }

  Future<void> _loadPaymentMethods() async {
    setState(() => _isLoading = true);
    try {
      final methods = await _paymentService.getUserPaymentMethods();
      if (!mounted) return;
      setState(() {
        _paymentMethods = methods;
        _selectedPaymentMethod = methods.isNotEmpty ? methods.first : null;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading payment methods: $e')),
      );
    }
  }

  Future<void> _confirmBooking() async {
    if (_selectedPaymentMethod == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a payment method'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isProcessing = true);

    try {
      // Create booking
      final booking = await _bookingService.createBooking(
        groundId: widget.ground.id,
        groundName: widget.ground.name,
        date: widget.selectedDate,
        startTime: widget.startTime,
        endTime: widget.endTime,
        totalPrice: widget.totalPrice,
        notes: '',
      );

      if (booking == null) {
        throw Exception('Failed to create booking');
      }

      // Process payment
      final paymentSuccess = await _paymentService.processPayment(
        bookingId: booking.id,
        paymentMethodId: _selectedPaymentMethod!.id,
        amount: widget.totalPrice,
        currency: 'USD',
      );

      if (!mounted) return;

      if (paymentSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text('Booking confirmed and payment processed successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to booking success page or back to home
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/home',
          (route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment failed. Please try again.'),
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
        setState(() => _isProcessing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Booking'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Booking Summary
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Summary',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 16),
                          _buildSummaryRow('Ground', widget.ground.name),
                          _buildSummaryRow(
                              'Date',
                              DateFormat('MMM dd, yyyy')
                                  .format(widget.selectedDate)),
                          _buildSummaryRow('Time',
                              '${widget.startTime} - ${widget.endTime}'),
                          _buildSummaryRow(
                              'Duration', '${_calculateDuration()} hours'),
                          const Divider(),
                          _buildSummaryRow(
                            'Total Price',
                            '\$${widget.totalPrice.toStringAsFixed(2)}',
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Payment Method Selection
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Payment Method',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () async {
                                  final result = await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const PaymentMethodsPage(),
                                    ),
                                  );
                                  if (result == true) {
                                    _loadPaymentMethods();
                                  }
                                },
                                icon: const Icon(Icons.add),
                                label: const Text('Add New'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          if (_paymentMethods.isEmpty)
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.orange[50],
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.orange[200]!),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.warning,
                                      color: Colors.orange[700]),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'No payment methods found. Please add a payment method to continue.',
                                      style:
                                          TextStyle(color: Colors.orange[700]),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            ..._paymentMethods.map(
                                (method) => _buildPaymentMethodOption(method)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Terms and Conditions
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Terms & Conditions',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'By confirming this booking, you agree to our terms and conditions. '
                            'Cancellations must be made at least 24 hours before the booking time. '
                            'No refunds for late cancellations.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.grey[600],
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Confirm Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isProcessing || _selectedPaymentMethod == null
                          ? null
                          : _confirmBooking,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isProcessing
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Confirm Booking'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Theme.of(context).colorScheme.primary : null,
            ),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Theme.of(context).colorScheme.primary : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodOption(PaymentMethod method) {
    final isSelected = _selectedPaymentMethod?.id == method.id;
    return InkWell(
      onTap: () => setState(() => _selectedPaymentMethod = method),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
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
            Radio<PaymentMethod>(
              value: method,
              groupValue: _selectedPaymentMethod,
              onChanged: (value) =>
                  setState(() => _selectedPaymentMethod = value),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.displayName,
                    style: TextStyle(
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  if (method.isDefault)
                    Text(
                      'Default',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green[600],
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

  int _calculateDuration() {
    final start = int.parse(widget.startTime.split(':')[0]);
    final end = int.parse(widget.endTime.split(':')[0]);
    return end - start;
  }
}
