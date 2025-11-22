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
        title: const Text("Card Basic"),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
          child: SizedBox(
        width: 350,
        child: Card(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 10,
            shadowColor: Colors.black.withOpacity(0.5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [                
                Image.network(
                    'https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1170',
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 180,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.broken_image,
                    color: Colors.grey,
                    size: 80,
                  ),
                );
              }
            ),
            Padding(padding: const EdgeInsets.all(23.0),
            child: Text('Explore the depths of this magical forest, where sunlight filters through the canopy. A perfect getaway from the hustle and bustle of city life.',
            textAlign: TextAlign.justify,
            style: TextStyle(color: Colors.black87,
            height: 1.4,
            ),
            ),
            ),
            ],
            ),
          ),
      )),
    );
  }
}
