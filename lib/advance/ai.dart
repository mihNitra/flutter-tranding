import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: AiGenerate(),
  ));
}

class AiGenerate extends StatelessWidget {
  const AiGenerate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("AI Generate Example"),
      ),
      body: Center(
        
          ),
    );
  }
}