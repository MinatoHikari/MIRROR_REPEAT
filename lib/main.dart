import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '文字反转工具',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TextReversePage(),
    );
  }
}

class TextReversePage extends StatefulWidget {
  const TextReversePage({super.key});

  @override
  State<TextReversePage> createState() => _TextReversePageState();
}

class _TextReversePageState extends State<TextReversePage> {
  final TextEditingController _inputController = TextEditingController();
  String _reversedText = '';

  @override
  void initState() {
    super.initState();
    _inputController.addListener(_onInputChanged);
  }

  @override
  void dispose() {
    _inputController.removeListener(_onInputChanged);
    _inputController.dispose();
    super.dispose();
  }

  void _onInputChanged() {
    setState(() {
      _reversedText = _reverseText(_inputController.text);
    });
  }

  String _reverseText(String text) {
    if (text.isEmpty) return '';
    return text.split('').reversed.join('');
  }

  Future<void> _copyToClipboard() async {
    if (_reversedText.isEmpty) return;
    
    await Clipboard.setData(ClipboardData(text: _reversedText));
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('已复制到剪贴板'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('文字反转工具'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            const Text(
              '输入文字',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _inputController,
              decoration: const InputDecoration(
                hintText: '请输入要反转的文字，例如：什么东西',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.all(16),
              ),
              maxLines: 5,
              minLines: 3,
            ),
            const SizedBox(height: 24),
            const Text(
              '反转结果',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
                color: Colors.grey[100],
              ),
              constraints: const BoxConstraints(
                minHeight: 100,
              ),
              child: SelectableText(
                _reversedText.isEmpty ? '反转结果将显示在这里...' : _reversedText,
                style: TextStyle(
                  fontSize: 16,
                  color: _reversedText.isEmpty ? Colors.grey[600] : Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _reversedText.isEmpty ? null : _copyToClipboard,
              icon: const Icon(Icons.copy),
              label: const Text('复制到剪贴板'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
