
import 'dart:convert';
import 'package:image/image.dart' as img;
// import 'dart:typed_data';


class SteganographyController {
 img.Image? encodeMessage(img.Image image, String message) {
    final bytes = utf8.encode(message);
    final length = bytes.length;
    if (length * 8 > image.width * image.height * 3) {
      return null; // Image too small
    }

    final newImage = img.Image.from(image); // Create a copy
    int bitIndex = 0;

    // Encode length as 32-bit integer in first 32 pixels
    for (int i = 0; i < 32; i++) {
      final pixel = newImage.getPixel(i % newImage.width, i ~/ newImage.width);
      final bit = (length >> (31 - i)) & 1;
      newImage.setPixelRgba(
          pixel.x, pixel.y, (pixel.r.toInt() & ~1) | bit, pixel.g, pixel.b, pixel.a);
    }

    // Encode message
    for (final byte in bytes) {
      for (int i = 7; i >= 0; i--) {
        final pixelIndex = 32 + bitIndex;
        final pixel = newImage.getPixel(
            pixelIndex % newImage.width, pixelIndex ~/ newImage.width);
        final bit = (byte >> i) & 1;
        newImage.setPixelRgba(
            pixel.x, pixel.y, (pixel.r.toInt() & ~1) | bit, pixel.g, pixel.b, pixel.a);
        bitIndex++;
      }
    }

    return newImage;
  }

  String? decodeMessage(img.Image image) {
    // Decode length from first 32 pixels
    int length = 0;
    for (int i = 0; i < 32; i++) {
      final pixel = image.getPixel(i % image.width, i ~/ image.width);
      length = (length << 1) | (pixel.r.toInt() & 1);
    }

    if (length * 8 > (image.width * image.height * 3 - 32)) {
      return null; // Invalid length
    }

    // Decode message
    final bytes = <int>[];
    int bitIndex = 0;
    for (int i = 0; i < length; i++) {
      int byte = 0;
      for (int j = 7; j >= 0; j--) {
        final pixelIndex = 32 + bitIndex;
        final pixel = image.getPixel(
            pixelIndex % image.width, pixelIndex ~/ image.width);
        byte = (byte << 1) | (pixel.r.toInt() & 1);
        bitIndex++;
      }
      bytes.add(byte);
    }

    try {
      return utf8.decode(bytes);
    } catch (e) {
      return null;
    }
  }
}