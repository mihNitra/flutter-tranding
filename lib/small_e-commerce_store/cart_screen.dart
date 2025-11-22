import 'package:flutter/material.dart';
import 'package:my_app/small_e-commerce_store/app_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart"),
      ),
      body: Column(
        children: [
          Expanded(
            // child: _buildItemProduct(),
            child: ListView.builder(
              itemCount: 4,
              itemBuilder: (context, index) {
                return _buildItemProduct();
              },
            ),
          ),
          _buildFooter(context: context)
        ],
      ),
    );
  }

  Container _buildFooter({required BuildContext context}) {
    return Container(
      padding: EdgeInsets.all(24),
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
    );
  }
  Padding _buildItemProduct() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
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
                AppImage(
                  width: 80,
                  hiegth: 80,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Perfomance Laptop"),
                    ],
                  ),
                ),
                SizedBox(
                  width: 24,
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.remove_circle,
                  ),
                ),
                Text("2"),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.add_circle,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // ignore: unused_element
  Center _buildCardEmpty() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.shopping_cart,
            size: 98,
          ),
          Text(
            "You Cart is Empty",
            style: TextStyle(
              fontSize: 18,
            ),
          )
        ],
      ),
    );
  }
}
