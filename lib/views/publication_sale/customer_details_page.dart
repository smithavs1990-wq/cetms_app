// customer_details_page.dart - Fixed Version
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controllers/publications_details.dart';

class CustomerDetailsWidget extends StatelessWidget {
  final PublicationSaleController controller;

  const CustomerDetailsWidget({
    super.key,
    required this.controller,
  });

  // FIXED: Match the values that come from API
  final List<String> countryOptions = const [
    'India',
    'OutsideIndia', // Changed from 'Outside India' to match API
  ];

  // Complete list of Indian states
  final List<String> indianStates = const [
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chhattisgarh',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jammu and Kashmir',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal'
  ];

  // Kerala districts
  final List<String> keralaDistricts = const [
    'Thiruvananthapuram',
    'Kollam',
    'Pathanamthitta',
    'Alappuzha',
    'Kottayam',
    'Idukki',
    'Ernakulam',
    'Thrissur',
    'Palakkad',
    'Malappuram',
    'Kozhikode',
    'Wayanad',
    'Kannur',
    'Kasaragod'
  ];

  // Helper method to display user-friendly country name
  String getCountryDisplayName(String value) {
    if (value == 'OutsideIndia') return 'Outside India';
    return value;
  }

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
            _buildSectionHeader('Customer Details', Icons.person_outline, isSmallScreen),
            const SizedBox(height: 16),
            if (isSmallScreen)
              ..._buildSmallScreenForm()
            else
              ..._buildLargeScreenForm(),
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

  List<Widget> _buildSmallScreenForm() {
    return [
      // Country Dropdown
      Obx(() => _buildDropdown(
        'Select Country',
        controller.selectedCountry.value,
        countryOptions, // Use the fixed list
            (val) => controller.setCountry(val),
        Icons.public,
      )),
      const SizedBox(height: 16),

      // State Dropdown (Shows only when India is selected)
      Obx(() {
        if (controller.selectedCountry.value == 'India') {
          return Column(
            children: [
              _buildDropdown(
                'Select State',
                controller.selectedState.value,
                indianStates,
                    (val) => controller.setState(val),
                Icons.map,
              ),
              const SizedBox(height: 16),
            ],
          );
        }
        return const SizedBox.shrink();
      }),

      // District Dropdown (Shows only when Kerala is selected)
      Obx(() {
        if (controller.selectedState.value == 'Kerala') {
          return Column(
            children: [
              _buildDropdown(
                'Select District',
                controller.selectedDistrict.value,
                keralaDistricts,
                    (val) => controller.setDistrict(val),
                Icons.location_city,
              ),
              const SizedBox(height: 16),
            ],
          );
        }
        return const SizedBox.shrink();
      }),

      // Email Field (Mandatory when print bill is disabled)
      Obx(() => _buildFormTextField(
        controller.printBill.value ? 'Email (Optional)' : 'Email *',
        controller.emailController,
        icon: Icons.email_outlined,
        isMandatory: !controller.printBill.value,
        keyboardType: TextInputType.emailAddress,
      )),
      const SizedBox(height: 16),

      // Mobile Number Field (Always Optional)
      _buildFormTextField(
        'Mobile Number (Optional)',
        controller.mobileController,
        isNumber: true,
        icon: Icons.phone_outlined,
        isMandatory: false,
      ),
    ];
  }

  List<Widget> _buildLargeScreenForm() {
    return [
      // Country, State, District in a Row
      Obx(() => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _buildDropdown(
              'Select Country',
              controller.selectedCountry.value,
              countryOptions, // Use the fixed list
                  (val) => controller.setCountry(val),
              Icons.public,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildDropdown(
              'Select State',
              controller.selectedState.value,
              indianStates,
                  (val) => controller.setState(val),
              Icons.map,
              enabled: controller.selectedCountry.value == 'India',
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildDropdown(
              'Select District',
              controller.selectedDistrict.value,
              keralaDistricts,
                  (val) => controller.setDistrict(val),
              Icons.location_city,
              enabled: controller.selectedState.value == 'Kerala',
            ),
          ),
        ],
      )),
      const SizedBox(height: 16),

      // Email and Mobile in a Row
      Obx(() => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _buildFormTextField(
              controller.printBill.value ? 'Email (Optional)' : 'Email *',
              controller.emailController,
              icon: Icons.email_outlined,
              isMandatory: !controller.printBill.value,
              keyboardType: TextInputType.emailAddress,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildFormTextField(
              'Mobile Number (Optional)',
              controller.mobileController,
              isNumber: true,
              icon: Icons.phone_outlined,
              isMandatory: false,
            ),
          ),
        ],
      )),
    ];
  }
  Widget _buildDropdown(
      String label,
      String? value,
      List<String> items,
      Function(String?) onChanged,
      IconData icon, {
        bool enabled = true,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: enabled ? Colors.black87 : Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: value,
          decoration: InputDecoration(
            filled: true,
            fillColor: enabled ? Colors.white : Colors.grey[100],
            prefixIcon: Icon(
              icon,
              color: enabled ? const Color(0xFF17a2b8) : Colors.grey,
              size: 20,
            ),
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
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          items: items.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                // Display user-friendly name for country dropdown
                label.contains('Country') ? getCountryDisplayName(item) : item,
                style: const TextStyle(fontSize: 14),
              ),
            );
          }).toList(),
          onChanged: enabled ? onChanged : null,
          hint: Text(
            '-- Select ${label.split(' ').last} --',
            style: TextStyle(color: Colors.grey[400]),
          ),
          icon: Icon(
            Icons.arrow_drop_down,
            color: enabled ? const Color(0xFF17a2b8) : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildFormTextField(
      String label,
      TextEditingController textController, {
        bool isNumber = false,
        bool isMandatory = false,
        IconData? icon,
        TextInputType? keyboardType,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isMandatory ? Colors.black87 : Colors.grey[700],
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: textController,
          keyboardType: keyboardType ?? (isNumber ? TextInputType.number : TextInputType.text),
          inputFormatters: isNumber
              ? [
            FilteringTextInputFormatter.allow(RegExp(r'^\d*')),
            LengthLimitingTextInputFormatter(10),
          ]
              : null,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            prefixIcon: icon != null
                ? Icon(icon, color: const Color(0xFF17a2b8), size: 20)
                : null,
            suffixIcon: isMandatory
                ? const Icon(Icons.star, color: Colors.red, size: 12)
                : null,
            hintText: isNumber ? 'Enter 10-digit number' : 'Enter email address',
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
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
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          validator: (value) {
            if (isMandatory && (value == null || value.trim().isEmpty)) {
              return label.contains('Email') ? 'Email is required' : 'This field is required';
            }

            // Email validation if field has content
            if (label.contains('Email') && value != null && value.trim().isNotEmpty) {
              String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
              RegExp regex = RegExp(emailPattern);
              if (!regex.hasMatch(value)) {
                return 'Enter a valid email address';
              }
            }

            // Mobile validation if field has content
            if (isNumber && value != null && value.trim().isNotEmpty) {
              RegExp regex = RegExp(r'^[0-9]{10}$');
              if (!regex.hasMatch(value)) {
                return 'Enter a valid 10-digit mobile number';
              }
            }

            return null;
          },
        ),
      ],
    );
  }
}