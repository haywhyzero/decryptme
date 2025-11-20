import 'package:decryptme/controller/steganography_ctrl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:decryptme/controller/ctrl.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:image/image.dart' as img;


final controllerProvider = Provider<Controller>((ref) => Controller());
final steganographyProvider = Provider.autoDispose<SteganographyController>((ref) => SteganographyController());
final encryptProvider = StateProvider.autoDispose<String>((ref) => '');
final decryptProvider = StateProvider.autoDispose<String>((ref) => '');
final imageProvider = StateProvider.autoDispose<img.Image?>((ref) => null);
final isImageEmbeddedProvider = StateProvider<bool>((ref) => false);