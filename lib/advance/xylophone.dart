import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: Xophone(),
  ));
}

class Xophone extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Zhaxophone"),
        
      ),
      body: Column(
        children: [
          _colorone(),
          _colortwo(),
          _colorothree(),
          _colorfour(),
          _colorfive(),
          _colorsix(),
        ],
      )
    );
  }

  Widget _colorone() {
    return SizedBox(
      height: 90,
      child: Stack(  
        children: [  
          Positioned(  
            child: Container(  
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget _colortwo() {
    return SizedBox(
      height: 90,
      child: Stack(  
        children: [  
          Positioned(  
            child: Container(  
              decoration: BoxDecoration(
                color: Colors.cyanAccent,
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget _colorothree() {
    return SizedBox(
      height: 90,
      child: Stack(  
        children: [  
          Positioned(  
            child: Container(  
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent,
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget _colorfour() {
    return SizedBox(
      height: 90,
      child: Stack(  
        children: [  
          Positioned(  
            child: Container(  
              decoration: BoxDecoration(
                color: Colors.deepOrange,
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget _colorfive() {
    return SizedBox(
      height: 90,
      child: Stack(  
        children: [  
          Positioned(  
            child: Container(  
              decoration: BoxDecoration(
                color: Colors.green,
              ),
            ),
          )
        ],
      ),
    );
  }
  Widget _colorsix() {
    return SizedBox(
      height: 90,
      child: Stack(  
        children: [  
          Positioned(  
            child: Container(  
              decoration: BoxDecoration(
                color: Colors.yellow,
              ),
            ),
          )
        ],
      ),
    );
  }
  
}
