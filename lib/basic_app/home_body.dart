import 'package:bazar/basic_app/cart.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../helpers/widgets.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CarouselSlider(
                  items: [
                    Image(image: AssetImage('assets/images/adverts1.png')),
                    Image(image: AssetImage('assets/images/adverts2.png')),
                    Image(image: AssetImage('assets/images/adverts3.png'))
                  ],
                  options: CarouselOptions(
                    height: 162,
                    autoPlay: true,
                      autoPlayInterval: Duration(seconds: 3),
                      autoPlayAnimationDuration: Duration(seconds: 1),
                      enlargeCenterPage: true,
                  ),
              ),
              SizedBox(height: 20,),
              Row(
                children: [
                  Text('Top of Week',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF121212),
                  ),
                  ),
                  Spacer(),
                  TextButton(onPressed: (){}, child: Text('See all',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF54408C),
                    ),
                  )),
          
                ],
              ),
              SizedBox(height: 13,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                       onTap: (){
                         showModalBottomSheet(
                             context: context,
                             isScrollControlled: true,
                             isDismissible: true,
                             useSafeArea: true,
                             enableDrag: true,
                             backgroundColor: Colors.white,
                             builder: (BuildContext context){
                               return Container(
                                 width: double.infinity,
                                 color: Colors.white,
                                 child: SafeArea(
                                   child: Padding(
                                     padding: const EdgeInsets.all(20.0),
                                     child: Column(
                                       crossAxisAlignment: CrossAxisAlignment.start,
                                       children: [
                                         Align(
                                           alignment: Alignment.center,
                                           child: Container(
                                               width: 237,
                                               height: 313,
                                               decoration: BoxDecoration(
                                                 borderRadius: BorderRadius.circular(12),
                                               ),
                                               child: Image(image: AssetImage('assets/images/thekiterunner.png'),fit: BoxFit.cover,)),
                                         ),
                                         SizedBox(height: 10,),
                                         Row(
                                           children: [
                                             Text('The Kite Runner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF121212)),),
                                             Spacer(),
                                             SizedBox(width:24,height:24,child: Image(image: AssetImage('assets/Icons/Heart@2x.png')))
                                           ],
                                         ),
                                         SizedBox(height: 10,),
                                         Image(image: AssetImage('assets/images/gooday.png')),
                                         SizedBox(height: 10,),
                                         Text('Lorem ipsum dolor sit amet, consectetur\n adipiscing elit. Viverra dignissim ac ac ac. Nibh\n et sed ac, eget malesuada.',
                                         style: TextStyle(
                                           fontSize: 14,
                                           fontWeight: FontWeight.w500,
                                           color: Color(0xFFA6A6A6)
                                         ),
                                         ),
                                         SizedBox(height: 20,),
                                         Text('Review',
                                         style: TextStyle(
                                           fontWeight: FontWeight.bold,
                                           fontSize: 18,
                                           color: Color(0xFF121212)
                                         ),
                                         ),
                                         SizedBox(height: 5,),
                                         Row(
                                           children: [
                                             Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                             SizedBox(width: 5,),
                                             Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                             SizedBox(width: 5,),
                                             Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                             SizedBox(width: 5,),
                                             Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                             SizedBox(width: 5,),
                                             SizedBox(
                                                 width: 24,height: 24,
                                                 child: Image(image: AssetImage('assets/Icons/Star@2x.png'))),
                                             SizedBox(width: 5,),
                                             Text('(4.0)')
                                           ],
                                         ),
                                         SizedBox(height: 15,),
                                         Row(
                                           children: [
                                             Image(image: AssetImage('assets/Icons/Minusgray.png')),
                                             SizedBox(width: 10,),
                                             Text('1',
                                             style: TextStyle(
                                               fontSize: 20
                                             ),
                                             ),
                                             SizedBox(width: 10,),
                                             Image(image: AssetImage('assets/Icons/pluspurple.png')),
                                             SizedBox(width: 10,),
                                             Text('\$ 14.99'),
                                           ],
                                         ),
                                          SizedBox(height: 20,),
                                         Row(
                                           children: [
                                             SizedBox(
                                                width: 200,
                                               height: 48,
                                               child: ElevatedButton(
                                                   onPressed: (){},
                                                   style: ElevatedButton.styleFrom(
                                                     backgroundColor: Color(0xFF54408C),
                                                     foregroundColor: Colors.white
                                                   ),
                                                   child: Text('Continue shopping')
                                               ),
                                             ),
                                             TextButton(onPressed: (){
                                               Navigator.push(context,
                                                 MaterialPageRoute(builder: (_){return Cart();})
                                               );
                                             }, child: Text('View cart',
                                             style: TextStyle(
                                               color: Color(0xFF54408C),
                                               fontSize: 16,
                                               fontWeight: FontWeight.bold,
                                             ),
                                             ))
                                           ],
                                         ),
                                       ],
                                     ),
                                   ),
                                 ),
                               );
                             });
                       } ,
                        child: topofweekcards('assets/images/thekiterunner.png', 'The Kite Runner', '\$ 14.99',)),
                    SizedBox(width: 10,),
                    GestureDetector(
                        onTap: (){
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              isDismissible: true,
                              useSafeArea: true,
                              enableDrag: true,
                              backgroundColor: Colors.white,
                              builder: (BuildContext context){
                                return Container(
                                  color: Colors.white,
                                  width: double.infinity,
                                  child: SafeArea(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                                width: 237,
                                                height: 313,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Image(image: AssetImage('assets/images/sutabulart.png'),fit: BoxFit.cover,)),
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('The Kite Runner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF121212)),),
                                              Spacer(),
                                              SizedBox(width:24,height:24,child: Image(image: AssetImage('assets/Icons/Heart@2x.png')))
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Image(image: AssetImage('assets/images/gooday.png')),
                                          SizedBox(height: 10,),
                                          Text('Lorem ipsum dolor sit amet, consectetur\n adipiscing elit. Viverra dignissim ac ac ac. Nibh\n et sed ac, eget malesuada.',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFFA6A6A6)
                                            ),
                                          ),
                                          SizedBox(height: 20,),
                                          Text('Review',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Color(0xFF121212)
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              SizedBox(
                                                  width: 24,height: 24,
                                                  child: Image(image: AssetImage('assets/Icons/Star@2x.png'))),
                                              SizedBox(width: 5,),
                                              Text('(4.0)')
                                            ],
                                          ),
                                          SizedBox(height: 15,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/Minusgray.png')),
                                              SizedBox(width: 10,),
                                              Text('1',
                                                style: TextStyle(
                                                    fontSize: 20
                                                ),
                                              ),
                                              SizedBox(width: 10,),
                                              Image(image: AssetImage('assets/Icons/pluspurple.png')),
                                              SizedBox(width: 10,),
                                              Text('\$ 20.99'),
                                            ],
                                          ),
                                          SizedBox(height: 20,),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 200,
                                                height: 48,
                                                child: ElevatedButton(
                                                    onPressed: (){},
                                                    style: ElevatedButton.styleFrom(
                                                        backgroundColor: Color(0xFF54408C),
                                                        foregroundColor: Colors.white
                                                    ),
                                                    child: Text('Continue shopping')
                                                ),
                                              ),
                                              TextButton(onPressed: (){
                                                Navigator.push(context,
                                                    MaterialPageRoute(builder: (_){return Cart();})
                                                );
                                              }, child: Text('View cart',
                                                style: TextStyle(
                                                  color: Color(0xFF54408C),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ))
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                        child: topofweekcards('assets/images/sutabulart.png', 'The Kite Runner', '\$20.99')),
                    SizedBox(width: 10,),
                    GestureDetector(
                        onTap: (){
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              isDismissible: true,
                              useSafeArea: true,
                              enableDrag: true,
                              backgroundColor: Colors.white,
                              builder: (BuildContext context){
                                return Container(
                                  color: Colors.white,
                                  width: double.infinity,
                                  child: SafeArea(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                                width: 237,
                                                height: 313,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Image(image: AssetImage('assets/images/suntze.png'),fit: BoxFit.cover,)),
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('The Kite Runner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF121212)),),
                                              Spacer(),
                                              SizedBox(width:24,height:24,child: Image(image: AssetImage('assets/Icons/Heart@2x.png')))
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Image(image: AssetImage('assets/images/gooday.png')),
                                          SizedBox(height: 10,),
                                          Text('Lorem ipsum dolor sit amet, consectetur\n adipiscing elit. Viverra dignissim ac ac ac. Nibh\n et sed ac, eget malesuada.',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFFA6A6A6)
                                            ),
                                          ),
                                          SizedBox(height: 20,),
                                          Text('Review',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Color(0xFF121212)
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              SizedBox(
                                                  width: 24,height: 24,
                                                  child: Image(image: AssetImage('assets/Icons/Star@2x.png'))),
                                              SizedBox(width: 5,),
                                              Text('(4.0)')
                                            ],
                                          ),
                                          SizedBox(height: 15,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/Minusgray.png')),
                                              SizedBox(width: 10,),
                                              Text('1',
                                                style: TextStyle(
                                                    fontSize: 20
                                                ),
                                              ),
                                              SizedBox(width: 10,),
                                              Image(image: AssetImage('assets/Icons/pluspurple.png')),
                                              SizedBox(width: 10,),
                                              Text('\$ 14.99'),
                                            ],
                                          ),
                                          SizedBox(height: 20,),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 200,
                                                height: 48,
                                                child: ElevatedButton(
                                                    onPressed: (){},
                                                    style: ElevatedButton.styleFrom(
                                                        backgroundColor: Color(0xFF54408C),
                                                        foregroundColor: Colors.white
                                                    ),
                                                    child: Text('Continue shopping')
                                                ),
                                              ),
                                              TextButton(onPressed: (){
                                                Navigator.push(context,
                                                    MaterialPageRoute(builder: (_){return Cart();})
                                                );
                                              }, child: Text('View cart',
                                                style: TextStyle(
                                                  color: Color(0xFF54408C),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ))
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                        child: topofweekcards('assets/images/suntze.png', 'The Kite Runner', '\$14.99')),
                    SizedBox(width: 10,),
                    GestureDetector(
                        onTap: (){
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              isDismissible: true,
                              useSafeArea: true,
                              enableDrag: true,
                              backgroundColor: Colors.white,
                              builder: (BuildContext context){
                                return Container(
                                  color: Colors.white,
                                  width: double.infinity,
                                  child: SafeArea(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                                width: 237,
                                                height: 313,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Image(image: AssetImage('assets/images/thekiterunner.png'),fit: BoxFit.cover,)),
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('The Kite Runner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF121212)),),
                                              Spacer(),
                                              SizedBox(width:24,height:24,child: Image(image: AssetImage('assets/Icons/Heart@2x.png')))
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Image(image: AssetImage('assets/images/gooday.png')),
                                          SizedBox(height: 10,),
                                          Text('Lorem ipsum dolor sit amet, consectetur\n adipiscing elit. Viverra dignissim ac ac ac. Nibh\n et sed ac, eget malesuada.',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFFA6A6A6)
                                            ),
                                          ),
                                          SizedBox(height: 20,),
                                          Text('Review',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Color(0xFF121212)
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              SizedBox(
                                                  width: 24,height: 24,
                                                  child: Image(image: AssetImage('assets/Icons/Star@2x.png'))),
                                              SizedBox(width: 5,),
                                              Text('(4.0)')
                                            ],
                                          ),
                                          SizedBox(height: 15,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/Minusgray.png')),
                                              SizedBox(width: 10,),
                                              Text('1',
                                                style: TextStyle(
                                                    fontSize: 20
                                                ),
                                              ),
                                              SizedBox(width: 10,),
                                              Image(image: AssetImage('assets/Icons/pluspurple.png')),
                                              SizedBox(width: 10,),
                                              Text('\$ 14.99'),
                                            ],
                                          ),
                                          SizedBox(height: 20,),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 200,
                                                height: 48,
                                                child: ElevatedButton(
                                                    onPressed: (){},
                                                    style: ElevatedButton.styleFrom(
                                                        backgroundColor: Color(0xFF54408C),
                                                        foregroundColor: Colors.white
                                                    ),
                                                    child: Text('Continue shopping')
                                                ),
                                              ),
                                              TextButton(onPressed: (){
                                                Navigator.push(context,
                                                    MaterialPageRoute(builder: (_){return Cart();})
                                                );
                                              }, child: Text('View cart',
                                                style: TextStyle(
                                                  color: Color(0xFF54408C),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ))
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              });
                        } ,
                        child: topofweekcards('assets/images/thekiterunner.png', 'The Kite Runner', '\$ 14.99',)),
                    SizedBox(width: 10,),
                    GestureDetector(
                        onTap: (){
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              isDismissible: true,
                              useSafeArea: true,
                              enableDrag: true,
                              backgroundColor: Colors.white,
                              builder: (BuildContext context){
                                return Container(
                                  color: Colors.white,
                                  width: double.infinity,
                                  child: SafeArea(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                                width: 237,
                                                height: 313,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Image(image: AssetImage('assets/images/sutabulart.png'),fit: BoxFit.cover,)),
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('The Kite Runner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF121212)),),
                                              Spacer(),
                                              SizedBox(width:24,height:24,child: Image(image: AssetImage('assets/Icons/Heart@2x.png')))
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Image(image: AssetImage('assets/images/gooday.png')),
                                          SizedBox(height: 10,),
                                          Text('Lorem ipsum dolor sit amet, consectetur\n adipiscing elit. Viverra dignissim ac ac ac. Nibh\n et sed ac, eget malesuada.',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFFA6A6A6)
                                            ),
                                          ),
                                          SizedBox(height: 20,),
                                          Text('Review',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Color(0xFF121212)
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              SizedBox(
                                                  width: 24,height: 24,
                                                  child: Image(image: AssetImage('assets/Icons/Star@2x.png'))),
                                              SizedBox(width: 5,),
                                              Text('(4.0)')
                                            ],
                                          ),
                                          SizedBox(height: 15,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/Minusgray.png')),
                                              SizedBox(width: 10,),
                                              Text('1',
                                                style: TextStyle(
                                                    fontSize: 20
                                                ),
                                              ),
                                              SizedBox(width: 10,),
                                              Image(image: AssetImage('assets/Icons/pluspurple.png')),
                                              SizedBox(width: 10,),
                                              Text('\$ 20.99'),
                                            ],
                                          ),
                                          SizedBox(height: 20,),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 200,
                                                height: 48,
                                                child: ElevatedButton(
                                                    onPressed: (){},
                                                    style: ElevatedButton.styleFrom(
                                                        backgroundColor: Color(0xFF54408C),
                                                        foregroundColor: Colors.white
                                                    ),
                                                    child: Text('Continue shopping')
                                                ),
                                              ),
                                              TextButton(onPressed: (){
                                                Navigator.push(context,
                                                    MaterialPageRoute(builder: (_){return Cart();})
                                                );
                                              }, child: Text('View cart',
                                                style: TextStyle(
                                                  color: Color(0xFF54408C),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ))
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                        child: topofweekcards('assets/images/sutabulart.png', 'The Kite Runner', '\$20.99')),
                    SizedBox(width: 10,),
                    GestureDetector(
                        onTap: (){
                          showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              isDismissible: true,
                              useSafeArea: true,
                              enableDrag: true,
                              backgroundColor: Colors.white,
                              builder: (BuildContext context){
                                return Container(
                                  color: Colors.white,
                                  width: double.infinity,
                                  child: SafeArea(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Align(
                                            alignment: Alignment.center,
                                            child: Container(
                                                width: 237,
                                                height: 313,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                ),
                                                child: Image(image: AssetImage('assets/images/suntze.png'),fit: BoxFit.cover,)),
                                          ),
                                          SizedBox(height: 10,),
                                          Row(
                                            children: [
                                              Text('The Kite Runner',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Color(0xFF121212)),),
                                              Spacer(),
                                              SizedBox(width:24,height:24,child: Image(image: AssetImage('assets/Icons/Heart@2x.png')))
                                            ],
                                          ),
                                          SizedBox(height: 10,),
                                          Image(image: AssetImage('assets/images/gooday.png')),
                                          SizedBox(height: 10,),
                                          Text('Lorem ipsum dolor sit amet, consectetur\n adipiscing elit. Viverra dignissim ac ac ac. Nibh\n et sed ac, eget malesuada.',
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFFA6A6A6)
                                            ),
                                          ),
                                          SizedBox(height: 20,),
                                          Text('Review',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Color(0xFF121212)
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              Image(image: AssetImage('assets/Icons/yellowStar.png')),
                                              SizedBox(width: 5,),
                                              SizedBox(
                                                  width: 24,height: 24,
                                                  child: Image(image: AssetImage('assets/Icons/Star@2x.png'))),
                                              SizedBox(width: 5,),
                                              Text('(4.0)')
                                            ],
                                          ),
                                          SizedBox(height: 15,),
                                          Row(
                                            children: [
                                              Image(image: AssetImage('assets/Icons/Minusgray.png')),
                                              SizedBox(width: 10,),
                                              Text('1',
                                                style: TextStyle(
                                                    fontSize: 20
                                                ),
                                              ),
                                              SizedBox(width: 10,),
                                              Image(image: AssetImage('assets/Icons/pluspurple.png')),
                                              SizedBox(width: 10,),
                                              Text('\$ 14.99'),
                                            ],
                                          ),
                                          SizedBox(height: 20,),
                                          Row(
                                            children: [
                                              SizedBox(
                                                width: 200,
                                                height: 48,
                                                child: ElevatedButton(
                                                    onPressed: (){},
                                                    style: ElevatedButton.styleFrom(
                                                        backgroundColor: Color(0xFF54408C),
                                                        foregroundColor: Colors.white
                                                    ),
                                                    child: Text('Continue shopping')
                                                ),
                                              ),
                                              TextButton(onPressed: (){
                                                Navigator.push(context,
                                                    MaterialPageRoute(builder: (_){return Cart();})
                                                );
                                              }, child: Text('View cart',
                                                style: TextStyle(
                                                  color: Color(0xFF54408C),
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ))
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              });
                        },
                        child: topofweekcards('assets/images/suntze.png', 'The Kite Runner', '\$14.99')),
                  ],
                ),
              ),
              SizedBox(height: 17,),
              Row(
                children: [
                  Text('Best Vendors',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF121212),
                    ),
                  ),
                  Spacer(),
                  TextButton(onPressed: (){}, child: Text('See all',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF54408C),
                    ),
                  )),
          
                ],
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Image(image: AssetImage('assets/images/warehouse.png'),),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/kuromi.png')),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/gooday.png')),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/craneandco.png')),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/warehouse.png'),),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/kuromi.png')),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/gooday.png')),
                    SizedBox(width: 10,),
                    Image(image: AssetImage('assets/images/craneandco.png')),
                    SizedBox(width: 10,),
                  ],
                ),
              ),
              SizedBox(height: 17,),
              Row(
                children: [
                  Text('Authors',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF121212),
                    ),
                  ),
                  Spacer(),
                  TextButton(onPressed: (){}, child: Text('See all',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF54408C),
                    ),
                  )),
          
                ],
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    topofweekcards('assets/images/johnfree.png', 'John Freeman', 'Writer'),
                    SizedBox(width: 20,),
                    topofweekcards('assets/images/richerdpriston.png', 'Richard', 'Writer'),
                    SizedBox(width: 20,),
                    topofweekcards('assets/images/abraham.png', 'Abraham', 'Novelist'),
                    SizedBox(width: 20,),
                    topofweekcards('assets/images/johnfree.png', 'John Freeman', 'Writer'),
                    SizedBox(width: 20,),
                    topofweekcards('assets/images/richerdpriston.png', 'Richard', 'Writer'),
                    SizedBox(width: 20,),
                    topofweekcards('assets/images/abraham.png', 'Abraham', 'Novelist'),
                    SizedBox(width: 20,),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
