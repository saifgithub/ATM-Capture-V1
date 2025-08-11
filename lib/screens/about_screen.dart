import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});
  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String dataVersion = 'unknown';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final raw = await rootBundle.loadString('assets/atms.json');
    final List list = json.decode(raw);
    if (list.isNotEmpty && list.first is Map && (list.first as Map).containsKey('dataVersion')) {
      setState(() => dataVersion = (list.first as Map)['dataVersion'] as String? ?? 'unknown');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('ATM Fascia Capture App', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('App version: 1.0.0+1'),
          Text('Bundled ATM data version: $dataVersion'),
        ]),
      ),
    );
  }
}
