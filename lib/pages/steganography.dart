import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:decryptme/controller/ctrl_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:image/image.dart' as img;
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

class Steganography extends ConsumerWidget {
  const Steganography({super.key});

  Future<bool> requestStoragePermission() async {
    final deviceInfo = await DeviceInfoPlugin().androidInfo;
    PermissionStatus status;
    if (deviceInfo.version.sdkInt >= 33) {
      status = await Permission.photos.request();
    } else {
      status = await Permission.storage.request();
    }
    return status.isGranted;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final steganographyController = ref.watch(steganographyProvider);
    final selectedImage = ref.watch(imageProvider);
    final isEmbedded = ref.watch(isImageEmbeddedProvider);
    final encryptedInputController = TextEditingController();
    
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
            ElevatedButton.icon(
              onPressed: () async {
                final hasPermission = await requestStoragePermission();
                if (hasPermission) {
                  final result = await FilePicker.platform.pickFiles(type: FileType.image);
                  if (result != null && result.files.single.path != null) {
                    final file = File(result.files.single.path!);
                    final image = img.decodeImage(await file.readAsBytes());
                    if (image != null) {
                      ref.read(imageProvider.notifier).state = image;
                      ref.read(isImageEmbeddedProvider.notifier).state = false;
                    }
                  }
                }
              }, 
              label: Text('Select An Image!'), 
              icon: Icon(Icons.upload_file_outlined)
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final encryptedText = encryptedInputController.text;
                if (encryptedText.isNotEmpty && selectedImage != null) {
                  final encodedImage = steganographyController.encodeMessage(selectedImage, encryptedText);
                  if (encodedImage != null) {
                    ref.read(imageProvider.notifier).state = encodedImage;
                    ref.read(isImageEmbeddedProvider.notifier).state = true;
                    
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
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Column(
                    children: [
                      selectedImage != null
                          ? Image.memory(
                              img.encodePng(selectedImage),
                              height: 200,
                              width: 200,
                            )
                          : const Text('No image selected'),
                      if (selectedImage != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          isEmbedded ? 'steganography_image.png' : 'Selected image',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (selectedImage != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: IconButton(
                      onPressed: () {
                        ref.read(imageProvider.notifier).state = null;
                        ref.read(isImageEmbeddedProvider.notifier).state = false;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Image cleared')),
                        );
                      },
                      icon: const Icon(Icons.close),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(4),
                        minimumSize: const Size(32, 32),
                      ),
                      iconSize: 20,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 40),
            OutlinedButton.icon(
              onPressed: selectedImage != null ? () async {
                try {
                  // Get temporary directory
                  final tempDir = await getTemporaryDirectory();
                  final fileName = isEmbedded ? 'steganography_image.png' : 'image.png';
                  final file = File('${tempDir.path}/$fileName');
                  
                  // Write image bytes to file
                  await file.writeAsBytes(img.encodePng(selectedImage));
                  
                  // Share the file
                  await Share.shareXFiles(
                    [XFile(file.path)],
                    text: 'Sharing ${isEmbedded ? "embedded" : ""} image',
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error sharing image: $e')),
                  );
                }
              } : null,
              label: Text("Save Image"),
              icon: Icon(Icons.share),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: selectedImage != null ? () {
                // Call your decrypt steganography method
                final decodedMessage = steganographyController.decodeMessage(selectedImage);
                
                if (decodedMessage != null) {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Decoded Message'),
                      content: SelectableText(decodedMessage),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Close'),
                        ),
                      ],
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No message found!')),
                  );
                }
              } : null,
              label: Text("Decode Image"),
              icon: Icon(Icons.lock_open),
            )
          ],
        ),
      ),
    );
  }
}