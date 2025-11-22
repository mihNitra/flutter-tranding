import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: WatchExample(),
  ));
}

class WatchExample extends StatelessWidget {
  const WatchExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Product Display Design"),
          backgroundColor: Colors.deepPurpleAccent,
          centerTitle: true,
          leading: const Icon(Icons.arrow_back),
        ),
        body: Center(
            child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 5,
                child: Container(
                    padding: const EdgeInsets.all(12),
                    width: 340,
                    height: 200,
                    child: Row(children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              "https://images.unsplash.com/photo-1593642532973-d31b6557fa68?auto=format&fit=crop&w=400&q=80", // Replace with your watch image
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ],
                      )
                    ]
                    )
                    )
                    )
                    )
                    );
  }
}
