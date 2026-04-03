
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/dropdown_controller.dart';
import '../../controllers/group_ticketing_controller.dart';
import '../../controllers/login_api.dart';
import '../../controllers/ticket_dup_api_call.dart';
import '../../printing/qr_logo.dart';
import '../../resources/styles/colors.dart';
import '../../resources/widgets/shimmer.dart';
import '../../resources/world_line/world_line_services.dart';
import 'ticket_sale_formatter.dart';
class TicketGenerate extends StatelessWidget {
  TicketGenerate({super.key});
  final TicketController controller = Get.put(TicketController());
  final LoginController loginController = Get.put(LoginController());
  final GroupTicketingController groupController = Get.put(GroupTicketingController());
  final DropdownController dropdownController = Get.put(DropdownController());
  final WorldlinePaymentService _paymentService = WorldlinePaymentService(); // Properly defined
  final List<Map<String, dynamic>> combinedSelectedTickets = [];
  final RxBool _isProcessingPayment = false.obs; // Properly defined

  // ✅ SAFE RESET METHOD - No disposal, only clearing
  void resetAllForms() {
    try {
      // controller.resetAllTicketData();
      // loginController.resetVisitorDetails();
      // dropdownController.resetAllDropdowns();
      // groupController.resetGroupTicketing();
      combinedSelectedTickets.clear();
    } catch (e) {
      _showSnackbar(
        title: 'Error',
        message: e.toString(),
        isError: true,
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenWidth * 0.02,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSectionHeader(context, "ENTRY TICKETS"),
          SizedBox(height: screenWidth * 0.03),
          _buildTicketSection(context, isEntry: true),
          SizedBox(height: screenWidth * 0.06),
          _buildSectionHeader(context, "OTHER TICKETS"),
          SizedBox(height: screenWidth * 0.03),
          _buildTicketSection(context, isEntry: false),
          SizedBox(height: screenWidth * 0.05),
          _buildTicketSummary(context),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.black, Colors.grey.shade800],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: screenWidth * 0.042,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildTicketSection(BuildContext context, {required bool isEntry}) {
    return Obx(() {
      final isLoading =
      isEntry ? controller.isLoading.value : controller.isLoading1.value;
      final tickets =
      isEntry ? controller.entryTickets : controller.otherEntryTickets;
      if (isLoading) {
        return const ShimmerList();
      }

      if (tickets.isEmpty) {
        return _buildEmptyState(context);
      }

      return Column(
        mainAxisSize: MainAxisSize.min,
        children:
        tickets.map((ticket) {
          String ticketType = ticket['ticket_type'];
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildTicketCard(
              context,
              ticketType,
              controller.ticketCounts[ticketType]!,
              controller.ticketRates[ticketType]!,
                  (value) => controller.ticketCounts[ticketType] = value,
            ),
          );
        }).toList(),
      );
    });
  }

  Widget _buildEmptyState(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.confirmation_number_outlined,
            size: 48,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            'No tickets available',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTicketCard(
      BuildContext context,
      String label,
      int count,
      double rate,
      Function(int) onUpdate,
      ) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.04,
        vertical: screenWidth * 0.03,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color:
          count > 0
              ? AppColour.blackColor.withValues(alpha: 0.3)
              : Colors.grey.shade300,
          width: count > 0 ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color:
            count > 0
                ? Colors.black.withValues(alpha: 0.08)
                : Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹${rate.toStringAsFixed(2)} per ticket',
                      style: TextStyle(
                        fontSize: screenWidth * 0.032,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              _buildCounter(context, count, onUpdate),
            ],
          ),
          if (count > 0) ...[
            const SizedBox(height: 8),
            Divider(color: Colors.grey.shade300, height: 1),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Subtotal:',
                  style: TextStyle(
                    fontSize: screenWidth * 0.035,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '₹${(count * rate).toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: screenWidth * 0.038,
                    fontWeight: FontWeight.bold,
                    color: AppColour.blackColor,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCounter(
      BuildContext context,
      int count,
      Function(int) onUpdate,
      ) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCounterButton(
            icon: Icons.remove,
            onPressed: count > 0 ? () => onUpdate(count - 1) : null,
          ),
          Container(
            constraints: BoxConstraints(minWidth: screenWidth * 0.12),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              count.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenWidth * 0.042,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          _buildCounterButton(
            icon: Icons.add,
            onPressed: () => onUpdate(count + 1),
          ),
        ],
      ),
    );
  }

  Widget _buildCounterButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Icon(
            icon,
            size: 20,
            color:
            onPressed != null ? AppColour.blackColor : Colors.grey.shade400,
          ),
        ),
      ),
    );
  }

  Widget _buildTicketSummary(BuildContext context) {
    return Obx(() {
      if (!controller.isAnyTicketSelected()) {
        return const SizedBox.shrink();
      }

      final screenWidth = MediaQuery.of(context).size.width;

      return Container(
        decoration: BoxDecoration(
          color: AppColour.rare2Color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.05),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.receipt_long,
                    size: screenWidth * 0.05,
                    color: AppColour.blackColor,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Ticket Summary",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: screenWidth * 0.045,
                      color: AppColour.blackColor,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ...controller.ticketCounts.entries
                      .where((entry) => entry.value > 0)
                      .map(
                        (entry) => _buildSummaryItem(
                      context,
                      entry.key,
                      entry.value,
                      controller.ticketRates[entry.key]!,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColour.blackColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Amount",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.04,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "₹${controller.getTotalAmount().toStringAsFixed(2)}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: screenWidth * 0.045,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildPrintOption(context),
                  const SizedBox(height: 16),
                  _buildPaymentSection(context),
                  const SizedBox(height: 24),
                  _buildGenerateButton(context),
                  // ElevatedButton(
                  //   onPressed: () {
                  //     Navigator.push(
                  //       context,
                  //       MaterialPageRoute(builder: (context) => const WLPAYConfigScreen()),
                  //     );
                  //   },
                  //   style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                  //   child: const Text('Configure WLPAY'),
                  // ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildSummaryItem(
      BuildContext context,
      String ticketType,
      int count,
      double rate,
      ) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              ticketType,
              style: TextStyle(
                fontSize: screenWidth * 0.036,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
          Text(
            "$count × ₹${rate.toStringAsFixed(2)} = ₹${(count * rate).toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: screenWidth * 0.034,
              fontWeight: FontWeight.w600,
              color: AppColour.blackColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrintOption(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(
          () => Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => controller.toggleCheckBox(!controller.isChecked.value),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Checkbox(
                    value: controller.isChecked.value,
                    onChanged: (value) => controller.toggleCheckBox(value!),
                    activeColor: AppColour.blackColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.print,
                    size: screenWidth * 0.045,
                    color: Colors.grey.shade700,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Print is needed",
                    style: TextStyle(
                      fontSize: screenWidth * 0.038,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.payment,
                size: screenWidth * 0.045,
                color: Colors.grey.shade700,
              ),
              const SizedBox(width: 8),
              Text(
                "Payment Method",
                style: TextStyle(
                  fontSize: screenWidth * 0.038,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildPaymentRadio(context, "Cash", Icons.money),
              _buildPaymentRadio(context, "UPI", Icons.qr_code_2),
              _buildPaymentRadio(context, "Card", Icons.credit_card),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentRadio(
      BuildContext context,
      String method,
      IconData icon,
      ) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(() {
      final isSelected = controller.paymentMethod.value == method;

      return Expanded(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => controller.paymentMethod.value = method,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: screenWidth * 0.055,
                    color: isSelected ? AppColour.blackColor : Colors.grey.shade400,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    method,
                    style: TextStyle(
                      fontSize: screenWidth * 0.032,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: isSelected ? AppColour.blackColor : Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? AppColour.blackColor : Colors.grey.shade400,
                        width: 2,
                      ),
                    ),
                    child: isSelected
                        ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColour.blackColor,
                        ),
                      ),
                    )
                        : null,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

// Replace your _buildGenerateButton method with this smart version

  // Replace the entire _buildGenerateButton method with this enhanced version

  Widget _buildGenerateButton(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Obx(() {
      final isLoading = controller.isLoading.value || _isProcessingPayment.value;
      final paymentMethod = controller.paymentMethod.value;

      // CASH: Show "Generate Ticket" button
      if (paymentMethod == "Cash") {
        return _buildAnimatedButton(
          context: context,
          isLoading: isLoading,
          onPressed: () => _handleGenerateTicket(context),
          backgroundColor: AppColour.blackColor,
          icon: Icons.confirmation_number,
          label: "Generate Ticket",
          screenWidth: screenWidth,
        );
      }

      // UPI/CARD: Show payment-specific buttons
      return Column(
        children: [
          _buildAnimatedButton(
            context: context,
            isLoading: isLoading,
            onPressed: () => _handleDigitalPaymentOnly(context),
            backgroundColor: paymentMethod == "UPI"
                ? const Color(0xFF2196F3)  // Material Blue
                : const Color(0xFF4CAF50), // Material Green
            icon: paymentMethod == "UPI" ? Icons.qr_code_2 : Icons.credit_card,
            label: "Pay via $paymentMethod",
            screenWidth: screenWidth,
          ),

          const SizedBox(height: 12),

          // Info text with icon
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.info_outline,
                size: 16,
                color: Colors.grey.shade600,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  "Ticket will be generated after payment",
                  style: TextStyle(
                    fontSize: screenWidth * 0.032,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ],
      );
    });
  }

// New helper method: Animated responsive button
  Widget _buildAnimatedButton({
    required BuildContext context,
    required bool isLoading,
    required VoidCallback onPressed,
    required Color backgroundColor,
    required IconData icon,
    required String label,
    required double screenWidth,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(12),
          splashColor: Colors.white.withValues(alpha: 0.2),
          highlightColor: Colors.white.withValues(alpha: 0.1),
          child: Ink(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isLoading
                    ? [Colors.grey.shade400, Colors.grey.shade500]
                    : [backgroundColor, backgroundColor.withValues(alpha:0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: isLoading
                  ? []
                  : [
                BoxShadow(
                  color: backgroundColor.withValues(alpha:0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: screenWidth * 0.04),
              child: isLoading
                  ? const Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                ),
              )
                  : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 24,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: screenWidth * 0.042,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
// New method: Handle digital payment only (no ticket generation yet)
  Future<void> _handleDigitalPaymentOnly(BuildContext context) async {
    // Validation
    if (!controller.isAnyTicketSelected()) {
      _showSnackbar(
        title: 'No Tickets Selected',
        message: 'Please select at least one ticket before proceeding.',
        isError: true,
      );
      return;
    }

    if (!controller.isChecked.value) {
      if (loginController.phoneController.text.isEmpty ||
          loginController.emailController.text.isEmpty) {
        _showSnackbar(
          title: 'Missing Information',
          message: 'Email and Phone Number are mandatory.',
          isError: true,
        );
        return;
      }
    }

    // Prepare selected tickets
    var selectedTickets = controller.entryTickets
        .where((ticket) => controller.ticketCounts[ticket['ticket_type']]! > 0)
        .map((ticket) => {
      'ticket_type_id': ticket['ticket_type_id'],
      'count': controller.ticketCounts[ticket['ticket_type']]!,
    })
        .toList();

    var selectedOtherTickets = controller.otherEntryTickets
        .where((ticket) => controller.ticketCounts[ticket['ticket_type']]! > 0)
        .map((ticket) => {
      'ticket_type_id': ticket['ticket_type_id'],
      'count': controller.ticketCounts[ticket['ticket_type']]!,
    })
        .toList();

    combinedSelectedTickets.clear();
    combinedSelectedTickets.addAll(selectedTickets);
    combinedSelectedTickets.addAll(selectedOtherTickets);

    // Calculate amount
    final totalAmount = controller.getTotalAmount().toStringAsFixed(2);
    // Try paisa format if decimal doesn't work:
    // final totalAmount = (controller.getTotalAmount() * 100).toInt().toString();

    // Process payment
    await _handleDigitalPayment(totalAmount, context);
  }

// Updated: _handleDigitalPayment now generates ticket on success
  Future<void> _handleDigitalPayment(String amount, BuildContext context) async {
    try {
      _isProcessingPayment.value = true;

      // Check WLPAY availability
      final isAvailable = await _paymentService.checkWLPAYAvailable();
      if (!isAvailable) {
        _showSnackbar(
          title: 'Payment App Not Found',
          message: 'WLPAY app is not installed.',
          isError: true,
        );
        return;
      }

      // Prepare UDF fields
      final udfFields = {
        'udf1': 'CETMS Ticket',
        'udf2': loginController.phoneController.text,
        'udf3': _getTicketSummary(),
        'udf4': 'Amount: ₹$amount',
        'udf5': DateTime.now().toIso8601String(),
        'udf6': 'cetms_app',
      };

      Map<String, dynamic> paymentResult;

      // Process payment based on method
      if (controller.paymentMethod.value == "UPI") {

        paymentResult = await _paymentService.processUPIPayment(
          amount: amount,
          udfFields: udfFields,
        );
      } else if (controller.paymentMethod.value == "Card") {
        paymentResult = await _paymentService.processCardPayment(
          amount: amount,
          udfFields: udfFields,
        );
      } else {
        throw Exception('Unknown payment method');
      }
      // Check actual message/resp_data, not just status
      final message = paymentResult['message']?.toString().toLowerCase() ?? '';
      final respData = paymentResult['resp_data']?.toString().toLowerCase() ?? '';

      bool isSuccess = false;

      // Success conditions
      if (message == 'success' || message == 'approved' ||
          respData == 'approved' || respData.contains('approved')) {
        isSuccess = true;
      }

      // Failure conditions (override success)
      if (message == 'failed' || message == 'declined' || message == 'cancelled') {
        isSuccess = false;
      }
      if (isSuccess) {
        _showSnackbar(
          title: 'Payment Successful',
          message: 'Payment approved. Generating ticket...',
          isError: false,
        );

        // ✅ GENERATE TICKET AFTER SUCCESSFUL PAYMENT
        await _processTicketGeneration();
      } else {
        _showSnackbar(
          title: 'Payment Failed',
          message: message.isNotEmpty ? message : 'Transaction was not approved',
          isError: true,
        );
      }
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
// Replace your _handleGenerateTicket method with this fixed version

  Future<void> _handleGenerateTicket(BuildContext context) async {
    // Prepare selected tickets
    var selectedTickets = controller.entryTickets
        .where((ticket) => controller.ticketCounts[ticket['ticket_type']]! > 0)
        .map((ticket) => {
      'ticket_type_id': ticket['ticket_type_id'],
      'count': controller.ticketCounts[ticket['ticket_type']]!,
    })
        .toList();

    var selectedOtherTickets = controller.otherEntryTickets
        .where((ticket) => controller.ticketCounts[ticket['ticket_type']]! > 0)
        .map((ticket) => {
      'ticket_type_id': ticket['ticket_type_id'],
      'count': controller.ticketCounts[ticket['ticket_type']]!,
    })
        .toList();
    combinedSelectedTickets.clear();
    combinedSelectedTickets.addAll(selectedTickets);
    combinedSelectedTickets.addAll(selectedOtherTickets);
    // Validation
    if (!controller.isAnyTicketSelected()) {
      _showSnackbar(
        title: 'No Tickets Selected',
        message: 'Please select at least one ticket before proceeding.',
        isError: true,
      );
      return;
    }

    if (!controller.isChecked.value) {
      if (loginController.phoneController.text.isEmpty ||
          loginController.emailController.text.isEmpty) {
        _showSnackbar(
          title: 'Missing Information',
          message: 'Email and Phone Number are mandatory.',
          isError: true,
        );
        return;
      }
    }

    // ✅ CALL API TO GENERATE TICKET FOR CASH PAYMENT
    try {
      controller.isLoading.value = true;

      // Get ticket IDs
      final ticketIds = controller.getSelectedEntryTicketIds();
      final otherTicketIds = controller.getSelectedOtherTicketIds();

      // Call the API to generate ticket
      final result = await controller.callGenerateTicketApi(
        ticketId: ticketIds,
        ticketOtherId: otherTicketIds,
        email: loginController.emailController.text,
        phoneNumber: loginController.phoneController.text,
        selectedTickets: combinedSelectedTickets,
        paymentMethod: controller.paymentMethod.value, // "Cash"
      );

      // Check if API call was successful
      if (result.containsKey('ticket_number')) {
        // Now process the ticket (printing, etc.)
        await _processTicketGeneration();
      } else {
        _showSnackbar(
          title: 'Error',
          message: result['message'] ?? 'Failed to generate ticketssss',
          isError: true,
        );
      }
    } catch (e) {
      _showSnackbar(
        title: 'Error',
        message: 'Failed to generate ticket: ${e.toString()}',
        isError: true,
      );
    } finally {
      controller.isLoading.value = false;
    }
  }

// ✅ UPDATED: _processTicketGeneration now only handles printing/display
  Future<void> _processTicketGeneration() async {
    try {
      controller.isPrintNeeded.value = controller.isChecked.value;

      // Handle printing if needed
      if (controller.isPrintNeeded.value) {
        final formatter = TicketFormatter();
        var platform = MethodChannel("pos_printer_sdk");

        final leftLogo = await controller.loadAndResizeAssetPng(
          'assets/images/gok_logo.png',
          maxWidth: 100,
          maxHeight: 100,
        );
        final rightLogo = await controller.loadAndResizeAssetPng(
          'assets/images/archaeology_logo.png',
          maxWidth: 100,
          maxHeight: 100,
        );
        final bottomLeftLogo = await controller.loadAndResizeAssetPng(
          'assets/images/duk_logo.png',
          maxWidth: 100,
          maxHeight: 100,
        );
        final bottomRightLogo = await controller.loadAndResizeAssetPng(
          'assets/images/cdti_logo.png',
          maxWidth: 100,
          maxHeight: 100,
        );
        final qrBytes = await makeQrPng(
          controller.ticketData.value!.qrCodeData ?? '',
        );

        await platform.invokeMethod("printTextWithLogosAndQr", {
          "text": formatter.buildTicketContent(controller.ticketData.value!),
          "feed": 3,
          "leftLogo": leftLogo,
          "rightLogo": rightLogo,
          "qrPng": qrBytes,
          "qrText": controller.ticketData.value!.displaySign ?? '',
          "bottomLeftLogo": bottomLeftLogo,
          "bottomRightLogo": bottomRightLogo,
        });
      }

      String successMessage = controller.isChecked.value == false
          ? "Tickets generated successfully${loginController.emailController.text.isNotEmpty ? " and sent to your email" : ""}"
          : "Your ticket is generated successfully";
      // Add payment method to success message for digital payments
      if (controller.paymentMethod.value != "Cash") {
        successMessage += " (Paid via ${controller.paymentMethod.value})";
      }
      resetAllForms();
      _showSnackbar(title: 'Success', message: successMessage, isError: false);

    } catch (e) {
      _showSnackbar(
        title: 'Error',
        message: 'Failed to process ticket. Please try again.',
        isError: true,
      );
    }
  }
  String _getTicketSummary() {
    return controller.ticketCounts.entries
        .where((entry) => entry.value > 0)
        .map((entry) => '${entry.key}:${entry.value}')
        .join(', ');
  }
  void _showSnackbar({
    required String title,
    required String message,
    required bool isError,
  }) {
    // ✅ ALTERNATIVE: Use ScaffoldMessenger (always works)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = Get.key.currentContext;
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(
                  isError ? Icons.error_outline : Icons.check_circle_outline,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(message),
                    ],
                  ),
                ),
              ],
            ),
            backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(16),
            duration: const Duration(seconds: 3),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      }
    });
  }
}