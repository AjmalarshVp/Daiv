import 'package:flutter_cashfree_pg_sdk/api/cferrorresponse/cferrorresponse.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfsubscriptioncheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpayment/cfwebcheckoutpayment.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfpaymentgateway/cfpaymentgatewayservice.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsession.dart';
import 'package:flutter_cashfree_pg_sdk/api/cfsession/cfsubssession.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfenums.dart';
import 'package:flutter_cashfree_pg_sdk/utils/cfexceptions.dart';

typedef PaymentSuccessCallback = void Function(String orderId);
typedef PaymentErrorCallback = void Function(
  CFErrorResponse error,
  String orderId,
);

class CashFreePaymentService {
  static final CashFreePaymentService _instance =
      CashFreePaymentService._internal();
  factory CashFreePaymentService() => _instance;

  late final CFPaymentGatewayService _gatewayService;

  PaymentSuccessCallback? _successCallback;
  PaymentErrorCallback? _errorCallback;

  CashFreePaymentService._internal() {
    _gatewayService = CFPaymentGatewayService();
    _gatewayService.setCallback(_handleSuccess, _handleError);
  }

  void _handleSuccess(String orderId) {
    if (_successCallback != null) _successCallback!(orderId);
    _clearCallbacks();
  }

  void _handleError(CFErrorResponse error, String orderId) {
    if (_errorCallback != null) _errorCallback!(error, orderId);
    _clearCallbacks();
  }

  void _clearCallbacks() {
    _successCallback = null;
    _errorCallback = null;
  }

  void startPayment({
    required String orderId,
    required String sessionId,
    required PaymentSuccessCallback onSuccess,
    required PaymentErrorCallback onError,
    bool isProduction = false,
  }) {
    _successCallback = onSuccess;
    _errorCallback = onError;

    try {
      final session = CFSessionBuilder()
          .setEnvironment(
              isProduction ? CFEnvironment.PRODUCTION : CFEnvironment.SANDBOX)
          .setOrderId(orderId)
          .setPaymentSessionId(sessionId)
          .build();

      final payment = CFWebCheckoutPaymentBuilder().setSession(session).build();

      _gatewayService.doPayment(payment);
    } on CFException catch (e) {
      print("CFException: ${e.message}");
      _errorCallback?.call(
        CFErrorResponse("SDK_INIT_ERROR", e.message, '', ''),
        orderId,
      );
      _clearCallbacks();
    } catch (e) {
      print("Unhandled Exception: $e");
      _errorCallback?.call(
        CFErrorResponse("UNHANDLED_ERROR", e.toString(), '', ''),
        orderId,
      );
      _clearCallbacks();
    }
  }

  subscriptionCheckout({
    required String subscriptionId,
    required String subscriptionSessionId,
    required PaymentSuccessCallback onSuccess,
    required PaymentErrorCallback onError,
    bool isProduction = false,
  }) async {
    try {
      CFEnvironment environment =
          isProduction ? CFEnvironment.PRODUCTION : CFEnvironment.SANDBOX;
      CFPaymentModes.UPI;
      var session = CFSubscriptionSessionBuilder()
          .setEnvironment(environment)
          .setSubscriptionId(subscriptionId)
          .setSubscriptionSessionId(subscriptionSessionId)
          .build();
      // var theme = CFThemeBuilder()
      //     .setNavigationBarBackgroundColorColor("#ffffff")
      //     .setNavigationBarTextColor("#ffffff")
      //     .build();
      var cfSubscriptionCheckout =
          CFSubscriptionPaymentBuilder().setSession(session).build();
      print('object12');
      _gatewayService.doPayment(cfSubscriptionCheckout);
      print('object13');
    } on CFException catch (e) {
      print("CFException: ${e.message}");
      _errorCallback?.call(
        CFErrorResponse("SDK_INIT_ERROR", e.message, '', ''),
        subscriptionId,
      );
      _clearCallbacks();
    } catch (e) {
      print("Unhandled Exception: $e");
      _errorCallback?.call(
        CFErrorResponse("UNHANDLED_ERROR", e.toString(), '', ''),
        subscriptionId,
      );
      _clearCallbacks();
    }
  }
}
