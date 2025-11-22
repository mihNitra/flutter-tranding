
import 'package:flutter/material.dart';
void main(List<String> args) {
  runApp(MaterialApp(home:  Watchsell()));
}
class Watchsell  extends StatelessWidget {
  const Watchsell ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Display Design'),
        centerTitle: true,
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back)),
      ),
      body: Center(
        child: Container(
          height: 200,width: 300,
          decoration: BoxDecoration(
            color: Colors.blueAccent,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 2,
                spreadRadius: 5
              ),
            ],
          ),
          child: Center(
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(
                    left: 15,bottom: 70
                    // top: 70
                  ),
                  height: 100,
                  width: 130,
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(20),
                    image:DecorationImage(image:NetworkImage('https://images.unsplash.com/photo-1593642532973-d31b6557fa68?auto=format&fit=crop&w=400&q=80'),fit: BoxFit.cover)
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(
                            bottom: 40,left: 5
                          ),
                          height: 20,
                          width:40,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text('SALE',style: TextStyle(fontSize: 14,color: Colors.white),textAlign: TextAlign.center),
                        ),
                      ],
                    ),
                  ),
                
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: EdgeInsets.only(
                      left: 20,bottom: 125
                    ),
                    child: Text('Vintage Leather Watch',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 16,height: 1.5,),
                    textAlign: TextAlign.start,),
                  ),
                  Container(
                    margin: EdgeInsets.only(
                      bottom: 0
                    ),
                    child: Text('Accessories',style: TextStyle(color: Colors.white,fontSize: 16,),),
                  )
                ],
              ),
            )
            ]
            ),
          ),
          ),
        ),
    );
  }
}

