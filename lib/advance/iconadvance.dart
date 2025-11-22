import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: Xylophone(),
  ));
}

class Xylophone extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.deepOrange,
      appBar: AppBar(
        title: Text('Xylophone'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          
          Padding(padding: EdgeInsets.all(20),),
          ListTile(
            leading: 
            Icon(Icons.people,size: 30,color: Colors.blueAccent,),
            title: Text('MIH NITRA',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
            subtitle: Text('Software Development',
            style: TextStyle(color: Colors.black45,fontSize: 15),),
            ),
            Divider(color: Colors.black87, thickness: 1),
          ListTile(
            leading: 
            Icon(Icons.email,size: 30,color: Colors.blueAccent,),
            title: Text('EMAIL',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
            subtitle: Text('john.doe@example.com',
            style: TextStyle(color: Colors.black45,fontSize: 15),),
            ),
            Divider(color: Colors.black87, thickness: 1),
            
          ListTile(
            leading: 
            Icon(Icons.phone,size: 30,color: Colors.blueAccent,),
            title: Text('PHONE',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
            subtitle: Text('+1 234 567 890',
            style: TextStyle(color: Colors.black45,fontSize: 15),),
            ),
            // Divider(color: Colors.black87, thickness: 1),
          ListTile(
            tileColor: Colors.blueGrey.withOpacity(0.2),
            titleAlignment: ListTileTitleAlignment.top,
            leading: 
            Icon(Icons.lock,size: 30,color: Colors.blueAccent,),
            title: Text('Account (Disabled)',style: TextStyle(color: Colors.black,fontSize: 20,fontWeight: FontWeight.bold),),
            subtitle: Text('this option is not avaliable',
            style: TextStyle(color: Colors.black45,fontSize: 15),),
            ),
            // Divider(color: Colors.black87, thickness: 1),
        ],
      ),
    );
  }
}
