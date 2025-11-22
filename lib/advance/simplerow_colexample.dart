import 'package:flutter/material.dart';

main(List<String> args) {
  runApp(MaterialApp(
    home: SimpleRowColExample(),
  ));
}

class SimpleRowColExample extends StatelessWidget {
  const SimpleRowColExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Row and Column Example"),
        ),
        body: Column(
          children: [
            _stackExample(),
          ],
        ));
  }
  Widget _stackExample() {
    return SizedBox(
      height: 120,
      child: Stack(
        children: [
          Positioned(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                  stops: [0.45, 1],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}
