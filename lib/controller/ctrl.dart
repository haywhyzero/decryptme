import 'dart:convert';

class Controller {
  // The encryption and decryption logic for a simple XOR cipher.

  String encryption({required String plaintext, int key = 14}) {
    List<int> encryptedBytes = [];
    for (int i = 0; i < plaintext.length; i++) {
      final getunicode = plaintext.codeUnitAt(i) ^ key;
      encryptedBytes.add(getunicode);
    }
    return base64Encode(encryptedBytes);
  }

  String decryption({required String plaintext, int key = 14}) {
    List<int> encryptedBytes = base64Decode(plaintext);
    List<int> decryptedBytes = [];
    for (int i = 0; i < encryptedBytes.length; i++) {
      final getunicode = encryptedBytes[i] ^ key;
      decryptedBytes.add(getunicode);
    }
    return String.fromCharCodes(decryptedBytes);
  }
}
