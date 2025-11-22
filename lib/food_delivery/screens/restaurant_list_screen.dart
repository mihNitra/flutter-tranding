import 'package:flutter/material.dart';
import 'package:my_app/food_delivery/screens/menu_screen.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Food Delivery'),
          centerTitle: true,
          actions: [
            Icon(Icons.location_on),
          ],
          bottom: PreferredSize(
              preferredSize: Size.fromHeight(50),
              child: Container(
                margin: EdgeInsets.only(right: 10, bottom: 10),
                width: 400,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.white,
                ),
                padding: EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.search, color: Colors.black),
                    Icon(Icons.close, color: Colors.black),
                  ],
                ),
              )),
        ),
        body: Container(
          
          constraints: BoxConstraints(maxHeight: 50,),
          child: CarouselView(
            itemExtent: 100,
            children: List<Widget>.generate(6, (int index) {
              return UncontainedLayoutCard(nameInfo: NameInfo.values[index]);
            }
            ),
          ),
          
        )
    );
  }
}
