// import 'package:flutter/material.dart';

// class DetailHomeScreen extends StatelessWidget {
//   const DetailHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       animationDuration: Duration(milliseconds: 300),
//       length: 3, // Number of tabs
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('Tabs Example'),
//           bottom: TabBar(
//             tabs: [
//               Tab(icon: Icon(Icons.home), text: 'Home'),
//               Tab(icon: Icon(Icons.star), text: 'Favorites'),
//               Tab(icon: Icon(Icons.settings), text: 'Settings'),
//             ],
//           ),
//         ),
//         body: TabBarView(
//           children: [
//             Center(child: Text('Home Tab')),
//             Center(child: Text('Favorites Tab')),
//             Center(child: Text('Settings Tab')),
//           ],
//         ),
//       ),
//     );
//   }
// }