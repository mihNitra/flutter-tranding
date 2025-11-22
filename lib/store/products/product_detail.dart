import 'package:flutter/material.dart';
import 'package:my_app/store/model/product_data_model.dart';



class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required Product product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Name"),
        actions: [
          _buildIconCart(),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                height: 300,
                fit: BoxFit.cover,
                "https://cdn.mos.cms.futurecdn.net/FUi2wwNdyFSwShZZ7LaqWf.jpg",
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.image_not_supported,
                  size: 300,
                ),
              ),
            ),
            SizedBox(
              height: 24,
            ),
            Text(
              "Perfomance Laptop",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(
              height: 8,
            ),
            Text(
              "\$ 1,499.99",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(color: Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              "Avaialb to add: 8 (Total Stock: 8)",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.green.shade700,
                  ),
            ),
            const SizedBox(
              height: 16,
            ),
            Divider(),
            SizedBox(
              height: 16,
            ),
            Text(
              "Description",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(
              height: 24,
            ),
            Text(
              "Immerse yourself in music with these headphones featuring adaptive noise cancellation and 30-hour battery life.",
            ),
            _buildQuantitySelector(context),
            SizedBox(height: 16,),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: Icon(
                Icons.add_shopping_cart,
                color: Colors.white,
              ),
              onPressed: () {
                print("press add to cart");
              },
              label: Text("Add To Cart"),
            ),
          ],
        ),
      ),
    );
  }

  Row _buildQuantitySelector(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text("Quantity: "),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.remove_circle_outline),
        ),
        Text(
          "1",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.add_circle_outline),
        ),
      ],
    );
  }

  Padding _buildIconCart() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Icon(
        Icons.shopping_cart,
      ),
    );
  }
}
