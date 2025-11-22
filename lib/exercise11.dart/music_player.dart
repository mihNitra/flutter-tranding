import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MusicPlayerUI(),
  ));
}

class MusicPlayerUI extends StatelessWidget {
  const MusicPlayerUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        leading: const Icon(Icons.arrow_back, color: Colors.white),
        title: const Text("Music Player UI"),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 300,
          height: 380,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 250,
                width: 250,
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        child: Icon(Icons.music_note,size: 90,color: Colors.white54,),
                        
                      ),
                      Container(
                        decoration: BoxDecoration(
                          shape:BoxShape.circle,
                          color: Colors.grey.withOpacity(0.5)
                        ),
                        child: Icon(Icons.play_arrow,size: 50,color: Colors.white,),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Dreaming On",
                style: TextStyle(
                    fontSize: 22,
                    color: Colors.white),
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text('by ', style: TextStyle(color: Colors.black54, fontSize: 16)),
                  Text('Lofi Chillhop', style: TextStyle(color: Colors.white, fontSize: 16)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
