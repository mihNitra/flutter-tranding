// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Products App',
//       home: const ProductListScreen(),
//     );
//   }
// }

// class ProductListScreen extends StatefulWidget {
//   const ProductListScreen({super.key});

//   @override
//   State<ProductListScreen> createState() => _ProductListScreenState();
// }

// class _ProductListScreenState extends State<ProductListScreen> {
//   List products = [];
//   bool isLoading = true;
//   String errorMessage = '';

//   // ⚡ Update this every time you restart ngrok
//   final String baseUrl = 'https://YOUR_NGROK_URL.ngrok-free.app';

//   @override
//   void initState() {
//     super.initState();
//     fetchProducts();
//   }

//   Future<void> fetchProducts() async {
//     try {
//       final url = Uri.parse('$baseUrl/products'); // Make sure this endpoint exists
//       final response = await http.get(url);

//       if (response.statusCode == 200) {
//         setState(() {
//           products = jsonDecode(response.body);
//           isLoading = false;
//         });
//       } else if (response.statusCode == 404) {
//         setState(() {
//           errorMessage = 'Products endpoint not found (404).';
//           isLoading = false;
//         });
//       } else {
//         setState(() {
//           errorMessage =
//               'Failed to load products. Status code: ${response.statusCode}';
//           isLoading = false;
//         });
//       }
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Error fetching products: $e';
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (isLoading) {
//       return const Scaffold(
//         body: Center(child: CircularProgressIndicator()),
//       );
//     }

//     if (errorMessage.isNotEmpty) {
//       return Scaffold(
//         body: Center(child: Text(errorMessage, style: const TextStyle(color: Colors.red))),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(title: const Text('Products')),
//       body: ListView.builder(
//         itemCount: products.length,
//         itemBuilder: (context, index) {
//           final product = products[index];
//           return ListTile(
//             title: Text(product['name'] ?? 'No name'),
//             subtitle: Text('Price: \$${product['price'] ?? '0'}'),
//           );
//         },
//       ),
//     );
//   }
// }
