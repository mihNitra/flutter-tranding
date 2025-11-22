import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: CardIntermediate(),
  ));
}

class CardIntermediate extends StatelessWidget {
  const CardIntermediate({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Card Basic"),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(children: [
            Card(
              elevation: 12.0,
              color: Colors.amber,
              shadowColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
                side: BorderSide(
                  color: Colors.black,
                  width: 2.0,
                ),
              ),
              child: SizedBox(
                width: 200,
                height: 200,
                child: Center(
                  child: Text(
                    "data",
                  ),
                ),
              ),
            ),
            SizedBox(height: 20,),
            Container(height: 200,width: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(1),
                    spreadRadius: -3,
                    blurRadius: 38,
                    offset: Offset(-4, 9), // changes position of shadow
                  ),
                ]
              ),
              child: Center(child: Text("data")),
            )
          ],)
        ],
      ),
    );
  }
}