import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../resources/styles/colors.dart';
import '../../resources/widgets/textformfield_widget.dart';
import '../../controllers/dropdown_controller.dart';
import '../../controllers/login_api.dart';

class VisitorDetails extends StatelessWidget {
  VisitorDetails({super.key});

  final LoginController loginController = Get.put(LoginController());
  final DropdownController dropdownController = Get.put(DropdownController());

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final padding = size.width * 0.04;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: padding),
      child: Card(
        elevation: 4,
        shadowColor: AppColour.archaeologyColor.withValues(alpha:0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [Colors.white, Colors.grey[50]!],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: EdgeInsets.all(padding * 1.2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(size),
              SizedBox(height: size.height * 0.025),
              _buildNameField(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildEmailField(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildPhoneField(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildCountryDropdown(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildStateDropdown(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildDistrictDropdown(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildIdProofDropdown(size, padding),
              SizedBox(height: size.height * 0.02),
              _buildIdProofNumberField(size, padding),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Size size) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColour.archaeologyColor.withValues(alpha:0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.person_outline,
            color: AppColour.archaeologyColor,
            size: size.width * 0.06,
          ),
        ),
        SizedBox(width: size.width * 0.03),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Visitor Details',
              style: TextStyle(
                fontSize: size.width * 0.048,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: size.height * 0.003),
            Text(
              'Please provide your information',
              style: TextStyle(
                fontSize: size.width * 0.035,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNameField(Size size, double padding) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Full Name', Icons.person, size),
        SizedBox(height: size.height * 0.008),
        CustomTextFormField(
          labelText: '',
          hintText: 'Enter your full name',
          controller: loginController.nameController,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
            LengthLimitingTextInputFormatter(80),
          ],
        ),
      ],
    );
  }

  Widget _buildEmailField(Size size, double padding) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Email Address', Icons.email_outlined, size),
        SizedBox(height: size.height * 0.008),
        CustomTextFormField(
          labelText: '',
          hintText: 'example@email.com',
          controller: loginController.emailController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Email is required';
            }
            String emailPattern =
                r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
            RegExp regex = RegExp(emailPattern);
            if (!regex.hasMatch(value)) {
              return 'Enter a valid email address';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildPhoneField(Size size, double padding) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Phone Number', Icons.phone_outlined, size),
        SizedBox(height: size.height * 0.008),
        CustomTextFormField(
          labelText: '',
          hintText: 'Enter 10-digit number',
          controller: loginController.phoneController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Phone number is required';
            }
            RegExp regex = RegExp(r'^[0-9]{10}$');
            if (!regex.hasMatch(value)) {
              return 'Enter a valid 10-digit phone number';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildFieldLabel(String label, IconData icon, Size size) {
    return Row(
      children: [
        Icon(icon, size: size.width * 0.045, color: AppColour.archaeologyColor),
        SizedBox(width: size.width * 0.02),
        Text(
          label,
          style: TextStyle(
            fontSize: size.width * 0.04,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildCountryDropdown(Size size, double padding) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('Country', Icons.public, size),
        SizedBox(height: size.height * 0.008),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha:0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                horizontal: size.width * 0.04,
                vertical: size.height * 0.015,
              ),
              border: InputBorder.none,
              hintText: 'Select country',
              hintStyle: TextStyle(color: Colors.grey[400]),
            ),
            items: const ['India', 'Outside India']
                .map((country) => DropdownMenuItem(
              value: country,
              child: Text(country),
            ))
                .toList(),
            onChanged: (value) {
              if (value != null) {
                HapticFeedback.selectionClick();
                dropdownController.selectedCountry.value = value;
                dropdownController.updateStates(value);
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStateDropdown(Size size, double padding) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel('State', Icons.location_city_outlined, size),
          SizedBox(height: size.height * 0.008),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha:0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: dropdownController.selectedCountry.value == 'India'
                ? DropdownButtonFormField<String>(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.015,
                ),
                border: InputBorder.none,
                hintText: 'Select state',
                hintStyle: TextStyle(color: Colors.grey[400]),
              ),
              initialValue: dropdownController.selectedState.value.isNotEmpty
                  ? dropdownController.selectedState.value
                  : null,
              items: [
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
              ].map((state) => DropdownMenuItem(
                value: state,
                child: Text(state),
              )).toList(),
              onChanged: (value) {
                if (value != null) {
                  HapticFeedback.selectionClick();
                  dropdownController.selectedState.value = value;
                  dropdownController.updateDistricts(value);
                }
              },
            )
                : TextFormField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.015,
                ),
                border: InputBorder.none,
              ),
              initialValue: 'Outside India',
              readOnly: true,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildDistrictDropdown(Size size, double padding) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel('District', Icons.map_outlined, size),
          SizedBox(height: size.height * 0.008),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha:0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: dropdownController.selectedCountry.value == 'India'
                ? DropdownButtonFormField<String>(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.015,
                ),
                border: InputBorder.none,
                hintText: 'Select district',
                hintStyle: TextStyle(color: Colors.grey[400]),
              ),
              initialValue: dropdownController.selectedDistrict.value.isNotEmpty
                  ? dropdownController.selectedDistrict.value
                  : null,
              items: dropdownController.districtItems
                  .map((district) => DropdownMenuItem(
                value: district,
                child: Text(district),
              ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  HapticFeedback.selectionClick();
                  dropdownController.selectedDistrict.value = value;
                }
              },
            )
                : TextFormField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.015,
                ),
                border: InputBorder.none,
              ),
              initialValue: 'Outside India',
              readOnly: true,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
        ],
      );
    });
  }

  Widget _buildIdProofDropdown(Size size, double padding) {
    return Obx(() {
      List<String> idProofOptions =
      dropdownController.selectedCountry.value == 'India'
          ? ['Aadhaar', 'Pancard', 'Voter ID', 'Driving License', 'Passport']
          : ['Passport'];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFieldLabel('ID Proof Type', Icons.badge_outlined, size),
          SizedBox(height: size.height * 0.008),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[300]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha:0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: DropdownButtonFormField<String>(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.04,
                  vertical: size.height * 0.015,
                ),
                border: InputBorder.none,
                hintText: 'Select ID proof',
                hintStyle: TextStyle(color: Colors.grey[400]),
              ),
              initialValue: dropdownController.selectedIdProof.value.isNotEmpty
                  ? dropdownController.selectedIdProof.value
                  : null,
              items: idProofOptions
                  .map((idProof) => DropdownMenuItem(
                value: idProof,
                child: Text(idProof),
              ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  HapticFeedback.selectionClick();
                  dropdownController.selectedIdProof.value = value;
                }
              },
            ),
          ),
        ],
      );
    });
  }

  Widget _buildIdProofNumberField(Size size, double padding) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildFieldLabel('ID Proof Number', Icons.confirmation_number_outlined, size),
        SizedBox(height: size.height * 0.008),
        CustomTextFormField(
          labelText: '',
          hintText: 'Enter ID proof number',
          controller: loginController.idProofController,
        ),
      ],
    );
  }
}