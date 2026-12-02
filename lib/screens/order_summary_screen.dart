import 'dart:async';
import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class OrderSummaryScreen extends StatefulWidget {
  const OrderSummaryScreen({super.key});

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
  final _appData = AppData();
  final _addressController =
      TextEditingController(text: 'حي الملك فهد - الشارع العام');
  final _phoneController = TextEditingController(text: '0501234567');

  String _paymentMethod = 'cash'; // 'cash' or 'card'
  bool _isOrderPlaced = false;

  // Additional Feature: Countdown Timer (مؤقت العد التنازلي)
  Timer? _countdownTimer;
  int _remainingSeconds = 1800; // 30 minutes = 1800 seconds

  void _startTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        if (mounted) {
          setState(() {
            _remainingSeconds--;
          });
        }
      } else {
        timer.cancel();
      }
    });
  }

  String _formatTimer(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    final minStr = minutes.toString().padLeft(2, '0');
    final secStr = seconds.toString().padLeft(2, '0');
    return '$minStr:$secStr';
  }

  void _placeOrder() {
    if (_addressController.text.trim().isEmpty ||
        _phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء إدخال عنوان التوصيل ورقم الجوال!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isOrderPlaced = true;
    });

    _startTimer();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cartItems = _appData.cart;

    if (_isOrderPlaced) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('حالة الطلب وميعاد التوصيل'),
          automaticallyImplyLeading: false,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // Success Animated Card
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_rounded,
                  size: 90,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'تم تأكيد طلبك بنجاح! 🎉',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'شكراً لطلبك من مطعم ندى. طلبك الآن قيد التحضير.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 28),

              // Countdown Timer Card (مؤقت للتوصيل)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Theme.of(context).primaryColor.withOpacity(0.4),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.timer_sharp,
                          color: Theme.of(context).primaryColor,
                          size: 26,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'الوقت المتبقي لوصول الطلب:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _formatTimer(_remainingSeconds),
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'دقيقة : ثانية',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Order Tracker Steps
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardTheme.color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'مراحل الطلب:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildStepRow('1', 'تم استلام الطلب', true),
                    _buildStepRow('2', 'جاري تجهيز الوجبة في المطبخ', true),
                    _buildStepRow(
                        '3', 'في الطريق إليك مع مندوب التوصيل', false),
                    _buildStepRow('4', 'تم التوصيل والاستلام', false),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Back to Home Button
              CustomButton(
                text: 'العودة للقائمة الرئيسية',
                icon: Icons.home,
                onPressed: () {
                  _appData.clearCart();
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('ملخص الطلب والدفع'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Items Summary
            const Text(
              'الأصناف المطلوبة:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    ...cartItems.map((item) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${item.quantity}x ${item.foodItem.name}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${item.totalPrice.toStringAsFixed(1)} ر.س',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        )),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'الإجمالي شامل التوصيل:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '${_appData.cartTotal.toStringAsFixed(1)} ر.س',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Delivery Info Form
            const Text(
              'معلومات التوصيل:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            CustomTextField(
              controller: _addressController,
              labelText: 'عنوان التوصيل (المدينة - الحي - الشارع)',
              hintText: 'أدخل عنوان التوصيل التفصيلي',
              prefixIcon: Icons.location_on_outlined,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _phoneController,
              labelText: 'رقم جوال التواصل',
              hintText: '05xxxxxxxx',
              prefixIcon: Icons.phone_android_outlined,
            ),
            const SizedBox(height: 24),

            // Payment Method Selection
            const Text(
              'طريقة الدفع:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            RadioListTile<String>(
              title: const Row(
                children: [
                  Icon(Icons.money, color: Colors.green),
                  SizedBox(width: 10),
                  Text('الدفع نقداً عند الاستلام (Cash)'),
                ],
              ),
              value: 'cash',
              groupValue: _paymentMethod,
              onChanged: (val) {
                setState(() {
                  _paymentMethod = val!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Row(
                children: [
                  Icon(Icons.credit_card, color: Colors.blue),
                  SizedBox(width: 10),
                  Text('بطاقة ائتمان / مدى (Mada / Visa)'),
                ],
              ),
              value: 'card',
              groupValue: _paymentMethod,
              onChanged: (val) {
                setState(() {
                  _paymentMethod = val!;
                });
              },
            ),
            const SizedBox(height: 30),

            // Place Order Button
            CustomButton(
              text: 'تأكيد ودفع الطلب الآن',
              icon: Icons.check_circle,
              onPressed: _placeOrder,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildStepRow(String stepNumber, String stepTitle, bool isDone) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: isDone
                ? Colors.green
                : Colors.grey.shade300,
            child: isDone
                ? const Icon(Icons.check, size: 16, color: Colors.white)
                : Text(
                    stepNumber,
                    style: const TextStyle(fontSize: 12, color: Colors.black87),
                  ),
          ),
          const SizedBox(width: 12),
          Text(
            stepTitle,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
              color: isDone ? Colors.black87 : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
