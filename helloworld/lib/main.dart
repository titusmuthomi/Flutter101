import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// The most basic Flutter app: a MaterialApp showing a greeting.
/// Type a name and press the button to personalise the greeting.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello World',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HelloPage(),
    );
  }
}

class HelloPage extends StatefulWidget {
  const HelloPage({super.key});

  @override
  State<HelloPage> createState() => _HelloPageState();
}

class _HelloPageState extends State<HelloPage> {
  final TextEditingController _controller = TextEditingController();
  String _name = 'World';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _greet() {
    final text = _controller.text.trim();
    setState(() {
      _name = text.isEmpty ? 'World' : text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hello World')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hello, $_name!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Your name',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _greet(),
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _greet, child: const Text('Greet')),
          ],
        ),
      ),
    );
  }
}
