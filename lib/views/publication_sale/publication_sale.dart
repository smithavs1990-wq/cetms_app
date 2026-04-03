// ============================================
// FILE 1: publication_sale_page.dart (MAIN PAGE)
// ============================================
import 'package:cetms_app/views/publication_sale/payment_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/publications_details.dart';
import '../../models/publication_model.dart';
import 'customer_details_page.dart';


class PublicationSalePage extends StatelessWidget {
  PublicationSalePage({super.key});

  final PublicationSaleController controller = Get.put(PublicationSaleController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(isSmallScreen),
      body: Obx(() {
        if (controller.isLoadingPublications.value) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF17a2b8)),
            ),
          );
        }

        if (controller.publicationError.value != null) {
          return _buildErrorState(isSmallScreen);
        }

        return _buildContent(isSmallScreen);
      }),
    );
  }

  Widget _buildErrorState(bool isSmallScreen) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Failed to load publications',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            controller.publicationError.value!,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => controller.fetchPublicationDetails(),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(bool isSmallScreen) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          _buildHeader(isSmallScreen),
          Padding(
            padding: EdgeInsets.all(isSmallScreen ? 12 : 24),
            child: Column(
              children: [
                // Publications Section Card
                Card(
                  elevation: 4,
                  shadowColor: const Color(0xFF17a2b8).withValues(alpha: 0.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(isSmallScreen ? 16 : 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSectionHeader(
                          'Publications',
                          Icons.library_books,
                          isSmallScreen,
                        ),
                        const SizedBox(height: 16),
                        ...controller.publications.asMap().entries.map((entry) {
                          return _buildPublicationItem(
                            entry.value,
                            entry.key,
                            isSmallScreen,
                          );
                        }),
                        const SizedBox(height: 20),
                        _buildAddPublicationAndTotal(isSmallScreen),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: isSmallScreen ? 16 : 24),
                // Customer Details Widget (Separate)
                CustomerDetailsWidget(controller: controller),
                SizedBox(height: isSmallScreen ? 16 : 24),
                // Payment Details Widget (Separate)
                PaymentDetailsWidget(controller: controller),
              ],
            ),
          ),
          SizedBox(height: isSmallScreen ? 16 : 24),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(bool isSmallScreen) {
    return AppBar(
      backgroundColor: const Color(0xFF17a2b8),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        onPressed: () {
          HapticFeedback.lightImpact();
          Get.back();
        },
      ),
      title: Text(
        'Publication Sale',
        style: TextStyle(
          fontSize: isSmallScreen ? 18 : 22,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildHeader(bool isSmallScreen) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 20 : 32),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF17a2b8), Color(0xFF138496)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF17a2b8),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha:0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.receipt_long,
              size: isSmallScreen ? 28 : 36,
              color: Colors.white,
            ),
          ),
          SizedBox(width: isSmallScreen ? 12 : 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Generate Publication Bill',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 20 : 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
                SizedBox(height: isSmallScreen ? 4 : 6),
                Text(
                  'Create a new publication sale invoice',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 13 : 15,
                    color: Colors.white.withValues(alpha:0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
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
          child: Icon(
            icon,
            color: const Color(0xFF17a2b8),
            size: isSmallScreen ? 20 : 24,
          ),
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
  Widget _buildPublicationItem(PublicationItem item, int index, bool isSmall) {
    return Obx(() {
      final currentItem = controller.publications[index];

      return Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 2,
        shadowColor: Colors.grey.withValues(alpha:0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.grey[200]!),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [Colors.white, Colors.grey[50]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(isSmall ? 12 : 16),
            child: Column(
              children: [
                // Header with delete button
                if (controller.publications.length > 1)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF17a2b8).withValues(alpha:0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Publication ${index + 1}',
                            style: const TextStyle(
                              color: Color(0xFF17a2b8),
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            controller.removePublication(index);
                          },
                          icon: const Icon(Icons.delete_outline),
                          color: Colors.red,
                          iconSize: 20,
                          tooltip: 'Remove',
                        ),
                      ],
                    ),
                  ),

                // Publication Dropdown (Full Width)
                _buildPublicationDropdown(currentItem, index),
                const SizedBox(height: 12),

                // Responsive Layout based on screen size
                if (isSmall)
                  _buildSmallScreenLayout(currentItem, index)
                else
                  _buildLargeScreenLayout(currentItem, index),
              ],
            ),
          ),
        ),
      );
    });
  }
  // Update _buildSmallScreenLayout to pass maxStock
  Widget _buildSmallScreenLayout(PublicationItem currentItem, int index) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildReadOnlyTextDisplay(
                'MRP (₹)',
                currentItem.mrp.toStringAsFixed(2),
                icon: Icons.currency_rupee,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildEditableTextField(
                'Copies',
                currentItem.copies.toString(),
                    (val) => controller.updatePublicationCopies(
                  index,
                  int.tryParse(val) ?? 1,
                ),
                isNumber: true,
                icon: Icons.format_list_numbered,
                maxStock: currentItem.availableStock,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF17a2b8).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF17a2b8).withValues(alpha: 0.3)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.calculate, color: Color(0xFF17a2b8), size: 20),
                  const SizedBox(width: 8),
                  const Text(
                    'Total Amount:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ],
              ),
              Text(
                '₹${currentItem.totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Color(0xFF17a2b8),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
// Update _buildLargeScreenLayout to pass maxStock
  Widget _buildLargeScreenLayout(PublicationItem currentItem, int index) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: _buildReadOnlyTextDisplay(
            'MRP (₹)',
            currentItem.mrp.toStringAsFixed(2),
            icon: Icons.currency_rupee,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: _buildEditableTextField(
            'Copies',
            currentItem.copies.toString(),
                (val) => controller.updatePublicationCopies(
              index,
              int.tryParse(val) ?? 1,
            ),
            isNumber: true,
            icon: Icons.format_list_numbered,
            maxStock: currentItem.availableStock,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF17a2b8).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF17a2b8).withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '₹${currentItem.totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Color(0xFF17a2b8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildPublicationDropdown(PublicationItem item, int index) {
    return Obx(() {
      final currentItem = controller.publications[index];
      final remainingStock = currentItem.availableStock - currentItem.copies;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Select Publication',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              if (currentItem.id.isNotEmpty && currentItem.availableStock > 0)
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: remainingStock > 10
                          ? Colors.green.withValues(alpha: 0.1)
                          : remainingStock > 0
                          ? Colors.orange.withValues(alpha: 0.1)
                          : Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: remainingStock > 10
                            ? Colors.green
                            : remainingStock > 0
                            ? Colors.orange
                            : Colors.red,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          remainingStock > 0
                              ? Icons.inventory_2_outlined
                              : Icons.warning_amber,
                          size: 14,
                          color: remainingStock > 10
                              ? Colors.green
                              : remainingStock > 0
                              ? Colors.orange
                              : Colors.red,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '$remainingStock left',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: remainingStock > 10
                                  ? Colors.green
                                  : remainingStock > 0
                                  ? Colors.orange
                                  : Colors.red,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: currentItem.id.isEmpty ? null : currentItem.id,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.book, color: Color(0xFF17a2b8), size: 20),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(color: Color(0xFF17a2b8), width: 2),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              isDense: true,
            ),
            isExpanded: true,
            items: controller.availablePublications.map((pub) {
              // Check if publication is already selected
              final isSelected = controller.publications.any(
                      (item) => item.id == pub.id && item.id != currentItem.id
              );
              return DropdownMenuItem(
                value: pub.id,
                enabled: !isSelected && pub.availableStock > 0,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        pub.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isSelected || pub.availableStock == 0
                              ? Colors.grey
                              : Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    if (isSelected)
                      const Padding(
                        padding: EdgeInsets.only(left: 8),
                        child: Icon(Icons.check_circle, color: Colors.grey, size: 16),
                      ),
                    if (pub.availableStock == 0)
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: Colors.red, width: 0.5),
                          ),
                          child: const Text(
                            'Out of Stock',
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                HapticFeedback.selectionClick();
                controller.updatePublicationSelection(index, value);
              }
            },
            hint: const Text('-- Select Publication --', style: TextStyle(fontSize: 14)),
            icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF17a2b8)),
          ),
        ],
      );
    });
  }
  Widget _buildAddPublicationAndTotal(bool isSmallScreen) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                HapticFeedback.mediumImpact();
                controller.addPublication();
              },
              icon: const Icon(Icons.add_circle_outline),
              label: Text(isSmallScreen ? 'Add More' : 'Add Another Publication'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF138496),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 16 : 24,
                  vertical: isSmallScreen ? 12 : 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 2,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: EdgeInsets.all(isSmallScreen ? 16 : 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF17a2b8), Color(0xFF138496)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF17a2b8).withValues(alpha:0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha:0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.calculate,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Grand Total:',
                      style: TextStyle(
                        fontSize: isSmallScreen ? 16 : 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Obx(() => Text(
                  '₹${controller.grandTotal.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: isSmallScreen ? 22 : 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildReadOnlyTextDisplay(
      String label,
      String value, {
        IconData? icon,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, color: const Color(0xFF17a2b8), size: 20),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildEditableTextField(
      String label,
      String value,
      Function(String) onChanged, {
        bool isNumber = false,
        IconData? icon,
        int? maxStock,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            if (maxStock != null && maxStock > 0)
              Text(
                'Max: $maxStock',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey[600],
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          key: ValueKey('$label-$value-${maxStock ?? 0}'),
          initialValue: value,
          onChanged: onChanged,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          inputFormatters: isNumber
              ? [FilteringTextInputFormatter.digitsOnly]
              : null,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            prefixIcon: icon != null
                ? Icon(icon, color: const Color(0xFF17a2b8), size: 20)
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFF17a2b8), width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            isDense: true,
          ),
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
