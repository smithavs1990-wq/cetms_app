import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import '../models/ticket_generated_data.dart';
import '../resources/constants/constants.dart';
import '../resources/encrypt/encryption_new.dart';
import 'dashboard_controller.dart';
import 'dropdown_controller.dart';
import 'group_ticketing_controller.dart';
import 'login_api.dart';
const int kLineChars = 42;
class TicketController extends GetxController {
  var isLoading = true.obs;
  var isLoading1 = false.obs;
  var entryTickets = [].obs;
  var ticketCounts = <String, int>{}.obs;
  var ticketRates = <String, double>{}.obs;
  var otherEntryTickets = [].obs;
  var isChecked = true.obs;
  var sessionkey = sessionKey;
  var sessioniv = sessionIV;
  var isPrintNeeded = false.obs;

  final DropdownController dropdownController = Get.put(DropdownController());
  final LoginController loginController = Get.put(LoginController());
  final DashboardController dashController = Get.put(DashboardController());
  final GroupTicketingController controller =
  Get.put(GroupTicketingController());
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();
  RxString paymentMethod = "Cash".obs; // Default payment method
  void toggleCheckBox(bool value) {
    isChecked.value = value; // Update the value
  }
  var ticketData = Rxn<TicketData>();
  void setTicketData(Map<String, dynamic> json) {
    ticketData.value = TicketData.fromJson(json);
  }

  @override
  void onInit() {
    super.onInit();
    fetchTicketDetails('', '');
  }
  Future<void> fetchTicketDetails(String email, String password) async {
    final email = await secureStorage.read(key: 'email');
    final password = await secureStorage.read(key: 'password');
    Map<String, dynamic> sessionData;
    sessionData = {
      'username': email,
      'password': password,
    };
    isLoading.value = true;
    isLoading1.value = true;
    try {
      final url = Uri.parse(loginUrl);
      String encryptedData =
      EncryptionHelper.encryptData(sessionData, sessionKey, sessionIV);
      var response = await http.post(url, body: {
        "encrypted_data": encryptedData,
      });
      if (response.statusCode == 200) {
        final responseJson = jsonDecode(response.body);
        final decryptedResponse = EncryptionHelper.decryptData(
            responseJson['data'], sessionKey, sessionIV);
        final parsedDecryptedResponse = jsonDecode(decryptedResponse);
        var tickets = parsedDecryptedResponse['data']['museum_tickets']
            .where((ticket) => ticket['ticket_type_category'] == "Entry")
            .toList();
        entryTickets.assignAll(tickets);
        var otherTickets = parsedDecryptedResponse['data']['museum_tickets']
            .where((ticket) => ticket['ticket_type_category'] == "Other Entry")
            .toList();
        otherEntryTickets.assignAll(otherTickets);
        for (var ticket in tickets) {
          String ticketType = ticket['ticket_type'];
          ticketCounts[ticketType] = 0;
          ticketRates[ticketType] = ticket['ticket_rate'].toDouble();
        }
        for (var ticket in otherTickets) {
          String ticketType = ticket['ticket_type'];
          ticketCounts[ticketType] = 0;
          ticketRates[ticketType] = ticket['ticket_rate'].toDouble();
        }
        isLoading.value = false;
        isLoading1.value = false;
        return jsonDecode(decryptedResponse);
      } else {
        throw Exception("Failed to fetch tickets: ${response.body}");
      }
    } catch (e) {
      throw Exception("Error occurred while fetching tickets: $e");
    }
  }

  double getTotalAmount() {
    double total = 0.0;
    ticketCounts.forEach((ticketType, count) {
      total += count * (ticketRates[ticketType] ?? 0.0);
    });
    return total;
  }

  bool isAnyTicketSelected() {
    return ticketCounts.values.any((count) => count > 0);
  }
  List<int> getSelectedEntryTicketIds() {
    return entryTickets
        .where((ticket) => ticketCounts[ticket['ticket_type']]! > 0)
        .map((ticket) =>
    ticket['ticket_type_id'] as int) // Assuming `id` is the ticket ID
        .toList();
  }

  List<int> getSelectedOtherTicketIds() {
    return otherEntryTickets
        .where((ticket) => ticketCounts[ticket['ticket_type']]! > 0)
        .map((ticket) =>
    ticket['ticket_type_id'] as int) // Assuming `id` is the ticket ID
        .toList();
  }
  Future<Map<String, dynamic>> callGenerateTicketApi({
    required List<int> ticketId,
    required List<int> ticketOtherId,
    String? email,
    String? phoneNumber,
    required List<Map<String, dynamic>> selectedTickets,
    required String paymentMethod,
  }) async {
    Map<String, dynamic> sessionData = {
      'group_ticket': controller.selectedOption.value,
      'ticket_id': ticketId,
      'ticket_other_id': ticketOtherId,
      'ticket_count': selectedTickets,
      'grand_total_amount': getTotalAmount().toStringAsFixed(2),
      'name': loginController.nameController.text,
      'email': loginController.emailController.text,
      'mobile': loginController.phoneController.text,
      'country': dropdownController.selectedCountry.value,
      'state': dropdownController.selectedState.value,
      'district': dropdownController.selectedDistrict.value,
      'idProof': dropdownController.selectedIdProof.value,
      'idProofNo': loginController.idProofController.text,
      'transaction_type': paymentMethod,
      'user_name': dashController.name,
      'office_id': dashController.officeId.toString(),
      'print': isPrintNeeded.value,
    };
    try {
      final url = Uri.parse(ticketGenerate);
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
        ticketData.value = TicketData.fromJson(parsedDecryptedResponse);
        return parsedDecryptedResponse;
      } else {
        throw Exception("Failed to fetch tickets details: ${response.body}");
      }
    } catch (e) {
      throw Exception("Error occurred while fetching tickets details: $e");
    }
  }
  Future<Uint8List> loadAndResizeAssetPng(String path, {int maxWidth = 200, int maxHeight = 200}) async {
    final data = await rootBundle.load(path);
    final bytes = data.buffer.asUint8List();
    // Decode
    final decoded = img.decodeImage(bytes)!;

    // Resize while keeping aspect ratio
    final resized = img.copyResize(decoded, width: maxWidth, height: maxHeight);
    // Encode back to PNG
    return Uint8List.fromList(img.encodePng(resized));
  }
}
