import 'package:flutter/material.dart';

class MylibraryScreen extends StatelessWidget {
  const MylibraryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Library'),
      ),
    );
  }
}