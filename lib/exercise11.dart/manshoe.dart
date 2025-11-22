import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProductDetailsPage(),
  ));
}

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        leading: Icon(Icons.arrow_back, color: Colors.white),
        title: Text(
          "Product Details Design"),
          centerTitle: true,
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network('https://i.ytimg.com/vi/f64GdOxJjPE/maxresdefault.jpg',),
                ClipRRect(
                  child: Container(
                    margin: EdgeInsetsGeometry.only(
                      left: 10,
                      top: 10,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 8,vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(15)
                    ),child: Text('SALE',style: TextStyle(color: Colors.white,fontSize: 12,letterSpacing: 1.5)),
                  )
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Modern Armchair",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Home & Decor",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  SizedBox(height: 16),

                  // Description Box
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Description:",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        SizedBox(height: 6),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(color: Colors.white70, fontSize: 15),
                            children: [
                              TextSpan(
                                  text:
                                      "This chair combines a minimalist design with\nexceptional comfort. "),
                              TextSpan(
                                  text: "Perfect for any modern\nliving space.",
                                  style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: Colors.tealAccent)),
                            ],
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "In Stock: 5 items left",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),

                  // Price
                  Text(
                    "Price: \$249.99",
                    style: TextStyle(
                        color: Colors.greenAccent,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
