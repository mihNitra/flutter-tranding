import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// API Service to fetch categories
Future<List<String>> fetchCategories() async {
  final response = await http.get(
    Uri.parse('http://fakestoreapi.com/products/categories'),
  );
  if (response.statusCode == 200) {
    return List<String>.from(json.decode(response.body));
  } else {
    throw Exception('Failed to load categories');
  }
}

// APi Service t ofetch products in a category
Future<List<dynamic>> fetchProductsByCategory(String category) async {
  final response = await http.get(
    Uri.parse('https://fakestoreapi.com/products/category/$category'),
  );
  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    throw Exception('Failed to load products for $category');
  }
}

class ApiTabBarExample extends StatefulWidget {
  const ApiTabBarExample({super.key});

  @override
  State<ApiTabBarExample> createState() => 
  _ApiTabBarExampleState();
}

class _ApiTabBarExampleState extends State<ApiTabBarExample> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text('API TabBar Example')),
        body: FutureBuilder<List<String>>(
          future: fetchCategories(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              final categories = snapshot.data!;
              return DefaultTabController(
                length: categories.length,
                child: Scaffold(
                  appBar: AppBar(
                    toolbarHeight: 0,
                    bottom: TabBar(
                      isScrollable: true,
                      tabs: categories.map((c) => Tab(text: c)).toList(),
                    ),
                  ),
                  body: TabBarView(
                    children: categories
                        .map((c) => CategoryProductsView(category: c))
                        .toList(),
                  ),
                ),
              );
            }
            return Center(child: Text('No categories found.'));
          },
        ));
  }
}

// Widget to display products for a single category
class CategoryProductsView extends StatefulWidget {
  final String category;
  const CategoryProductsView({super.key, required this.category});

  @override
  State<CategoryProductsView> createState() => _CategoryProductsViewState();
}

class _CategoryProductsViewState extends State<CategoryProductsView>
    with AutomaticKeepAliveClientMixin {
  late Future<List<dynamic>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = fetchProductsByCategory(widget.category);
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return FutureBuilder<List<dynamic>>(
      future: _productsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (snapshot.hasData) {
          return GridView.builder(
            padding: EdgeInsets.all(8.0),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
                childAspectRatio: 0.75),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final product = snapshot.data![index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Expanded(
                      child: Image.network(
                        product['image'],
                        fit: BoxFit.contain,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        product['title'],
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        }
        return Center(child: Text('No products found.'));
      },
    );
  }
  
  
}
