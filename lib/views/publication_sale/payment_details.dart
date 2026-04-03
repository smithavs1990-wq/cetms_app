// payment_details_widget.dart - Complete Implementation
import 'package:cetms_app/views/publication_sale/publication_sale_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;
import '../../controllers/publications_details.dart';
import '../../resources/world_line/world_line_services.dart';

class PaymentDetailsWidget extends StatelessWidget {
  final PublicationSaleController controller;

  PaymentDetailsWidget({
    super.key,
    required this.controller,
  });

  final WorldlinePaymentService _paymentService = WorldlinePaymentService();
  final RxBool _isProcessingPayment = false.obs;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    return Card(
      elevation: 4,
      shadowColor: const Color(0xFF17a2b8).withValues(alpha:0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Payment Details', Icons.payment, isSmallScreen),
            const SizedBox(height: 16),
            _buildTransactionMode(isSmallScreen),
            SizedBox(height: isSmallScreen ? 20 : 24),
            _buildPrintBillCheckbox(isSmallScreen),
            SizedBox(height: isSmallScreen ? 28 : 32),
            _buildActionButtons(context, isSmallScreen),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, bool isSmallScreen) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF17a2b8).withValues(alpha:0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF17a2b8), size: isSmallScreen ? 20 : 24),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: isSmallScreen ? 18 : 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionMode(bool isSmallScreen) {
    return Obx(() => Wrap(
      spacing: isSmallScreen ? 8 : 12,
      runSpacing: 12,
      children: [
        _buildRadioOption('Cash', Icons.money, isSmallScreen),
        _buildRadioOption('UPI', Icons.qr_code_2, isSmallScreen),
        _buildRadioOption('Card', Icons.credit_card, isSmallScreen),
      ],
    ));
  }

  Widget _buildRadioOption(String value, IconData icon, bool isSmallScreen) {
    final isSelected = controller.transactionMode.value == value;
    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        controller.setTransactionMode(value);
      },
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(
          horizontal: isSmallScreen ? 16 : 20,
          vertical: isSmallScreen ? 12 : 14,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF17a2b8).withValues(alpha:0.15) : Colors.grey[100],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF17a2b8) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? const Color(0xFF17a2b8) : Colors.grey[600], size: 20),
            const SizedBox(width: 8),
            Text(
              value,
              style: TextStyle(
                color: isSelected ? const Color(0xFF17a2b8) : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                fontSize: isSmallScreen ? 13 : 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrintBillCheckbox(bool isSmallScreen) {
    return Obx(() => Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Checkbox(
            value: controller.printBill.value,
            onChanged: (value) {
              HapticFeedback.selectionClick();
              controller.togglePrintBill(value);
            },
            activeColor: const Color(0xFF17a2b8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.print,
            color: controller.printBill.value ? const Color(0xFF17a2b8) : Colors.grey[600],
            size: 20,
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              'Print Bill After Generation',
              style: TextStyle(
                fontSize: isSmallScreen ? 14 : 16,
                fontWeight: FontWeight.w600,
                color: controller.printBill.value ? const Color(0xFF17a2b8) : Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    ));
  }

  Widget _buildActionButtons(BuildContext context, bool isSmallScreen) {
    return Obx(() {
      final isLoading = controller.isLoadingBill.value || _isProcessingPayment.value;
      final paymentMethod = controller.transactionMode.value;

      return Column(
        children: [
          _buildMainActionButton(context, isLoading, paymentMethod, isSmallScreen),
          if (paymentMethod != 'Cash' && paymentMethod.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildPaymentInfo(isSmallScreen),
          ],
          const SizedBox(height: 12),
          _buildCancelButton(isLoading, isSmallScreen),
        ],
      );
    });
  }

  Widget _buildMainActionButton(BuildContext context, bool isLoading, String paymentMethod, bool isSmallScreen) {
    Color backgroundColor;
    IconData icon;
    String label;

    switch (paymentMethod) {
      case 'Cash':
        backgroundColor = const Color(0xFF17a2b8);
        icon = Icons.check_circle_outline;
        label = 'Generate Bill';
        break;
      case 'UPI':
        backgroundColor = const Color(0xFF2196F3);
        icon = Icons.qr_code_2;
        label = 'Pay via UPI';
        break;
      case 'Card':
        backgroundColor = const Color(0xFF4CAF50);
        icon = Icons.credit_card;
        label = 'Pay via Card';
        break;
      default:
        backgroundColor = const Color(0xFF17a2b8);
        icon = Icons.check_circle_outline;
        label = 'Generate Bill';
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : () => _handlePaymentAction(context, paymentMethod),
          borderRadius: BorderRadius.circular(12),
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isLoading
                    ? [Colors.grey.shade400, Colors.grey.shade500]
                    : [backgroundColor, backgroundColor.withValues(alpha:0.8)],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: isLoading ? [] : [BoxShadow(color: backgroundColor.withValues(alpha:0.4), blurRadius: 12, offset: const Offset(0, 6))],
            ),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 16 : 18),
              child: isLoading
                  ? const Center(child: SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5)))
                  : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 24, color: Colors.white),
                  const SizedBox(width: 12),
                  Text(label, style: TextStyle(fontSize: isSmallScreen ? 15 : 16, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentInfo(bool isSmallScreen) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF2196F3).withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2196F3).withValues(alpha:0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, size: isSmallScreen ? 16 : 18, color: const Color(0xFF2196F3)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Bill will be generated after successful payment',
              style: TextStyle(fontSize: isSmallScreen ? 12 : 13, color: const Color(0xFF2196F3), fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCancelButton(bool isLoading, bool isSmallScreen) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: isLoading ? null : _showCancelDialog,
        icon: const Icon(Icons.close),
        label: Text('Cancel', style: TextStyle(fontSize: isSmallScreen ? 15 : 16, fontWeight: FontWeight.w600)),
        style: OutlinedButton.styleFrom(
          foregroundColor: isLoading ? Colors.grey : Colors.grey[700],
          padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 16 : 18),
          side: BorderSide(color: isLoading ? Colors.grey[300]! : Colors.grey[400]!, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  // ==================== PAYMENT HANDLING ====================

  Future<void> _handlePaymentAction(BuildContext context, String paymentMethod) async {
    if (!controller.validateForm()) return;

    if (paymentMethod == 'Cash') {
      await _handleCashPayment(context);
    } else {
      await _handleDigitalPaymentOnly(context);
    }
  }

  Future<void> _handleCashPayment(BuildContext context) async {
    try {
      controller.isLoadingBill.value = true;

      // Call API to generate bill
      final result = await controller.generateBillApi();

      if (result['success'] == true) {
        // Process bill (printing, etc.)
        await _processBillGeneration(result);
      } else {
        _showSnackbar(
          title: 'Error',
          message: result['message'] ?? 'Failed to generate bill',
          isError: true,
        );
      }
    } catch (e) {
      _showSnackbar(
        title: 'Error',
        message: 'Failed to generate bill: ${e.toString()}',
        isError: true,
      );
    } finally {
      controller.isLoadingBill.value = false;
    }
  }

  Future<void> _handleDigitalPaymentOnly(BuildContext context) async {
    try {
      _isProcessingPayment.value = true;

      final isAvailable = await _paymentService.checkWLPAYAvailable();
      if (!isAvailable) {
        _showSnackbar(
          title: 'Payment App Not Found',
          message: 'WLPAY app is not installed.',
          isError: true,
        );
        return;
      }

      final totalAmount = controller.grandTotal.toStringAsFixed(2);
      final udfFields = {
        'udf1': 'Publication Bill',
        'udf2': controller.mobileController.text.trim(),
        'udf3': _getPublicationSummary(),
        'udf4': 'Amount: ₹$totalAmount',
        'udf5': DateTime.now().toIso8601String(),
        'udf6': 'publication_app',
      };

      Map<String, dynamic> paymentResult;

      if (controller.transactionMode.value == "UPI") {
        paymentResult = await _paymentService.processUPIPayment(
          amount: totalAmount,
          udfFields: udfFields,
        );
      } else if (controller.transactionMode.value == "Card") {
        paymentResult = await _paymentService.processCardPayment(
          amount: totalAmount,
          udfFields: udfFields,
        );
      } else {
        throw Exception('Unknown payment method');
      }
      await _handleDigitalPaymentResult(paymentResult);
    } catch (e) {
      _showSnackbar(
        title: 'Payment Error',
        message: e.toString(),
        isError: true,
      );
    } finally {
      _isProcessingPayment.value = false;
    }
  }
  Future<void> _handleDigitalPaymentResult(Map<String, dynamic> paymentResult) async {
    final message = paymentResult['message']?.toString().toLowerCase() ?? '';
    final respData = paymentResult['resp_data']?.toString().toLowerCase() ?? '';

    bool isSuccess = false;

    if (message == 'success' || message == 'approved' || respData == 'approved' || respData.contains('approved')) {
      isSuccess = true;
    }

    if (message == 'failed' || message == 'declined' || message == 'cancelled') {
      isSuccess = false;
    }

    if (isSuccess) {
      _showSnackbar(
        title: 'Payment Successful',
        message: 'Payment approved. Generating bill...',
        isError: false,
      );

      // Generate bill after successful payment
      String normalizedMethod = controller.transactionMode.value.toLowerCase();
      final result = await controller.generateBillApi(
        paymentMethod: normalizedMethod,
        paymentReference: paymentResult['txn_id']?.toString() ?? '',
        paymentStatus: 'Paid',
      );

      if (result['success'] == true) {
        await _processBillGeneration(result);
      } else {
        _showSnackbar(
          title: 'Error',
          message: result['message'] ?? 'Failed to generate bill after payment',
          isError: true,
        );
      }
    } else {
      _showSnackbar(
        title: 'Payment Failed',
        message: message.isNotEmpty ? message : 'Transaction was not approved',
        isError: true,
      );
    }
  }

  Future<void> _processBillGeneration(Map<String, dynamic> result) async {
    try {
      // Handle printing if needed
      if (controller.printBill.value) {
        await _handlePrintBill(result);
      }

      String billNumber = result['bill_number'] ?? result['data']?['ticket_number'] ?? 'N/A';
      String successMessage = controller.printBill.value
          ? "Bill $billNumber generated and ${controller.printBill.value ? 'printed' : 'sent'} successfully"
          : "Bill $billNumber generated successfully${controller.emailController.text.trim().isNotEmpty ? ' and sent to your email' : ''}";

      if (controller.transactionMode.value != "Cash") {
        successMessage += " (Paid via ${controller.transactionMode.value})";
      }

      _showSnackbar(title: 'Success', message: successMessage, isError: false);

      // Reset form and navigate back
      await Future.delayed(const Duration(seconds: 2));
      controller.resetForm();
      Get.back();
    } catch (e) {
      _showSnackbar(
        title: 'Error',
        message: 'Failed to process bill: ${e.toString()}',
        isError: true,
      );
    }
  }

  Future<void> _handlePrintBill(Map<String, dynamic> billData) async {
    try {
      final formatter = PublicationBillFormatter();
      var platform = MethodChannel("pos_printer_sdk");

      // Load and resize logos
      final leftLogo = await _loadAndResizeAssetPng(
        'assets/images/gok_logo.png',
        maxWidth: 100,
        maxHeight: 100,
      );
      final rightLogo = await _loadAndResizeAssetPng(
        'assets/images/archaeology_logo.png',
        maxWidth: 100,
        maxHeight: 100,
      );
      final bottomLeftLogo = await _loadAndResizeAssetPng(
        'assets/images/duk_logo.png',
        maxWidth: 100,
        maxHeight: 100,
      );
      final bottomRightLogo = await _loadAndResizeAssetPng(
        'assets/images/cdti_logo.png',
        maxWidth: 100,
        maxHeight: 100,
      );

      // Generate QR code
      final displaySign = billData['data']?['DisplaySign'] ?? '';
 //     final qrBytes = await makeQrPng(displaySign);

      // Build bill content
      final billContent = formatter.buildBillContent(billData);

      // Print
      await platform.invokeMethod("printTextWithLogosAndQr", {
        "text": billContent,
        "feed": 3,
        "leftLogo": leftLogo,
        "rightLogo": rightLogo,
        "qrText": displaySign,
        "bottomLeftLogo": bottomLeftLogo,
        "bottomRightLogo": bottomRightLogo,
      });
    } catch (e) {
      throw Exception('Print failed: ${e.toString()}');
    }
  }

  Future<Uint8List> _loadAndResizeAssetPng(String path, {int maxWidth = 200, int maxHeight = 200}) async {
    final data = await rootBundle.load(path);
    final bytes = data.buffer.asUint8List();
    final decoded = img.decodeImage(bytes)!;
    final resized = img.copyResize(decoded, width: maxWidth, height: maxHeight);
    return Uint8List.fromList(img.encodePng(resized));
  }

  String _getPublicationSummary() {
    return controller.publications
        .where((pub) => pub.copies > 0)
        .map((pub) => '${pub.name}:${pub.copies}')
        .join(', ');
  }

  void _showCancelDialog() {
    showDialog(
      context: Get.context!,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 28),
            SizedBox(width: 12),
            Text('Cancel Bill?'),
          ],
        ),
        content: const Text('Are you sure you want to cancel? All entered data will be lost.', style: TextStyle(fontSize: 15)),
        actions: [
          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              Get.back();
            },
            child: Text('No, Continue', style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            onPressed: () {
              HapticFeedback.mediumImpact();
              Get.back();
              Get.back();
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
            child: const Text('Yes, Cancel'),
          ),
        ],
      ),
    );
  }

  void _showSnackbar({required String title, required String message, required bool isError}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = Get.key.currentContext;
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(isError ? Icons.error_outline : Icons.check_circle_outline, color: Colors.white, size: 24),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                      Text(message, style: const TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
              ],
            ),
            backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            duration: const Duration(seconds: 3),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    });
  }
}