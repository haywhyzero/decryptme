import 'package:decryptme/controller/ctrl_provider.dart';
import 'package:decryptme/pages/copy_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Decryption extends ConsumerWidget {
  const Decryption({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.watch(controllerProvider);
    final decryptedText = ref.watch(decryptProvider);
    final textController = TextEditingController();
    final keyController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Decryption'),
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
                      label: Text('Enter Encrypted words!'),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.multiline,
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
                      label: Text('Enter key!')
                ),
              ),
                ),            
              SizedBox(height: 8,),
              ElevatedButton(
                onPressed: (){
                  final keyInput = int.tryParse(keyController.text);
                  if(textController.text.isNotEmpty && keyController.text.isNotEmpty){
                    if (keyInput != null && keyInput > 255) {ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter key 0 -255!')));}
                    final result = controller.decryption(plaintext: textController.text, key: int.parse(keyController.text));
                    ref.read(decryptProvider.notifier).state = result;
                    textController.clear();
                    keyController.clear();
                    // print("result: $result");
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter encrypted Words and keys to Decrypt!')));
                  }
                },
                child: Text('Decrypt Now!'),
              ),
              SizedBox(height: 10,),
              CopyBox(text: decryptedText),
            ],
          ),
       ),
     ),
    );
  }
}