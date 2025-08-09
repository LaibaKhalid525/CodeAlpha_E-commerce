import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentService {
  late Razorpay _razorpay;

  void initialize(Function onSuccess, Function onError) {
    _razorpay = Razorpay();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse response) {
      onSuccess(response);
    });

    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse response) {
      onError(response);
    });
  }

  void openCheckout({
    required String name,
    required String email,
    required double amount,
  }) {
    final options = {
      'key': 'YOUR_RAZORPAY_KEY',
      'amount': (amount * 100).toInt(), // in paise
      'name': name,
      'description': 'Order Payment',
      'prefill': {'contact': '', 'email': email},
      'currency': 'INR',
    };

    _razorpay.open(options);
  }

  void dispose() {
    _razorpay.clear();
  }
}
