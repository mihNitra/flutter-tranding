import 'package:flutter/material.dart';
void main(List<String> args) {
  runApp(MaterialApp(
    home: TravelSunset(),
  ));
}
class TravelSunset extends StatelessWidget {
  const TravelSunset({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipe Card Design'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      ),
      body: Center(
        child: SizedBox(
          height: 400,
          width: 350,
          child: Card(
            clipBehavior: Clip.antiAlias,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                children: [
                Image.network(
                  'https://images.unsplash.com/photo-1525755662778-989d0524087e?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
                  errorBuilder: (context, error, stackTrace) {
                  return Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.broken_image,
                    color: Colors.grey,
                    size: 80,
                  ),
                );
                  },
                ),
                Positioned(bottom: 12,left: 10,
                child: Text('Classic Spaghetti',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 20)),
                ),
              ],),
              // Padding(padding: EdgeInsets.all(10)),
              SizedBox(height: 20,),
              Container(margin: EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Text('A timeless Italian dish perfect for any night of\nthe week. Quick, easy, and delicous.',style: TextStyle(color: Colors.black.withOpacity(0.5),fontSize: 14),),                  ],
                ),
              ),
              SizedBox(height: 15),
              Container(
                // margin: EdgeInsets.only(left: 20,right: 20),
                margin: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        buildtime('Prep Time','10 min'),
                        buildtime('Cook Time', '20 min'),
                        buildtime('Servings', '4')
                        
                      ],
                    ),
                  ],
                ),
              ),
                  ],
                ))
              
            )
        ),  
    );
  }
    Widget buildtime(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
              fontSize: 14, color: Colors.grey.withOpacity(0.5)),
        ),
        Text(
          label, style: TextStyle(color: Colors.black)),
      ],
    );
  }
}


