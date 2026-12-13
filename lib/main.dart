import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const _Notice101BootstrapApp());
}

class _Notice101BootstrapApp extends StatelessWidget {
  const _Notice101BootstrapApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('Notice 101'))),
    );
  }
}
