import 'package:decryptme/controller/decryptme.theme.dart';
import 'package:decryptme/controller/shared_preferences.dart';
import 'package:decryptme/pages/encryption.dart';
import 'package:decryptme/pages/decryption.dart';
import 'package:decryptme/pages/history_popup.dart';
import 'package:decryptme/pages/steganography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Steganography App',
      debugShowCheckedModeBanner: false,
      darkTheme: darkMode(),
      theme: lightMode(),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
    List<String> messages = [];
    final firstAlignment = Alignment.topLeft;
    final secondAlignment = Alignment.bottomRight;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DecryptMe'),
        actions: [
          IconButton(onPressed: () async {
            if(!mounted) return;
            messages = await MessageService.getMessages();
            // ignore: use_build_context_synchronously
            HistoryPopup.show(context, messages);
          }, icon: const Icon(Icons.history)),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(8.0),
        child: Center(

          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const Encryption()));
                },
                label: const Text('Do some Encryption?'),
                icon: const Icon(Icons.enhanced_encryption_outlined),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Decryption())),
                label: const Text('Do some Decryption?'),
                icon: const Icon(Icons.no_encryption_outlined),
              ),
               const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Steganography())),
                label: const Text('Steganography'),
                icon: const Icon(Icons.security_outlined),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
