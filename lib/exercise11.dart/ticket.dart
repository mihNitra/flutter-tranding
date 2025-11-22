import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TicketExample(),
  ));
}

class TicketExample extends StatelessWidget {
  const TicketExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown,
      appBar: AppBar(
        title: const Text("Event Ticket Design"),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back),
      ),
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12)
            )
            // borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
          child: Container(
            width: 340,
            height: 160,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "FLUTTER DEV MEETUP",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text.rich(
                        TextSpan(
                          text: "Hosted by ",
                          style: TextStyle(color: Colors.black54),
                          children: [
                            TextSpan(
                              text: "Code & Coffee",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: const [
                          Icon(Icons.event, size: 18, color: Colors.red),
                          SizedBox(width: 6),
                          Text("Sept 28, 2025"),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          Icon(Icons.location_on, size: 18, color: Colors.red),
                          SizedBox(width: 6),
                          Text("123 Flutter Lane"),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "SEP",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                        const Text(
                          "28",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: 40,
                          height: 40,
                          color: Colors.grey[300],
                          child: const Icon(Icons.qr_code, color: Colors.black54),
                        ),
                      ],
                    ),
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
