// services/worldline_payment_service.dart
import 'dart:async';
import 'package:flutter/services.dart';

class WorldlinePaymentService {
  static const MethodChannel _channel = MethodChannel('worldline_payment');
  static const int _paymentTimeoutSeconds = 120; // Increased for slow POS
  static const int _upiTimeoutSeconds = 180;     // UPI can take longer

  // Payment result status constants
  static const String STATUS_SUCCESS = "success";
  static const String STATUS_FAILED = "failed";
  static const String STATUS_CANCELLED = "cancelled";

  // Generate unique transaction ID
  String generateTransactionId() {
    return 'TXN${DateTime.now().millisecondsSinceEpoch}';
  }

  // Format amount - returns amount in paisa format if needed
  String formatAmount(String amount) {
    if (amount.isEmpty) return "0.00";
    try {
      final value = double.tryParse(amount) ?? 0.0;
      if (value <= 0) throw Exception("Amount must be greater than 0");
      return value.toStringAsFixed(2);
    } catch (e) {
      throw Exception("Invalid amount format: $amount");
    }
  }

  // ==================== AVAILABILITY CHECKS ====================

  Future<bool> checkWLPAYAvailable() async {
    try {
      final result = await _channel.invokeMethod('checkWLPAYAvailable')
          .timeout(const Duration(seconds: 10));
      return result == true;
    } on TimeoutException {
      return false;
    } on PlatformException {
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> checkWLPAYHealth() async {
    return await checkWLPAYAvailable();
  }

  // ==================== CONFIGURATION METHODS ====================

  Future<Map<String, dynamic>> checkNetworkConfig() async {
    try {
      final result = await _channel.invokeMethod('checkNetworkConfig')
          .timeout(const Duration(seconds: 30));
      return _parseResult(result);
    } catch (e) {
      return _handleError('Network Config', e);
    }
  }

  Future<Map<String, dynamic>> checkTerminalConfig() async {
    try {
      final result = await _channel.invokeMethod('checkTerminalConfig')
          .timeout(const Duration(seconds: 30));
      return _parseResult(result);
    } catch (e) {
      return _handleError('Terminal Config', e);
    }
  }

  Future<Map<String, dynamic>> checkProxyConfig() async {
    try {
      final result = await _channel.invokeMethod('checkProxyConfig')
          .timeout(const Duration(seconds: 30));
      return _parseResult(result);
    } catch (e) {
      return _handleError('Proxy Config', e);
    }
  }

  // Add this method to your WorldlinePaymentService or call it from config screen

  Future<Map<String, dynamic>> activateTerminal(String tid) async {
    try {
      final result = await _channel.invokeMethod('checkTerminalActivation', {
        'tid': tid,
      });

      return Map<String, dynamic>.from(result ?? {});
    } on PlatformException catch (e) {
      return {'status': 'failed', 'message': e.message};
    }
  }
  Future<Map<String, dynamic>> initializeSDK() async {
    try {
      final result = await _channel.invokeMethod('checkSDKInit')
          .timeout(const Duration(seconds: 30));
      return _parseResult(result);
    } catch (e) {
      return _handleError('SDK Init', e);
    }
  }

  // ==================== PAYMENT METHODS ====================

  Future<Map<String, dynamic>> processCardPayment({
    required String amount,
    Map<String, String>? udfFields,
  }) async {
    try {
      final formattedAmount = formatAmount(amount);
      final transactionId = generateTransactionId();
      final result = await _channel.invokeMethod('processCardPayment', {
        'amount': formattedAmount,
        'transactionId': transactionId,
        'udfFields': udfFields ?? _getDefaultUdfFields(),
      }).timeout(Duration(seconds: _paymentTimeoutSeconds));

      return _parseResult(result);
    } on TimeoutException {
      return {'status': STATUS_FAILED, 'message': 'Payment timeout'};
    } on PlatformException catch (e) {
      return _handlePlatformError('Card Payment', e);
    } catch (e) {
      return _handleError('Card Payment', e);
    }
  }

  Future<Map<String, dynamic>> processUPIPayment({
    required String amount,
    Map<String, String>? udfFields,
  }) async {
    try {
      final formattedAmount = formatAmount(amount);
      final transactionId = generateTransactionId();
      final result = await _channel.invokeMethod('processUPIPayment', {
        'amount': formattedAmount,
        'transactionId': transactionId,
        'udfFields': udfFields ?? _getDefaultUdfFields(),
      }).timeout(Duration(seconds: _upiTimeoutSeconds));

      return _parseResult(result);
    } on TimeoutException {
      return {'status': STATUS_FAILED, 'message': 'UPI payment timeout'};
    } on PlatformException catch (e) {
      return _handlePlatformError('UPI Payment', e);
    } catch (e) {
      return _handleError('UPI Payment', e);
    }
  }

  Future<Map<String, dynamic>> processBQRPayment({
    required String amount,
    Map<String, String>? udfFields,
  }) async {
    try {
      final formattedAmount = formatAmount(amount);
      final transactionId = generateTransactionId();
      final result = await _channel.invokeMethod('processBQRPayment', {
        'amount': formattedAmount,
        'transactionId': transactionId,
        'udfFields': udfFields ?? _getDefaultUdfFields(),
      }).timeout(Duration(seconds: _paymentTimeoutSeconds));

      return _parseResult(result);
    } on TimeoutException {
      return {'status': STATUS_FAILED, 'message': 'BQR payment timeout'};
    } on PlatformException catch (e) {
      return _handlePlatformError('BQR Payment', e);
    } catch (e) {
      return _handleError('BQR Payment', e);
    }
  }

  Future<Map<String, dynamic>> voidTransaction({
    required String invoiceNumber,
  }) async {
    try {
      final transactionId = generateTransactionId();
      final result = await _channel.invokeMethod('voidTransaction', {
        'invoiceNumber': invoiceNumber,
        'transactionId': transactionId,
      }).timeout(Duration(seconds: _paymentTimeoutSeconds));

      return _parseResult(result);
    } on TimeoutException {
      return {'status': STATUS_FAILED, 'message': 'Void timeout'};
    } on PlatformException catch (e) {
      return _handlePlatformError('Void', e);
    } catch (e) {
      return _handleError('Void', e);
    }
  }

  Future<Map<String, dynamic>> checkTransactionStatus({
    required String referenceId,
  }) async {
    try {
      final result = await _channel.invokeMethod('checkTransactionStatus', {
        'referenceId': referenceId,
      }).timeout(Duration(seconds: _paymentTimeoutSeconds));

      return _parseResult(result);
    } on TimeoutException {
      return {'status': STATUS_FAILED, 'message': 'Status check timeout'};
    } on PlatformException catch (e) {
      return _handlePlatformError('Status Check', e);
    } catch (e) {
      return _handleError('Status Check', e);
    }
  }

  // ==================== HELPER METHODS ====================

  Map<String, String> _getDefaultUdfFields() {
    return {
      'udf1': 'CETMS',
      'udf2': 'TicketSale',
      'udf3': DateTime.now().toIso8601String(),
      'udf4': '',
      'udf5': '',
      'udf6': '',
    };
  }

  Map<String, dynamic> _parseResult(dynamic result) {
    if (result == null) {
      return {'status': STATUS_FAILED, 'message': 'No response received'};
    }

    final response = Map<String, dynamic>.from(result);
    _logResponse(response);
    return response;
  }

  Map<String, dynamic> _handleError(String operation, dynamic error) {
    return {
      'status': STATUS_FAILED,
      'message': '$operation failed: ${error.toString()}',
      'error': error.toString(),
    };
  }

  Map<String, dynamic> _handlePlatformError(String operation, PlatformException e) {
    // Check for specific error types
    if (e.code == 'TRANSACTION_CANCELLED') {
      return {
        'status': STATUS_CANCELLED,
        'message': 'Transaction cancelled by user',
        'details': e.details,
      };
    }

    return {
      'status': STATUS_FAILED,
      'message': e.message ?? '$operation failed',
      'error_code': e.code,
      'details': e.details,
    };
  }

  void _logResponse(Map<String, dynamic> response) {
    response.forEach((key, value) {
    });
  }

  // Check if payment was successful
  bool isPaymentSuccessful(Map<String, dynamic> response) {
    final status = response['status']?.toString().toLowerCase() ?? '';
    final resultCode = response['result_code'];

    // Success conditions
    if (status == STATUS_SUCCESS) return true;
    if (resultCode == -1 || resultCode == 1) return true;

    // Check resp_data for APPROVED
    final respData = response['resp_data']?.toString().toUpperCase() ?? '';
    if (respData.contains('APPROVED')) return true;

    return false;
  }

  // Get error message from response
  String getErrorMessage(Map<String, dynamic> response) {
    return response['message']?.toString() ??
        response['error']?.toString() ??
        'Unknown error occurred';
  }

}