import 'package:flutter/material.dart';
import 'app_image.dart';

class Favorite extends StatelessWidget {
  const Favorite({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recipe Finder",style: TextStyle(fontWeight: FontWeight.bold),),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(50), 
          child: Container(
            color: const Color.fromARGB(255, 96, 56, 0),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('Favorites',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,
                color: Colors.white),
              ),
              Padding(padding: EdgeInsetsGeometry.only(left: 180)),
              Icon(Icons.clear_all,color: Colors.white,)
              ],
            )

          ),
          ),

        centerTitle: true,
        leading: SizedBox.shrink(),
        actions: [
          SizedBox(
            width: 75,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  Icons.search,
                ),
                Icon(
                  Icons.bug_report,
                  size: 30,
                )
              ],
            ),
          ),
        ],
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
                AppImage(width: 80, hiegth: 80),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Perfomance Laptop"),
                    ],
                  ),
                ),
                SizedBox(width: 200,),
                Icon(Icons.favorite,color: Colors.red,)
              ],
            ),
          ),
        ],
      ),
    );
  }
}
