import 'package:flutter/material.dart';

// 🛍️ Example Product Model
class Product {
  final String name;
  final String image;
  bool isFavorite;

  Product({
    required this.name,
    required this.image,
    this.isFavorite = false,
  });
}

class FavoriteProductPage extends StatefulWidget {
  const FavoriteProductPage({super.key});

  @override
  State<FavoriteProductPage> createState() => _FavoriteProductPageState();
}

class _FavoriteProductPageState extends State<FavoriteProductPage> {
  // 👇 Example product
  Product product = 
  Product(
    name: 'Salmon Eggs Benedict',
    image:
        'https://cdn.mos.cms.futurecdn.net/FUi2wwNdyFSwShZZ7LaqWf.jpg',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),
      appBar: AppBar(
        title: const Text("Favorite Product Demo"),
        backgroundColor: const Color.fromARGB(255, 96, 56, 0),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              product.isFavorite = !product.isFavorite;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  product.isFavorite
                      ? 'Added to Favorites ❤️'
                      : 'Removed from Favorites 💔',
                ),
                backgroundColor:
                    product.isFavorite ? Colors.green : Colors.redAccent,
                duration: const Duration(seconds: 1),
              ),
            );
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 237, 225, 216),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                width: 3,
                color: product.isFavorite
                    ? Colors.redAccent
                    : Colors.transparent, // 🔥 Border color change
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 5,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    product.image,
                    width: 200,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Icon(
                  product.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color:
                      product.isFavorite ? Colors.redAccent : Colors.grey,
                  size: 28,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FavoriteProductPage(),
  ));
}
