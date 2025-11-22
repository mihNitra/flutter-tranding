
import 'package:flutter/material.dart';
import 'package:my_app/store/model/product_data_model.dart';
import 'package:my_app/store/products/app_image.dart';
import 'package:my_app/store/products/product_detail.dart';
import 'package:my_app/store/service/feature/cart_service.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final cartService = CartService();
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ProductDetailScreen(product: product)),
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
              child: Hero(
                tag: "${product.id}",
                child: AppImage(
                  fit: BoxFit.cover,
                  src: product.imageUrl,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(product.name),
                  Text("\$ ${product.price}"),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                icon: Icon(
                  Icons.add_shopping_cart,
                  color: Colors.white,
                ),
                onPressed: product.stock > 0
                    ? () {
                        cartService.addProduct(product);
                      }
                    : null,
                label: Text("Add"),
              ),
            )
          ],
        ),
      ),

      
    );
  }
}

