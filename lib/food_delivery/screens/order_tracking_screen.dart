import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: OrderTrackingScreen(),
  ));
}

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: const Text(
          'Order Tracking',
          style: TextStyle(color: Colors.white),
        ),
        leading: const Icon(
          Icons.close,
          color: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(top: 20, left: 40, right: 40),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 25),
                width: double.infinity,
                height: 180,
                child: Column(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.red,
                      child: Icon(
                        Icons.close,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Cancelled',
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    const Text(
                      'Order has been cancelled',
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.green.withOpacity(0.1),
                      ),
                      child: const Text(
                        'Estimated delivery: Just now',
                        style: TextStyle(color: Colors.green),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(top: 20, left: 40, right: 40),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                width: double.infinity,
                height: 200,
                child: Column(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  
                  children: [
                    SizedBox(height: 2,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Order Progress',style: TextStyle(fontWeight: FontWeight.bold),),
                        Text('0%',style: TextStyle( color: Colors.grey,fontWeight: FontWeight.bold),),
                      ],
                    ),
                    Container(
                      child: Container(
                        height: 3,color: Colors.grey
                      )
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: Colors.green,
                          radius: 10,
                          child: Icon(Icons.check,size: 15,color: Colors.white,),
                        ),
                        SizedBox(width: 15),
                        const Text(
                          'Order Confirmed',style:TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: Colors.green,
                          radius: 10,
                          child: Icon(Icons.check,size: 15,color: Colors.white,),
                        ),
                        SizedBox(width: 15),
                        const Text(
                          'Preparing Food',style:TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: Colors.green,
                          radius: 10,
                          child: Icon(Icons.check,size: 15,color: Colors.white,),
                        ),
                        SizedBox(width: 15),
                        const Text(
                          'Ready for Pickup',style:TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: Colors.green,
                          radius: 10,
                          child: Icon(Icons.check,size: 15,color: Colors.white,),
                        ),
                        SizedBox(width: 15),
                        const Text(
                          'Out for Delivery',style:TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        CircleAvatar(backgroundColor: Colors.green,
                          radius: 10,
                          child: Icon(Icons.check,size: 15,color: Colors.white,),
                        ),
                        SizedBox(width: 15),
                        const Text(
                          'Delivered',style:TextStyle(color: Colors.green),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(top: 20, left: 40, right: 40),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                width: double.infinity,
                height: 200,
                child: Column(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  
                  children: [
                    SizedBox(height: 2,),
                    Text('Order Progress',style: TextStyle(fontWeight: FontWeight.bold),),
                    
                    SizedBox(height: 2,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text('Order ID',style: TextStyle(color: Colors.grey),),
                        SizedBox(width: 78,),
                        Text('FBB9F64D',style: TextStyle(color: Colors.black),)
                      ]
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        Text('Restaurant',style: TextStyle(color: Colors.grey),),
                        SizedBox(width: 62,),
                        Text('Piza Palace',style: TextStyle(color: Colors.black),)
                      ]
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        Text('Order Time',style: TextStyle(color: Colors.grey),),
                        SizedBox(width: 61,),
                        Text('Just now',style: TextStyle(color: Colors.black),)
                      ]
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        Text('Delivery Address',style: TextStyle(color: Colors.grey),),
                        SizedBox(width: 25,),
                        Text('9828 Pine Street, Hayward,CA 94187',style: TextStyle(color: Colors.black),)
                      ]
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        Text('Payment',style: TextStyle(color: Colors.grey),),
                        SizedBox(width: 77,),
                        Text('Visa ending in 1234',style: TextStyle(color: Colors.black),)
                      ]
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(top: 20, left: 40, right: 40),
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                width: double.infinity,
                height: 100,
                child: Column(
                  spacing: 5,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  
                  children: [
                    SizedBox(height: 2,),
                    Text('Order Items',style: TextStyle(fontWeight: FontWeight.bold),),
                    
                    SizedBox(height: 2,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text('2x',style: TextStyle(color: Colors.black),),
                        SizedBox(width: 20,),
                        Text('Margherita Pizza',style: TextStyle(color: Colors.black54),),
                        SizedBox(width: 210,),
                        Text('\$29.98',style: TextStyle(color: Colors.black))
                      ]
                    ),
                    Container(
                      child: Container(
                        height: 2,color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 2,),
                    Row(
                      children: [
                        Text('Total',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                        SizedBox(width: 323,),
                        Text('\$35.37',style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),)
                      ]
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 3,
              margin: const EdgeInsets.only(top: 20, bottom: 20,left: 40, right: 40),
              child: Container(
                height: 40,
                width: double.infinity,
                child: Center(  
                  child: Text('Need help?'),
                )
              ),
            )
          ],
        ),
      ),
    );
  }
}
