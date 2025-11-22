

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
        title: Text('Travel Post Design'),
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
                  'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/1b/6b/27/58/caption.jpg?w=1200&h=-1&s=1',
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
                Positioned(bottom: 20,left: 5,
                child: Text('Sunset in Bali',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 30)),
                ),
                Positioned(bottom:4,left: 5,
                child:  Text("An unforgettable experience",style: TextStyle(color: Colors.white,fontSize: 16,),))                
              ],),
              // Padding(padding: EdgeInsets.all(10)),
              SizedBox(height: 20,),
              Container(
                margin:EdgeInsets.only(bottom: 20,left: 20),
                // color: Colors.blue,
                child: Row(mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(
                        'https://www.nylabone.com/-/media/project/oneweb/nylabone/images/dog101/10-intelligent-dog-breeds/golden-retriever-tongue-out.jpg?h=430&w=710&hash=7FEB820D235A44B76B271060E03572C7'),
                      // backgroundColor: Colors.white,
                      // child: Image.network('https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=1170',fit: BoxFit.cover,),
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          " Leo Venture",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        Text(
                          "Posted 2 hours ago",
                          style: TextStyle(color: Colors.grey.withOpacity(0.6)),
                          
                  )])
                ],
              ),
              ),
              Container(margin: EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Text('This was one of the most',style: TextStyle(color: Colors.black.withOpacity(0.5),fontSize: 14),),
                    Text(' breathtaking',style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),),
                  ],
                ),
              ),
              // SizedBox(height: 0,),
              Container(margin: EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Text('sunsets ',style: TextStyle(color: Colors.black,fontSize: 14,fontWeight: FontWeight.bold,fontStyle: FontStyle.italic),),
                    Text('I have ever withnessed. The colors were ',style: TextStyle(color: Colors.black.withOpacity(0.5),fontSize: 14)),
                  ],
                ),
              ),
              Container(margin: EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Text('just magical.Highly recommend a visit!'),
                    Text('data')
                  ],
                ),
              )
                  ],
                ))
              
            )
        ),  
    );
  }
}
