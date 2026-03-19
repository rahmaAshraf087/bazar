




import 'package:flutter/material.dart';

import '../helpers/widgets.dart';

class Cart extends StatefulWidget {
   const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  double price1=20.99;

  double price2=27.12;

  int quantity1=0;

  int quantity2=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              Container(
                width: 370,height: 107,
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFFE6E6E6),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                        width: 83,height: 79,
                        child: Image(image: AssetImage('assets/images/bright.png'))),
                    SizedBox(width: 10,),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text('Regular fit Slogan', style: TextStyle(color: Color(0xFF1A1A1A),fontSize: 14, fontWeight: FontWeight.w600),),
                            Padding(
                              padding: const EdgeInsets.only(left: 70),
                              child: SizedBox(
                                  width: 12.5,height: 13.75,
                                  child: Image(image: AssetImage('assets/Icons/trash.png'))),
                            ),
                          ],

                        ),
                        Spacer(),
                        Row(
                          children: [
                            Text('\$ $price1',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Color(0xFF1A1A1A)),),
                            //Spacer(),
                            Padding(
                              padding: const EdgeInsets.only(left: 60),
                              child: SizedBox(
                                  width: 23.75,height: 22.37,
                                  child: GestureDetector(
                                      onTap: (){
                                        setState(() {
                                          if(quantity1>0)quantity1--;
                                        });
                                      },
                                      child: Image(image: AssetImage('assets/Icons/Minuscart.png')))),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 13.0),
                              child: Text('$quantity1' , style: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.w500,fontSize: 14),),
                            ),
                            SizedBox(
                                width: 23.75,height: 22.37,
                                child: GestureDetector(
                                    onTap: (){
                                      setState(() {
                                        quantity1++;
                                      });
                                    },
                                    child: Image(image: AssetImage('assets/Icons/Pluscart.png')))),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 15,),
              Container(
                width: 370,height: 107,
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Color(0xFFE6E6E6),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    SizedBox(
                        width: 83,height: 79,
                        child: Image(image: AssetImage('assets/images/whereareyou.png'))),
                    SizedBox(width: 10,),
                    Column(
                      children: [
                        Row(
                          children: [
                            Text('Where are you', style: TextStyle(color: Color(0xFF1A1A1A),fontSize: 14, fontWeight: FontWeight.w600),),
                            Padding(
                              padding: const EdgeInsets.only(left: 80),
                              child: SizedBox(
                                  width: 12.5,height: 13.75,
                                  child: Image(image: AssetImage('assets/Icons/trash.png'))),
                            ),
                          ],

                        ),
                        Spacer(),
                        Row(
                          children: [
                            Text('\$ $price2',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Color(0xFF1A1A1A)),),
                            Padding(
                              padding: const EdgeInsets.only(left: 60),
                              child: SizedBox(
                                  width: 23.75,height: 22.37,
                                  child: GestureDetector(
                                      onTap: (){
                                        setState(() {
                                          if(quantity2>0)quantity2--;
                                        });
                                      },
                                      child: Image(image: AssetImage('assets/Icons/Minuscart.png')))),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 13.0),
                              child: Text('$quantity2' , style: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.w500,fontSize: 14),),
                            ),
                            SizedBox(
                                width: 23.75,height: 22.37,
                                child: GestureDetector(
                                    onTap: (){
                                      setState(() {
                                        quantity2++;
                                      });
                                    },
                                    child: Image(image: AssetImage('assets/Icons/Pluscart.png')))),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 30,),
              rowcart('Sub-tpotal', 48.11),
              SizedBox(height: 15,),
              rowcart('VAT(%)', 0.00),
              SizedBox(height: 15,),
              rowcart('Shipping fee', 30),
              SizedBox(height: 10,),
              SizedBox(
                  width :342,
                  child: Divider(
                    color: Color(0xFFE6E6E6),
                    thickness: 1,
                  )
              ),
              SizedBox(height: 15,),
              rowcart('Total', total(price1, price2, quantity1, quantity2)),
              SizedBox(height: 30,),
              Directionality(
                textDirection: TextDirection.rtl,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.arrow_back),
                    label: Text('Go To Checkout'),
                    onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1A1A1A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    minimumSize: Size(342, 50),
                  ),
                ),
              ),
            ],
          ),
        ),
    );
  }
}


double total(double price1, double price2, int quantity1, int quantity2){
  return (price1*quantity1)+(price2*quantity2);
}
