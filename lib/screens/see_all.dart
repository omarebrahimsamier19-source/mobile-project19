import 'package:flutter/material.dart';

class SeeAllPage extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SeeAllPage({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: ListView(padding: const EdgeInsets.all(12), children: children),
    );
  }
}
