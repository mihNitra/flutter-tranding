import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: ProfileCard(),
  ));
}
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        title: Text('Profile Card Design'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back)),
      ),
      body: Center(
        child: Container(
          color: Colors.brown,
          height: 450,
          width: 360,
          child: Column(
            children: [
                Container(
                  height: 200,
                  width: 360,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage('https://theninehertz.com/wp-content/uploads/2020/02/design.jpg'),),
                  ),
                ),
                Transform.translate(
                offset: Offset(0, -40),
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                      "https://www.hartz.com/wp-content/uploads/2022/04/small-dog-owners-1.jpg"),
                ),
                ),
                Text(
                "Flutter Developer",
                style: TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  buildStat("1,258", "Posts"),
                  buildStat("15.8K", "Followers"),
                  buildStat("789", "Following"),
            ],
          ),
          const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                "Bio: Crafting beautiful apps with Flutter. Helping students learn layout design.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
            ),
            ]
              ),
            
              ),
            ),
        
    );
  }
  Widget buildStat(String value, String label){
    return Column(
      children: [
        Text(
          value,
          style:TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold) ,
        ),
        Text(label, style: TextStyle(color: Colors.white70)),
      ],
    );
  }
}
