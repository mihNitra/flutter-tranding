import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(
    MaterialApp(
      home: SignUp(),
    ),
  );
}

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Sign Up"),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            children: [
              one(),
              two(),
              three(),
              four(),
              five(),
              six(),
              saven(),
              eigh(),
              nine(),
            ],
          ),
        ));
  }
  Widget one() {
    return Column(
      children: [
        Text(
          "Sign Up",
          style: TextStyle(
              color: Colors.black, fontSize: 50, fontWeight: FontWeight.bold),
        ),
        Text(
          "Create your account",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
  Widget two() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(35)),
        Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              color: Colors.pinkAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Row(
                children: [
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Icon(
                    Icons.people,
                    color: Colors.black54,
                    size: 35,
                  ),
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Text(
                    "Username",
                    style: TextStyle(
                      color: Colors.black38,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
  Widget three() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(5)),
        Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              color: Colors.pinkAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Row(
                children: [
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Icon(
                    Icons.email,
                    color: Colors.black54,
                    size: 35,
                  ),
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Text(
                    "Email",
                    style: TextStyle(
                      color: Colors.black38,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
  Widget four() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(5)),
        Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              color: Colors.pinkAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Row(
                children: [
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Icon(
                    Icons.password,
                    color: Colors.black54,
                    size: 35,
                  ),
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Text(
                    "Password",
                    style: TextStyle(
                      color: Colors.black38,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
  Widget five() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(5)),
        Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              color: Colors.pinkAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Row(
                children: [
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Icon(
                    Icons.password,
                    color: Colors.black54,
                    size: 35,
                  ),
                  Padding(padding: EdgeInsetsGeometry.all(10)),
                  Text(
                    "Confirm Password",
                    style: TextStyle(
                      color: Colors.black38,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }
  Widget six() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(5)),
        Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              color: Colors.purple,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                "Sign Up",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                ),
              ),
            )),
      ],
    );
  }
  Widget saven() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(5)),
        Text(
          'or',
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
  Widget eigh() {
    return Column(
      children: [
        Padding(padding: EdgeInsetsGeometry.all(5)),
        Container(
            height: 40,
            width: 250,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.purple),
              borderRadius: BorderRadius.circular(20),
              
            ),
            child: Center(
              child: Text(
                "Sign Up with Google",
                style: TextStyle(
                  color: Colors.purple,
                  fontSize: 15,
                ),
              ),
            )),
      ],
    );
  }
  Widget nine() {
    return Column(
      children: [
      Padding(padding: EdgeInsetsGeometry.all(20)),
        Text(
          "already have an account?",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
          ),
        ),
        Text(' Login',
            style: TextStyle(
              color: Colors.purple,
              fontSize: 15,
            )),
      ],
    );
  }
}
