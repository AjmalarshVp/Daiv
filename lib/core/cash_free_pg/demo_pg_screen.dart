import 'package:daiv/common_import.dart';
import 'cash_free_pg_service.dart';

class DemoPgScreen extends StatelessWidget {
  const DemoPgScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            CashFreePaymentService().startPayment(
              orderId: 'ORDER123',
              sessionId: 'SESSION_TOKEN_HERE',
              isProduction: false,
              onSuccess: (orderId) {
                print("Payment successful: $orderId");
                // Navigate to success screen or show confirmation
              },
              onError: (error, orderId) {
                print(
                    "Payment failed for order $orderId: ${error.getMessage()}");
                // Show error message or prompt retry
              },
            );
          },
          child: Text('Pay Now'),
        ),
      ),
    );
  }
}
