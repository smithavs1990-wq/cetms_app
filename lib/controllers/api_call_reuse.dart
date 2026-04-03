import 'dart:async';
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import '../resources/constants/constants.dart';
import '../resources/encrypt/encryption_new.dart';
 const FlutterSecureStorage secureStorage = FlutterSecureStorage();
Future<Map<String, dynamic>> callApi({
  required String apiUrl,
  required Map<String, dynamic> sessionData,
  bool saveToken = false,
}) async {

  try {
    // Step 1: Encrypt the request data
    String encryptedData =
    EncryptionHelper.encryptData(sessionData, sessionKey, sessionIV);
    // Step 2: Make HTTP POST request
    final response = await http
        .post(
      Uri.parse(apiUrl),
      body: {'encrypted_data': encryptedData},
    )
        .timeout(const Duration(seconds: 15));
    // Step 3: Handle 401 Unauthorized
    if (response.statusCode == 401) {
      String message = "Invalid credentials";
      try {
        final body = jsonDecode(response.body);
        message = body['message'] ?? message;
      } catch (_) {
        // If JSON parsing fails, use default message
      }
      throw Exception(message);
    }

    // Step 4: Handle success response
    if (response.statusCode == 200) {
      // Parse the JSON response
      final responseJson = jsonDecode(response.body);
      // Check if encrypted data exists
      if (responseJson['data'] == null) {
        throw Exception("No data received from server");
      }

      // Step 5: Decrypt the response data
      // Use sessionKey and sessionIV (int values) directly
      final decryptedDataString = EncryptionHelper.decryptData(
        responseJson['data'],
        sessionKey,  // int value from constants
        sessionIV,   // int value from constants
      );
      // Step 6: Parse the decrypted data
      Map<String, dynamic> decryptedData;
      try {
        decryptedData = jsonDecode(decryptedDataString) as Map<String, dynamic>;
      } catch (e) {
        throw Exception("Invalid decrypted data format");
      }

      // Step 7: Save token if required (FROM DECRYPTED DATA, NOT responseJson)
      if (saveToken) {
        try {
          // Try multiple possible token locations in decrypted data
          String? token;

          // Pattern 1: decryptedData['token']
          if (decryptedData.containsKey('token') &&
              decryptedData['token'] != null &&
              decryptedData['token'] is String) {
            token = decryptedData['token'] as String;
          }

          // Pattern 2: decryptedData['data']['token']
          else if (decryptedData.containsKey('data') &&
              decryptedData['data'] is Map) {
            final dataMap = decryptedData['data'] as Map<String, dynamic>;
            if (dataMap.containsKey('token') &&
                dataMap['token'] != null &&
                dataMap['token'] is String) {
              token = dataMap['token'] as String;
            }
          }

          // Pattern 3: decryptedData['access_token']
          else if (decryptedData.containsKey('access_token') &&
              decryptedData['access_token'] != null &&
              decryptedData['access_token'] is String) {
            token = decryptedData['access_token'] as String;
          }

          if (token != null && token.isNotEmpty) {
            await secureStorage.write(key: 'authToken', value: token);
            // Optional: Save additional user data
            await _saveAdditionalUserData(decryptedData);
          } else {
          }
        } catch (e) {
          throw Exception("Invalid decrypted data format");
        }
      }

      // Step 8: Return the decrypted data
      return decryptedData;
    }

    // Step 9: Handle other HTTP status codes
    String errorMessage = "Server error ${response.statusCode}";
    try {
      final errorBody = jsonDecode(response.body);
      errorMessage = errorBody['message'] ?? errorMessage;
    } catch (_) {
      // If parsing fails, use default message
    }

    throw Exception(errorMessage);

  } on TimeoutException {
    throw Exception("Connection timeout. Please try again.");
  } on FormatException {
    throw Exception("Invalid data format received from server");
  } catch (e) {
    rethrow;
  }
}

/// Helper function to save additional user data
Future<void> _saveAdditionalUserData(Map<String, dynamic> decryptedData) async {
  try {
    // Save user ID
    if (decryptedData.containsKey('user_id')) {
      await secureStorage.write(
        key: 'userId',
        value: decryptedData['user_id'].toString(),
      );
    } else if (decryptedData.containsKey('id')) {
      await secureStorage.write(
        key: 'userId',
        value: decryptedData['id'].toString(),
      );
    }

    // Save username
    if (decryptedData.containsKey('username')) {
      await secureStorage.write(
        key: 'username',
        value: decryptedData['username'].toString(),
      );
    }

    // Save email
    if (decryptedData.containsKey('email')) {
      await secureStorage.write(
        key: 'userEmail',
        value: decryptedData['email'].toString(),
      );
    }

    // Save name
    if (decryptedData.containsKey('name')) {
      await secureStorage.write(
        key: 'userName',
        value: decryptedData['name'].toString(),
      );
    }

    // Save role
    if (decryptedData.containsKey('role')) {
      await secureStorage.write(
        key: 'userRole',
        value: decryptedData['role'].toString(),
      );
    }

    // Save office
    if (decryptedData.containsKey('office')) {
      await secureStorage.write(
        key: 'userOffice',
        value: decryptedData['office'].toString(),
      );
    }
  } catch (e) {
    throw Exception("Invalid decrypted data format");
  }
}
