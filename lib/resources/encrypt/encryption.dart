import 'dart:convert';
import 'package:encrypt/encrypt.dart';


class APISecurity {
  late String newKey = "";
  late String newIv = "";
  prepareEncryptedData(
      String sessionKey,
      String sessionVector,
      Map sessionData,
      ) {
    var sessData = jsonEncode(sessionData);
    return (encrypt(sessData.toString(), sessionKey, sessionVector).base64);
  }
  prepareEncryptedDataPlain(
      String sessionKey,
      String sessionVector,
      String sessionData,
      ) {
    var sessData = jsonEncode(sessionData);
    return (encrypt(sessData, sessionKey, sessionVector).base64);
  }

  Encrypted encrypt(String plainText, String key, String iV) {
    final key1 = Key.fromUtf8(key);
    final iv1 = IV.fromUtf8(iV);
    final encrypter = Encrypter(AES(key1, mode: AESMode.cbc));
    final encrypted = encrypter.encrypt(plainText, iv: iv1);
    return encrypted;
  }

  String decrypt(Encrypted encrypted, String key, String iv) {
    final key1 = Key.fromUtf8(key);
    final iv1 = IV.fromUtf8(iv);
    final encrypter = Encrypter(AES(key1, mode: AESMode.cbc));
    final decrypted = encrypter.decrypt(encrypted, iv: iv1);
    return decrypted;
  }

  String cleanBase64String(String sourceStr) {
    return (sourceStr
        .replaceAll('+', '.')
        .replaceAll('/', '_')
        .replaceAll('=', '-'));
  }

  getEncodeData(String credentials) {
    String encoding = credentials;
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    String encoded = stringToBase64.encode(encoding);
    return encoded;
  }

  getDecodeData(String credentials) {
    String decoding = credentials;
    Codec<String, String> stringToBase64 = utf8.fuse(base64);
    String decoded = stringToBase64.decode(decoding);
    return decoded;
  }

  String encryption(String plainText, String key, String iV) {
    final key1 = Key.fromBase64(key);
    final iv1 = IV.fromBase64(iV);
    final encrypter = Encrypter(AES(key1, mode: AESMode.cbc, padding: 'PKCS7'));
    final encrypted = encrypter.encrypt(plainText, iv: iv1);
    return encrypted.base64;
  }
}
// class ApiSecurity {
//   /// Generate a 256-bit (32-byte) AES Key
//   static Key generateAESKey(String secretKey) {
//     var keyBytes = utf8.encode(secretKey);
//     var hashKey = sha256.convert(keyBytes).bytes; // Hash the key to get 32 bytes
//     return Key(Uint8List.fromList(hashKey));
//   }
//
//   /// Generate a 16-byte IV
//   static IV generateIV() {
//     final random = Random.secure();
//     final ivBytes = List.generate(16, (_) => random.nextInt(256));
//     return IV(Uint8List.fromList(ivBytes));
//   }
//
//   /// Encrypt Data with AES-256-CBC & PKCS7 Padding
//   static Map<String, String> encryptData(String secretKey, Map<String, dynamic> data) {
//     final key = generateAESKey(secretKey);
//     final iv = generateIV();
//
//     final encrypter = Encrypter(AES(key, mode: AESMode.cbc, padding: "PKCS7"));
//
//     String jsonData = jsonEncode(data); // Convert sessionData to JSON String
//     Encrypted encrypted = encrypter.encrypt(jsonData, iv: iv);
//
//     return {
//       "iv": base64Encode(iv.bytes), // Send IV in Base64 format
//       "encrypted_data": base64Encode(encrypted.bytes), // Encrypted Data in Base64
//     };
//   }
// }