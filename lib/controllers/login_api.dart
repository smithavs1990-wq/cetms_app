import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import '../models/login_details.dart';
import '../resources/constants/constants.dart';
import '../resources/encrypt/encryption.dart';
import '../resources/widgets/validations.dart';
import 'api_call_reuse.dart';
class LoginController extends GetxController {
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  bool isExpanded1 = false;
  bool isExpanded2 = false;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController idProofController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final APISecurity apiSecurity = APISecurity();
  var obscureText = true.obs;
  var isLoading = false.obs;
  var autoValidateMode = AutovalidateMode.disabled.obs;
  RxList<States> stateList = <States>[].obs;
  RxString selectedState = ''.obs;
  var isLoadings = true.obs;
  var states = <dynamic>[].obs;
  var email = ''.obs;
  var password = ''.obs;
  var sessionkey = sessionKey;
  var sessioniv = sessionIV;
  var isLoading1 = true.obs;

  // Dashboard reactive values
  var ticketsSoldToday = 0.obs;
  var visitorsToday = 0.obs;
  var revenueToday = 0.0.obs;
  var lastUpdatedAt = ''.obs;

  void setEmail(String value) {
    email.value = value;
  }

  void setPassword(String value) {
    password.value = value;
  }
  void togglePasswordVisibility() {
    obscureText.value = !obscureText.value;
  }
  // Helper method to safely show snackbar
  void _showSnackbar(String title, String message) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = Get.key.currentContext;
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(
                  title.toLowerCase().contains('error') || title.toLowerCase().contains('invalid')
                      ? Icons.error_outline
                      : Icons.check_circle_outline,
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
            backgroundColor: title.toLowerCase().contains('error') || title.toLowerCase().contains('invalid')
                ? Colors.red.shade600
                : Colors.green.shade600,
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

  Future<void> login() async {
    autoValidateMode.value = AutovalidateMode.onUserInteraction;

    final usernameError = FormValidators.validateUsername(emailController.text);
    final passwordError = FormValidators.validatePassword(passwordController.text);

    if (usernameError != null) {
      _showSnackbar("Invalid Username", usernameError);
      return;
    }

    if (passwordError != null) {
      _showSnackbar("Invalid Password", passwordError);
      return;
    }
    isLoading.value = true;
    try {
      final result = await authenticateUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );
      isLoading.value = false; // ✅ VERY IMPORTANT
      if (result['status'] == 1) {
        await secureStorage.write(key: 'email', value: emailController.text);
        await secureStorage.write(key: 'password', value: passwordController.text);
        LoginDetails loginDetails = LoginDetails.fromJson(result);
        email.value = emailController.text;
        password.value = passwordController.text;
        isLoadings.value = true;
        stateList.assignAll(loginDetails.data?.states ?? []);
        if (stateList.isNotEmpty) {
          selectedState.value = stateList.first.stateName ?? '';
        }
        isLoadings.value = false;
        // Show success message BEFORE navigation
        _showSnackbar("Success", result['message'].toString());
        // Add a small delay to let snackbar appear
        await Future.delayed(const Duration(milliseconds: 500));
        // Then navigate
        await Get.offAllNamed('/dashboard_view', arguments: {
          'name': loginDetails.data?.name,
          'office': loginDetails.data?.officeName,
          'role': loginDetails.data?.roleName,
          'officeId': loginDetails.data?.officeId,
          'states': loginDetails.data?.states ?? [],
          'districts': loginDetails.data?.districts ?? [],
          'ticketSoldToday': loginDetails.data?.chartData?.ticketsSoldToday ?? [],
          'visitorsToday': loginDetails.data?.chartData?.visitorsToday ?? [],
          'revenueToday': loginDetails.data?.chartData?.revenueToday ?? [],
          'lastUpdatedAt': loginDetails.data?.chartData?.lastUpdatedAt ?? [],
          'showSuccessMessage': true,  // Add this
          'successMessage': result['message'].toString(),  // Add this
        });
      } else {
        _showSnackbar("Error", result['message'] ?? 'Login failed');
      }
    } catch (e) {
      isLoading.value = false;
      isLoadings.value = false;
      _showSnackbar("Error", e.toString());
    }
  }
  Future<Map<String, dynamic>> authenticateUser(
      String email, String password) async {
    Map<String, dynamic> sessionData = {
      'username': email,
      'password': password,
    };

    final result = await callApi(
      apiUrl: loginUrl,
      sessionData: sessionData,
      saveToken: true,
    );
    return result;
  }

}