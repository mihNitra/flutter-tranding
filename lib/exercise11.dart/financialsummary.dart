import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FinancialSummary(),
  ));
}

class FinancialSummary extends StatelessWidget {
  const FinancialSummary ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: const Text("Financial Summary"),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back),
      ),
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
          child: Container(
            width: 350,
            height: 250,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Current Balance",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      Row(
                        children: [
                          Text("\$1,250.75",
                              style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),
                      ),SizedBox(width: 100,),
                      DecoratedBox(
                        decoration:BoxDecoration(
                          color: Colors.blue,
                          borderRadius:BorderRadius.circular(15),

                        )),
                      ClipRRect(
                        child: Row(
                          children: [
                            Hero(tag: 12, 
                            child: Container(
                              height: 40,
                              width: 40,
                              color: Colors.grey.withOpacity(0.1),
                              child: Icon(Icons.domain),
                            ))
                          ],
                        )
                      )
                      ],
                      ),
                      
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Text('Recent Activity',style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.bold,letterSpacing: 1),)
                        ],
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        // mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.circle, size: 12, color: Colors.red),
                          SizedBox(width: 6),
                          Text("Spotify Subscription"),
                          Text('-\$9.99',style: TextStyle(color: Colors.red),)
                        ],
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        // mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.circle, size: 12, color: Colors.green),
                          SizedBox(width: 6),
                          Text("Spotify Subscription"),
                          Text('-\$9.99',style: TextStyle(color: Colors.green),)
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
