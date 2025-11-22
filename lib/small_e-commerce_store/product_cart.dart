import 'package:flutter/material.dart';
import 'package:my_app/small_e-commerce_store/app_image.dart';
import 'package:my_app/small_e-commerce_store/product_detail.dart';

class ProductCard extends StatelessWidget {
  final int indexProduct;
  const ProductCard({
    super.key,
    required this.indexProduct,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(),
          ),
        );
      },
      child: Card(
        elevation: 4,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: AppImage(
                fit: BoxFit.cover,
              ),
            ),
            Padding(padding: const EdgeInsetsGeometry.only(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              
              children: [
                Padding(padding: EdgeInsetsGeometry.only(
                  bottom: 70
                )),
                // Text('Helloooo',style: TextStyle(color: Colors.black,fontSize: 20 ),),
                Text('Helloooo',style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                )),
              ],
            ),
            ),
          ],
        ),
      ),
    );
  }
}
