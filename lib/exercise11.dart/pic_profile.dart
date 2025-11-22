import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ProfileCardPage(),
  ));
}

class ProfileCardPage extends StatelessWidget {
  const ProfileCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back, color: Colors.white),
          backgroundColor: Colors.deepPurpleAccent,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "Profile Card Design",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Center(
            child: Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black,
                blurRadius: 5,
                spreadRadius: 1,
                // offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            // Cover Photo
            Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.network(
                    "https://images.pexels.com/photos/268533/pexels-photo-268533.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500", 
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                    Positioned(
                      bottom: 20,
                      left: 12,
                      child: CircleAvatar(
                        radius: 42,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(
                            "https://www.khmerbeverages.com/wp-content/uploads/2021/01/Hea-Petter.png",)
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 0),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        "Aria Cruz",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Text(
                        "@ariacruz_designs",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 0),
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "Creative Director at ",
                              style: TextStyle(
                                color: Colors.black,
                              ),
                            ),
                            TextSpan(
                                text: '#PixeLPerfect.',
                                style: TextStyle(color: Colors.blue)),
                            TextSpan(
                              text: 'Turning ideas into beautiful realities.',
                              style: TextStyle(color: Colors.black),
                            )
                          ],
                        ),
                        textAlign: TextAlign.start,
                        style: TextStyle(color: Colors.black87, height: 1.4),
                      ),
                    ),
                  ],
                ),

                // const SizedBox(height: 10),
                // Stats Row
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  child: Container(
                    // color: Colors.amber,
                    child: Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      spacing: 20,
                      children: const [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "2,150 ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: "Following",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: "15.7K ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: "Followers",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // ),
          ),
        ));
  }
}
