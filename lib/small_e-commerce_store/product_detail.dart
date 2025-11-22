import 'package:flutter/material.dart';
import 'package:my_app/small_e-commerce_store/instructions.dart' show InstructionsScreen;
// import 'package:my_app/small_e-commerce_store/product_data.dart';
import 'app_image.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Breakfast"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            // child: _buildItemProduct(),
            child: ListView.builder(
              itemCount: 12,
              itemBuilder: (context, index) {
                return _buildItemProduct(context);
              },
            ),
          ),
        ],
      ),
    );
  }
  Padding _buildItemProduct(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => InstructionsScreen(
                  // product: Product(id: 'id', name: 'name', description: 'description', price: 00, imageUrl: 'imageUrl', stock: 00),
                  ),
              ));
        },
        child: Container(
          padding: EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF141313).withOpacity(1),
                offset: Offset(0, 3),
                blurRadius: 9,
                spreadRadius: -3,
              ),
            ],
          ),
          child: Row(
            children: [
              AppImage(width: 80, hiegth: 70),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Perfomance Laptop",
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),),
                  ],
                ),
              ),
              SizedBox(
                width: 200,
              ),
              Icon(
                Icons.favorite_border_outlined,
                color: Colors.grey,
              )
            ],
          ),
        ),
      ),
    );
  }
}
