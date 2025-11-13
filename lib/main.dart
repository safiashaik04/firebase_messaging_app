import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FCM Token Demo',
      debugShowCheckedModeBanner: false,
      home: const NotificationHome(),
    );
  }
}

class NotificationHome extends StatefulWidget {
  const NotificationHome({super.key});

  @override
  State<NotificationHome> createState() => _NotificationHomeState();
}

class _NotificationHomeState extends State<NotificationHome> {
  String? _token = "Fetching FCM token...";
  String _status = "Requesting permission...";

  @override
  void initState() {
    super.initState();
    initFCM();
  }

  Future<void> initFCM() async {
    // Request permission
    NotificationSettings settings = 
        await FirebaseMessaging.instance.requestPermission();

    setState(() {
      _status = "Permission: ${settings.authorizationStatus}";
    });

    // Get the FCM token
    String? token = await FirebaseMessaging.instance.getToken();

    setState(() {
      _token = token ?? "Token is NULL";
    });

    // Listen for token refresh
    FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
      setState(() => _token = newToken);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Firebase Messaging Setup")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Status: $_status",
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            const Text("Your FCM Token:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SelectableText(_token ?? "",
                style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (_token != null) {
                  Clipboard.setData(ClipboardData(text: _token!));
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Token copied to clipboard")));
                }
              },
              child: const Text("Copy Token"),
            ),
          ],
        ),
      ),
    );
  }
}
