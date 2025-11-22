import 'package:flutter/material.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: CheckoutScreen(),
  ));
}
class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        title: Text('Checkout',style: TextStyle(color: Colors.white),),
        leading: Icon(Icons.arrow_back,color: Colors.white,),

      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              elevation: 3,
              margin: EdgeInsets.only(left: 20,right: 20,top: 30),
              child: Container(
                margin: EdgeInsets.only(left: 15,right: 15,top: 20,bottom: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Order Summary',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                    SizedBox(height: 4,),
                    Text('Pizza Palace',style: TextStyle(color: Colors.grey),),
                    SizedBox(height: 4,),
                    Row(
                      children: [
                        Text('2x  Margherita Pizza'),
                        SizedBox(width: 255,),
                        Text('\$29.98'),
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 4,),
                    Row(
                      children: [
                        Text('Subtotal'),
                        SizedBox(width: 333,),
                        Text('\$29.98'),
                      ],
                    ),
                    SizedBox(height: 4,),
                    Row(
                      children: [
                        Text('Delivery Fee'),
                        SizedBox(width: 317,),
                        Text('\$2.99'),
                      ],
                    ),
                    SizedBox(height: 4,),
                    Row(
                      children: [
                        Text('Tax & Fees'),
                        SizedBox(width: 325,),
                        Text('\$2.40'),
                      ],
                    ),
                    Divider(),
                    SizedBox(height: 4,),
                    Row(
                      children: [
                        Text('Total',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                        SizedBox(width: 354,),
                        Text('\$35.37',style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.only(left: 20,right: 20,top: 30),
              child: Container(
                margin: EdgeInsets.only(left: 15,right: 15,top: 20,bottom: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on,color: Colors.green,),
                        SizedBox(width: 15,),
                        Text('Delivery Address',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                      ],
                    ),
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(color: Colors.black12)
                      ),
                      margin: EdgeInsets.only(left: 10,right: 10,top: 10,bottom: 25),
                      child: Column(
                        children: [
                          Row(
                            
                            children: [
                              Padding(padding: EdgeInsets.only(left: 15)),
                              Icon(Icons.location_on,color: Colors.green,),
                              SizedBox(width: 15,),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(padding: EdgeInsets.only(top: 15)),
                                  Text('Current Location',style: TextStyle(color: Colors.black),),
                                  Text('9485 cherry Boulevard,'),
                                  Text('Mountain View, CA 94174'),
                                ],
                              ),
                              SizedBox(width: 160,),
                              Icon(Icons.edit_location,color: Colors.grey,),
                            ],
                          ),
                          Divider(),
                          Card(
                            margin: EdgeInsets.all(15),
                            child: Container(
                              height: 200,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(image: NetworkImage('https://i0.wp.com/picjumbo.com/wp-content/uploads/beautiful-beach-free-image-after-sunset-sky-free-photo.jpeg?w=2210&quality=70',),fit: BoxFit.cover)
                              ),               
                              ),             
                            ),          
                            Row(
                              children: [
                                Padding(padding: EdgeInsets.only(left: 10,top: 15,bottom: 20)),
                                Icon(Icons.my_location,color: Colors.green,size: 20,),
                                SizedBox(width: 4,),
                                Text('Use Current Location',style: TextStyle(color: Colors.green),)
                              ],
                            )                
                        ],
                      ),
                    ),
                    
                  ],
                ),
              ),
            ),
            Card(
              elevation: 4,
              margin: EdgeInsets.only(left: 20,right: 20,top: 30,),
              child: Column(
                children: [
                  Padding(padding: EdgeInsets.only(top: 20,)),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.only(left: 15)),
                      Icon(Icons.payment,color: Colors.green,),
                      SizedBox(width: 10,),
                      Text('Payment Method',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),),
                      SizedBox(width: 230,),
                      Icon(Icons.add),
                      SizedBox(width: 4,),
                      Text('Add')
                    ],
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.only(left: 30)),
                      Icon(Icons.circle_outlined),
                      SizedBox(width: 10,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Visa ending in 1234'),
                          Text('Default'),
                        ],
                      ),
                      SizedBox(width: 200,),
                      Icon(Icons.payment)
                      
                    ],
                  ),
                  SizedBox(height: 15,),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.only(left: 30,)),
                      Icon(Icons.circle_outlined),
                      SizedBox(width: 10,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Mastercard ending in'),
                          Text('5678'),
                        ],
                      ),
                      SizedBox(width: 192,),
                      Icon(Icons.payment),
                    ],
                  ),
                  SizedBox(height: 10,),
                ],
              ),
            ),
            Card(
              margin: EdgeInsets.only(left: 20,right: 20,top: 30,),
              child: Column(
                children: [
                  Padding(padding: EdgeInsets.only(top: 15)),
                  Row(
                    children: [
                      Padding(padding: EdgeInsets.only(left: 15,)),
                      Icon(Icons.folder,color: Colors.green,),
                      SizedBox(width: 10,),
                      Text('Special Instructions',style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold),)
                    ],
                  ),
                  Card(
                    margin: EdgeInsets.only(left: 15,right: 15,top: 10,),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                      side: BorderSide(color: Colors.grey.withOpacity(0.4)),
                    ),
                    
                    child: Container(  
                      width: double.infinity,
                      height: 100,
                      margin: EdgeInsets.only(left: 10,top: 10),
                      child: Text('Any special requests for your order?',style: TextStyle(color: Colors.grey),),
                  
                  )
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 380,bottom: 10),
                    
                    child: Text('0/200',style: TextStyle(color: Colors.grey),),
                  )
                  
                ],
              ),
            ),
            Card(
              color: Colors.green,
              margin: EdgeInsets.only(left: 20,right: 20,top: 30,bottom: 20),
              child: SizedBox(
                width: double.infinity,
                height: 45,
              child: Center(
                child: Text('Place Order • \$35.37',style: TextStyle(color: Colors.white),
              ),
            ),
              )
            )
          ],
        ),
      ),
    );
  }
}