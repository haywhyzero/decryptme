import 'package:decryptme/controller/ctrl_provider.dart';
import 'package:decryptme/controller/shared_preferences.dart';
import 'package:decryptme/pages/copy_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Encryption extends ConsumerWidget{
  const Encryption({super.key});

  Future<void> _saveMessages(WidgetRef ref) async {
    final text = ref.watch(encryptProvider);
    if (text.isEmpty) return;
    await MessageService.saveMessage(text);
  }
  

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(controllerProvider);
    final encryptedText = ref.watch(encryptProvider);
    final textController = TextEditingController();
    final keyController = TextEditingController();

    if(encryptedText.isNotEmpty) {
      MessageService.saveMessage(encryptedText);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text('Encryption'),
      ),
     body: SingleChildScrollView(
       child: Padding(
         padding: const EdgeInsets.symmetric(vertical: 16),
         child: Column(
            children: [
              SizedBox(
                width: 300,
                height: 100,
                child: TextField(
                  controller: textController,
                  decoration: InputDecoration(
                    label: Text('Enter words!'),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.multiline,
                  // onTapOutside: (event) => Focus.of(context).unfocus(),
                  minLines: 5,
                  maxLines: null,
                ),
              ),
              SizedBox(height: 16,),
              SizedBox(
                width: 100,
                height: 100,
                child: TextField(
                   controller: keyController,
                   keyboardType: TextInputType.numberWithOptions(),
                   maxLength: 3,
                  decoration: InputDecoration(
                    label: Text('Choose a key!')
                  ),
                ),
              ),
              SizedBox(height: 8,),
              ElevatedButton(
                onPressed: (){
                  final keyInput = int.tryParse(keyController.text);
                  if(textController.text.isNotEmpty && keyController.text.isNotEmpty){
                    if (keyInput != null && keyInput > 255) {ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter key 0 -255!')));}
                    final result = controller.encryption(plaintext: textController.text, key: int.parse(keyController.text));
                    ref.read(encryptProvider.notifier).state = result;
                    _saveMessages(ref);
                    textController.clear();
                    keyController.clear();
                    // print("result: $result");
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter Words & key to Encrypt!')));
                  }
                },
                child: Text('Encrypt Now!'),
              ),
              SizedBox(height: 10,),
              CopyBox(text: encryptedText),
              
            ],
          ),
       ),
     ),
    );
  }
}

class PassStrings extends StatefulWidget {
  const PassStrings({super.key, required encryptedStrings});

  final encryptedStrings = '';

  @override
  State<PassStrings> createState() => _PassStringsState();
}

class _PassStringsState extends State<PassStrings> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}