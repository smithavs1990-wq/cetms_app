import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../resources/constants/constants.dart';
import '../resources/encrypt/encryption_new.dart';
import 'dashboard_controller.dart';
class ScannerController extends GetxController{
  final DashboardController dashController = Get.put(DashboardController());
  Future<Map<String, dynamic>> scannerVerification({
    required String value,
  }) async {
    Map<String, dynamic> sessionData = {
      'ticket_signature':value,
      'office_id': dashController.officeId,
    };
    try {
      final url = Uri.parse(scannerVerify);
      String encryptedData = EncryptionHelper.encryptData(
          sessionData, sessionKey, sessionIV);
      var response = await http.post(url, body: {
        "encrypted_data": encryptedData,
      });
      if (response.statusCode == 200) {
        final responseJson = jsonDecode(response.body);
        final decryptedResponse = EncryptionHelper.decryptData(
          responseJson['data'], sessionKey, sessionIV,
        );
        final parsedDecryptedResponse = jsonDecode(decryptedResponse);
        return parsedDecryptedResponse;
      } else {
        throw Exception("Failed to fetch tickets details: ${response.body}");
      }
    } catch (e) {
      throw Exception("Error occurred while fetching tickets details: $e");
    }
  }
}