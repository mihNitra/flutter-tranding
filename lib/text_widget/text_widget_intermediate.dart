import 'package:flutter/material.dart';
void main(List<String> args) {
  runApp(
    MaterialApp(
      home: TextWidgetIntermediate(),
    ),
  );
}

class TextWidgetIntermediate extends StatelessWidget {
  const TextWidgetIntermediate({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
      title: Text("TextWwidgetIntermediate"),
      ),
      body: SingleChildScrollView( 
        child: Column(
          children: [
              Text( 
                "Loren Ipsum is simply dummy text of the printing and typesetting industry. Loren Ipsum has been the industry's standard dummy text ever since the 1500s, when an undnown printer took a galley of type and scrambled it to  ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.redAccent,
                  letterSpacing: 1.2,
                  height: 1.5,
                ),
              ),
              Text( 
                "Loren Ipsum is simply dummy text of the printing and typesetting industry. Loren Ipsum has been the industry's standard dummy text ever since the 1500s, when an undnown printer took a galley of type and scrambled it to  ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color.fromARGB(255, 170, 108, 41),
                  letterSpacing: 1.2,
                  height: 1.5,
                ), 
              ),
              Text( 
                "Loren Ipsum is simply dummy text of the printing and typesetting industry. Loren Ipsum has been the industry's standard dummy text ever since the 1500s, when an undnown printer took a galley of type and scrambled it to  ",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Color.fromARGB(255, 170, 108, 41),
                  letterSpacing: 1.2,
                  height: 1.5,
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.black,
                  decorationStyle: TextDecorationStyle.solid,
                ), 
              ),
            ],
          ),
        ),
      ); 
  }
}

