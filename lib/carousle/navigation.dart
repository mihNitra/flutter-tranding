import 'package:flutter/material.dart';
import 'package:my_app/carousle/notification.dart';

class NotificationScreen extends StatelessWidget{
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context){ 
    return Scaffold(
      
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final amount = NotificationService().amountNotificationNotifier.value;
          NotificationService().amountNotificationNotifier.value = amount - 1;
        },
        
        child: Icon(Icons.remove),   
        ),
        body: Center(
          child: Text('Home screen',),
          
        ),
    );
  }
}
