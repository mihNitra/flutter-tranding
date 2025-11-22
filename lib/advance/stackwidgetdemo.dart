import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: MyWidget(),
  ));
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stack Widget Demo"),
      ),
      body: Center(
          child: Container(
        width: 300,
        height: 200,
        decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                spreadRadius: 5,
                blurRadius: 14,
                offset: Offset(0, 3), // changes position of shadow
              ),
            ]),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  "https://images.pexels.com/photos/268533/pexels-photo-268533.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500",
                  fit: BoxFit.cover,
                ),
              ),
              
              Positioned(
                top: 10,
                left: 15,
                child: Container(
                  child: Text(
                    "Featured Card",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: Colors.yellow,
                          offset: Offset(-3.0, 3.0),
                          

                        ),
                      ]
                    ),
                  ),
              ),
              ),
              
              
              Positioned(
                bottom: 20,
                left: 15,
                child: Container(
                  child: Text("Glass Effect",
                  style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                    ),
                  ),
                  decoration: BoxDecoration(
                    // color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.1),
                        spreadRadius: 5,
                        blurRadius: 0.1,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ]
                    
                  
                  ),
              ),
              ),
               Positioned(
               left: -30,
               bottom: -30,
               child: Container(
                 width: 100,
                 height: 100,
                 decoration: BoxDecoration(
                   color: Colors.white.withOpacity(0.1),
                   shape: BoxShape.circle,
                 ),
               ),
              ),
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  child: Text("⭐",
                  style: TextStyle(
                  fontSize: 15,
                    ),
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(80),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white,
                        spreadRadius: 10,
                        // blurRadius: 0.1,
                        offset: Offset(0, 3), // changes position of shadow
                      ),
                    ]
                    
                  )
                  ),
                )
            ],
          ),
        ),
      ),
    ));
  }
}
