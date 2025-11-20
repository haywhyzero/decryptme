import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:decryptme/controller/ctrl_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image/image.dart' as img;

class Steganography extends ConsumerWidget {
  const Steganography({super.key});

  // final bool _isdecryptSteg = false;

  Future<bool> requestStoragePermission() async {
    final deviceInfo = await DeviceInfoPlugin().androidInfo;
    PermissionStatus status;
    if (deviceInfo.version.sdkInt >= 33) {
      // On Android 13+, request access to photos
      status = await Permission.photos.request();
    } else {
      // On older versions, request storage permission
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }

// void stegImage(WidgetRef ref) {
//   final selectedImage = ref.watch(imageProvider);
//   if (selectedImage == null) return;
//   Image.memory(img.encodePng(selectedImage), alignment: Alignment.center, height: 125, width: 108,);
// }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final steganographyController = ref.watch(steganographyProvider);
    final selectedImage = ref.watch(imageProvider);
    final encryptedInputController = TextEditingController();
    // final keyController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Steganography'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: encryptedInputController,
              decoration: InputDecoration(
                label: Text('Enter Encryted Text!'),
        
              ),
            ),
            SizedBox(height: 16,),
              ElevatedButton.icon(onPressed: () async {
                final hasPermission = await requestStoragePermission();
                if (hasPermission) {
                  final result = await FilePicker.platform.pickFiles(type: FileType.image);
                    if (result != null && result.files.single.path != null) {
                      final file = File(result.files.single.path!);
                      final image = img.decodeImage(await file.readAsBytes());
                      if (image != null) {
                        ref.read(imageProvider.notifier).state = image;
                      }
                    }
                }
              }, label: Text('Select An Image!'), icon: Icon(Icons.upload_file_outlined)
              ),
              const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    final encryptedText = encryptedInputController.text;
                    if (encryptedText.isNotEmpty && selectedImage != null) {
                      final encodedImage = steganographyController.encodeMessage(selectedImage, encryptedText);
                      if (encodedImage != null) {
                        ref.read(imageProvider.notifier).state = encodedImage;
                        // Optionally save the image to device
                       
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Image Successfully Embedded!')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Image too small for message')),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Upload Image or Insert text to embed!')),
                        );
                    }
                  },
                  child: const Text('Embed in Image'),
                ),
                const SizedBox(height: 16),
                // Display embedded image or decrypted text from image

                const SizedBox(height: 40),
                OutlinedButton.icon(onPressed: (){
                   File('encoded_image.png').writeAsBytesSync(img.encodePng(selectedImage!));
                }, label: Text("Save Image"), icon: Icon(Icons.save),)
              
          ],
        ),
      ),
    );
  }
}