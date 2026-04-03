// controllers/publication_sale_controller.dart
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/publication_model.dart';
import '../resources/constants/constants.dart';
import '../resources/encrypt/encryption_new.dart';
import 'dashboard_controller.dart';

class PublicationSaleController extends GetxController {
  // Observable lists and variables
  final publications = <PublicationItem>[].obs;
  final availablePublications = <Publication>[].obs;
  final isLoadingPublications = true.obs;
  final publicationError = Rx<String?>(null);

  final selectedCountry = Rx<String?>(null);
  final selectedState = Rx<String?>(null);
  final selectedDistrict = Rx<String?>(null);
  final transactionMode = 'Cash'.obs;
  final printBill = false.obs;
  final DashboardController dashController = Get.put(DashboardController());
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final isLoadingBill = false.obs;
  final paymentReference = ''.obs;
  final billResponse = Rx<Map<String, dynamic>?>(null);

  // Computed property
  double get grandTotal {
    return publications.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  @override
  void onInit() {
    super.onInit();
    // Initialize with one empty publication
    publications.add(PublicationItem(
      id: '',
      name: '',
      mrp: 0.0,
      copies: 1,
    ));
    fetchPublicationDetails();
  }

  Future<void> fetchPublicationDetails() async {
    try {
      isLoadingPublications.value = true;
      publicationError.value = null;
      final officeId = dashController.officeId.toString();
      Map<String, dynamic> sessionData = {
        'office_id': officeId,
      };

      final url = Uri.parse(publicationList);
      String encryptedData = EncryptionHelper.encryptData(
          sessionData, sessionKey, sessionIV);
      var response = await http.post(
        url,
        body: {
          "encrypted_data": encryptedData,
        },
      );
      if (response.statusCode == 200) {
        final responseJson = jsonDecode(response.body);
        final decryptedData = EncryptionHelper.decryptData(
            responseJson['data'], sessionKey, sessionIV);
        final parsedDecryptedResponse = jsonDecode(decryptedData);

        // Parse publications from response
        if (parsedDecryptedResponse is Map &&
            parsedDecryptedResponse.containsKey('data') &&
            parsedDecryptedResponse['data'] is Map &&
            parsedDecryptedResponse['data'].containsKey('publications')) {
          List<
              dynamic> publicationsList = parsedDecryptedResponse['data']['publications'];

          // Use the fromJson method for cleaner parsing
          availablePublications.value = publicationsList
              .map((pub) => Publication.fromJson(pub))
              .toList();
        } else {
          throw Exception("Invalid response format");
        }
        isLoadingPublications.value = false;
      } else {
        throw Exception("Failed to fetch publications: ${response.statusCode}");
      }
    } catch (e) {
      publicationError.value = e.toString();
      isLoadingPublications.value = false;
      _showSnackbar('Failed to load publications: $e','Validation Error');
    }
  }

  // Enhanced addPublication with validation
  void addPublication() {
    // Check if the last publication is filled
    if (publications.isNotEmpty) {
      final lastPub = publications.last;

      if (lastPub.id.isEmpty) {
        _showSnackbar(
            'Please select a publication before adding another',
            'Incomplete Entry'
        );
        return;
      }

      if (lastPub.copies <= 0) {
        _showSnackbar(
            'Please enter valid number of copies',
            'Invalid Copies'
        );
        return;
      }
    }

    // Add new publication
    publications.add(PublicationItem(
      id: '',
      name: '',
      mrp: 0.0,
      copies: 1,
    ));

    _showSnackbar(
        'New publication added. Please fill the details.',
        'Success'
    );
  }

  void removePublication(int index) {
    if (publications.length > 1) {
      publications.removeAt(index);
    }
  }
  void updatePublicationSelection(int index, String publicationId) {
    final selectedPub = availablePublications.firstWhere(
          (pub) => pub.id == publicationId,
      orElse: () =>
          Publication(
              id: '',
              name: '',
              mrp: 0.0,
              availableStock: 0
          ),
    );

    if (selectedPub.id.isNotEmpty) {
      // Check if this publication is already selected in another row
      final alreadySelected = publications
          .asMap()
          .entries
          .any(
              (entry) => entry.key != index && entry.value.id == publicationId
      );

      if (alreadySelected) {
        _showSnackbar(
            '${selectedPub.name} is already added',
            'Duplicate Entry'
        );
        return;
      }

      // Check if stock is available
      if (selectedPub.availableStock <= 0) {
        _showSnackbar(
            '${selectedPub.name} is out of stock',
            'No Stock Available'
        );
        return;
      }

      // Update the publication item
      publications[index] = PublicationItem(
        id: selectedPub.id,
        name: selectedPub.name,
        mrp: selectedPub.mrp,
        copies: 1,
        // Always start with 1 copy
        availableStock: selectedPub.availableStock,
      );
      publications.refresh();
    } else {

    }
  }

  void updatePublicationName(int index, String name) {
    publications[index].name = name;
    publications.refresh();
  }

  void updatePublicationMrp(int index, double mrp) {
    publications[index].mrp = mrp;
    publications.refresh();
  }

  // Enhanced updatePublicationCopies with stock validation
  void updatePublicationCopies(int index, int copies) {
    final currentItem = publications[index];

    // Check if publication is selected
    if (currentItem.id.isEmpty) {
      _showSnackbar(
          'Please select a publication first',
          'No Publication Selected'
      );
      publications[index].copies = 1;
      publications.refresh();
      return;
    }

    // Validate minimum copies
    if (copies < 1) {
      _showSnackbar(
          'Minimum 1 copy required',
          'Invalid Input'
      );
      publications[index].copies = 1;
      publications.refresh();
      return;
    }

    // Check available stock
    if (copies > currentItem.availableStock) {
      _showSnackbar(
          'Only ${currentItem.availableStock} copies available in stock',
          'Insufficient Stock'
      );
      // Set to maximum available stock
      publications[index].copies = currentItem.availableStock;
      publications.refresh();
      return;
    }

    // Update copies if all validations pass
    publications[index].copies = copies;
    publications.refresh();
  }

  void setCountry(String? country) {
    selectedCountry.value = country;
    if (country != 'India') {
      selectedState.value = null;
      selectedDistrict.value = null;
    }
  }

  void setState(String? state) {
    selectedState.value = state;
    if (state != 'Kerala') {
      selectedDistrict.value = null;
    }
  }

  void setDistrict(String? district) {
    selectedDistrict.value = district;
  }

  void setTransactionMode(String mode) {
    transactionMode.value = mode;
  }

  void togglePrintBill(bool? value) {
    printBill.value = value ?? false;
  }

  bool validateForm() {
    // Validate Publications (publication_id and no_of_copies arrays)
    if (publications.isEmpty || !publications.any((pub) => pub.copies > 0)) {
      _showSnackbar(
          'Please select at least one publication', 'Validation Error');
      return false;
    }

    // Validate each publication
    for (int i = 0; i < publications.length; i++) {
      var pub = publications[i];

      if (pub.copies > 0) {
        // publication_id.* => exists:tbl_master_publications,publication_id
        if (pub.id.isEmpty || pub.name
            .trim()
            .isEmpty) {
          _showSnackbar('Please select publication for item ${i + 1}',
              'Validation Error');
          return false;
        }

        // no_of_copies.* => required|integer|min:1
        if (pub.copies < 1) {
          _showSnackbar('Number of copies must be at least 1 for ${pub.name}',
              'Validation Error');
          return false;
        }

        // Check stock availability (business logic)
        if (pub.copies > pub.availableStock) {
          _showSnackbar(
            'Requested copies (${pub.copies}) exceed available stock (${pub
                .availableStock}) for ${pub.name}',
            'Insufficient Stock',
          );
          return false;
        }
      }
    }

    // Validate grand_total => required|numeric
    if (grandTotal <= 0) {
      _showSnackbar('Grand total must be greater than 0', 'Validation Error');
      return false;
    }

    // Validate country => nullable|string|in:India,OutsideIndia,Other Country
    if (selectedCountry.value != null && selectedCountry.value!.isNotEmpty) {
      // Normalize country value for API
      if (!['India', 'OutsideIndia', 'Other Country'].contains(
          selectedCountry.value)) {
        // Auto-correct "Outside India" to "OutsideIndia"
        if (selectedCountry.value == 'Outside India') {
          selectedCountry.value = 'OutsideIndia';
        }
      }
    } else {
      _showSnackbar('Please select country', 'Validation Error');
      return false;
    }

    // Validate state => nullable|required_if:country,India|string|max:100
    if (selectedCountry.value == 'India') {
      if (selectedState.value == null || selectedState.value!.isEmpty) {
        _showSnackbar(
            'State is required when country is India', 'Validation Error');
        return false;
      }
      if (selectedState.value!.length > 100) {
        _showSnackbar('State name too long', 'Validation Error');
        return false;
      }
    }

    // Validate district => nullable|required_if:state,Kerala|string|max:100
    if (selectedState.value == 'Kerala') {
      if (selectedDistrict.value == null || selectedDistrict.value!.isEmpty) {
        _showSnackbar(
            'District is required when state is Kerala', 'Validation Error');
        return false;
      }
      if (selectedDistrict.value!.length > 100) {
        _showSnackbar('District name too long', 'Validation Error');
        return false;
      }
    }

    // Validate email => conditional based on printed_bill
    // If printed_bill is false, email is required
    // If printed_bill is true, email is nullable
    String email = emailController.text.trim();

    if (!printBill.value) {
      // printed_bill is false, email is REQUIRED
      if (email.isEmpty) {
        _showSnackbar(
          'Email is required when print bill is not selected',
          'Email Required',
        );
        return false;
      }
    }

    // If email is provided (regardless of printed_bill), validate format
    if (email.isNotEmpty) {
      // email => email|max:255
      if (email.length > 255) {
        _showSnackbar('Email address too long', 'Validation Error');
        return false;
      }

      String emailPattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
      RegExp regex = RegExp(emailPattern);
      if (!regex.hasMatch(email)) {
        _showSnackbar('Please enter a valid email address', 'Invalid Email');
        return false;
      }
    }

    // Validate mobile => nullable|string|max:15
    String mobile = mobileController.text.trim();
    if (mobile.isNotEmpty) {
      if (mobile.length > 15) {
        _showSnackbar('Mobile number too long', 'Validation Error');
        return false;
      }

      // Optional: Add format validation for mobile
      RegExp regex = RegExp(r'^[0-9]{10}$');
      if (!regex.hasMatch(mobile)) {
        _showSnackbar(
          'Please enter a valid 10-digit mobile number or leave it empty',
          'Invalid Mobile',
        );
        return false;
      }
    }

    // Validate transaction_mode => required|string|in:cash,upi,card
    if (transactionMode.value.isEmpty) {
      _showSnackbar('Please select a transaction mode', 'Validation Error');
      return false;
    }

    String normalizedMode = transactionMode.value.toLowerCase();
    if (!['cash', 'upi', 'card'].contains(normalizedMode)) {
      // Auto-correct "Net Banking" to "card"
      if (transactionMode.value == 'Net Banking') {
        transactionMode.value = 'card';
      } else {
        _showSnackbar('Invalid transaction mode', 'Validation Error');
        return false;
      }
    }

    // Validate printed_bill => nullable|boolean
    // This is already a boolean in Dart, so no validation needed

    return true;
  }

  // Enhanced generateBill method
  void generateBill() async {
    if (!validateForm()) {
      return;
    }

    try {
      isLoadingBill.value = true;

      // Normalize transaction mode to lowercase for API
      String normalizedMode = transactionMode.value.toLowerCase();
      if (transactionMode.value == 'Net Banking') {
        normalizedMode = 'card';
      }

      // For Cash payment, directly generate bill
      if (normalizedMode == 'cash') {
        final result = await generateBillApi();

        if (result['success'] == true) {
          String billNumber = result['bill_number'] ?? 'N/A';

          _showSnackbar(
            'Bill generated successfully! Bill No: $billNumber',
            'Success',
          );

          // Handle printing if needed
          if (printBill.value) {
            // TODO: Implement printing logic
            _showSnackbar(
                'Sending bill to printer...', 'Print', isError: false);
          } else if (emailController.text
              .trim()
              .isNotEmpty) {
            _showSnackbar(
                'Bill sent to ${emailController.text.trim()}', 'Email Sent',
                isError: false);
          }

          // Reset form and navigate back
          await Future.delayed(const Duration(seconds: 2));
          resetForm();
          Get.back();
        } else {
          _showSnackbar(
            result['message'] ?? 'Failed to generate bill',
            'Error',
          );
        }
      } else {
        // For digital payments, show message
        _showSnackbar(
          'Please use the payment button to proceed with ${transactionMode
              .value} payment',
          'Info',
        );
      }
    } catch (e) {
      _showSnackbar('Failed to generate bill: ${e.toString()}', 'Error');
    } finally {
      isLoadingBill.value = false;
    }
  }
  void resetForm() {
    publications.clear();
    publications.add(PublicationItem(
      id: '',
      name: '',
      mrp: 0.0,
      copies: 1,
    ));

    selectedCountry.value = null;
    selectedState.value = null;
    selectedDistrict.value = null;
    emailController.clear();
    mobileController.clear();
    transactionMode.value = 'Cash';
    printBill.value = false;
    paymentReference.value = '';
    billResponse.value = null;
  }

  /// Get publication summary for logging/display
  String getPublicationSummary() {
    return publications
        .where((pub) => pub.copies > 0)
        .map((pub) => '${pub.name} x ${pub.copies}')
        .join(', ');
  }

  /// Get selected publication IDs array
  List<String> getSelectedPublicationIds() {
    return publications
        .where((pub) => pub.copies > 0 && pub.id.isNotEmpty)
        .map((pub) => pub.id)
        .toList();
  }

  /// Get copies array
  List<int> getSelectedCopiesArray() {
    return publications
        .where((pub) => pub.copies > 0)
        .map((pub) => pub.copies)
        .toList();
  }

  /// Prepare bill data for API (helper for debugging)
  Map<String, dynamic> prepareBillDataForApi({
    String? paymentMethod,
    String? paymentReference,
    String? paymentStatus,
  }) {
    return {
      'publication_id': getSelectedPublicationIds(),
      'no_of_copies': getSelectedCopiesArray(),
      'grand_total': grandTotal,
      'country': selectedCountry.value ?? '',
      'state': selectedState.value ?? '',
      'district': selectedDistrict.value ?? '',
      'email': emailController.text.trim(),
      'mobile': mobileController.text.trim(),
      'printed_bill': printBill.value,
      'transaction_mode': (paymentMethod ?? transactionMode.value).toLowerCase(),
      'payment_reference': paymentReference ?? '',
      'payment_status': paymentStatus ?? '',
    };
  }

  /// Show snackbar helper
  void _showSnackbar(String message, String title, {bool isError = true}) {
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
                  size: 24,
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
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        message,
                        style: const TextStyle(color: Colors.white),
                      ),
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
  Future<Map<String, dynamic>> generateBillApi({
    String? paymentMethod,
    String? paymentReference,
    String? paymentStatus,
  }) async {
    try {
      // Validate form before API call
      if (!validateForm()) {
        return {'success': false, 'message': 'Validation failed'};
      }

      final officeId = dashController.officeId.toString();

      // Prepare publication IDs array (as per Laravel validation)
      List<String> publicationIds = [];
      List<int> copiesArray = [];

      for (var pub in publications) {
        if (pub.copies > 0 && pub.id.isNotEmpty) {
          publicationIds.add(pub.id);
          copiesArray.add(pub.copies);
        }
      }

      // Ensure we have at least one publication
      if (publicationIds.isEmpty) {
        return {'success': false, 'message': 'No publications selected'};
      }

      // Prepare data according to Laravel validation rules
      Map<String, dynamic> billData = {
        'office_id':officeId,
        'publication_id': publicationIds,
        // array of IDs
        'no_of_copies': copiesArray,
        // array of copies
        'grand_total': grandTotal,
        // numeric
        'country': selectedCountry.value ?? '',
        // nullable, in:India,OutsideIndia,Other Country
        'state': selectedState.value ?? '',
        // nullable, required_if:country,India
        'district': selectedDistrict.value ?? '',
        // nullable, required_if:state,Kerala
        'email': emailController.text.trim(),
        // conditional based on printed_bill
        'mobile': mobileController.text.trim(),
        // nullable
        'printed_bill': printBill.value,
        // boolean
        'transaction_mode': (paymentMethod ?? transactionMode.value)
            .toLowerCase(),
        // in:cash,upi,card
      };
      // Add payment details if digital payment
      if (paymentMethod != null && paymentMethod.toLowerCase() != 'cash') {
        billData['payment_reference'] = paymentReference ?? '';
        billData['payment_status'] = paymentStatus ?? 'Paid';
      }
      // Encrypt data
      final url = Uri.parse(publicationSale); // Your API endpoint
      String encryptedData = EncryptionHelper.encryptData(
        billData,
        sessionKey,
        sessionIV,
      );
      // Make API call
      var response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Accept': 'application/json',
        },
        body: {
          "encrypted_data": encryptedData,
        },
      );
      if (response.statusCode == 200) {
        final responseJson = jsonDecode(response.body);
        // Check if response contains encrypted data
        if (responseJson.containsKey('data')) {
          final decryptedData = EncryptionHelper.decryptData(
            responseJson['data'],
            sessionKey,
            sessionIV,
          );
          final parsedResponse = jsonDecode(decryptedData);

          if (parsedResponse['status'] == 1 ||
              parsedResponse['success'] == true) {
            // Store bill response for later use
            billResponse.value = parsedResponse;

            return {
              'success': true,
              'message': parsedResponse['message'] ??
                  'Bill generated successfully',
              'bill_number': parsedResponse['data']?['bill_number'] ??
                  parsedResponse['data']?['bill_id'] ??
                  parsedResponse['bill_number'],
              'bill_id': parsedResponse['data']?['id'] ??
                  parsedResponse['data']?['bill_id'],
              'data': parsedResponse['data'],
              'raw_response': parsedResponse,
            };
          } else {
            return {
              'success': false,
              'message': parsedResponse['message'] ?? 'Failed to generate bill',
              'errors': parsedResponse['errors'],
            };
          }
        } else {
          // Handle non-encrypted response
          if (responseJson['status'] == 1 || responseJson['success'] == true) {
            billResponse.value = responseJson;

            return {
              'success': true,
              'message': responseJson['message'] ??
                  'Bill generated successfully',
              'bill_number': responseJson['data']?['bill_number'] ??
                  responseJson['data']?['bill_id'],
              'bill_id': responseJson['data']?['id'],
              'data': responseJson['data'],
            };
          } else {
            return {
              'success': false,
              'message': responseJson['message'] ?? 'Failed to generate bill',
              'errors': responseJson['errors'],
            };
          }
        }
      } else if (response.statusCode == 422) {
        // Validation errors
        final errorResponse = jsonDecode(response.body);
        String errorMessage = 'Validation failed';

        if (errorResponse.containsKey('errors')) {
          // Laravel validation errors format
          Map<String, dynamic> errors = errorResponse['errors'];
          errorMessage = errors.values.first[0]; // Get first error message
        } else if (errorResponse.containsKey('message')) {
          errorMessage = errorResponse['message'];
        }

        return {
          'success': false,
          'message': errorMessage,
          'errors': errorResponse['errors'],
        };
      } else {
        return {
          'success': false,
          'message': 'Server error: ${response.statusCode}',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Failed to generate bill: ${e.toString()}',
      };
    }
  }
  @override
  void onClose() {
    emailController.dispose();
    mobileController.dispose();
    super.onClose();
  }
}