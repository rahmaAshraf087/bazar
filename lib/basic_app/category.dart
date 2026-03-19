


import 'package:bazar/helpers/widgets.dart';
import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.only(
          top: 8,bottom: 10,left: 25,right: 15
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(children: [
                Text('All',style: TextStyle(color:Color(0xFF121212),fontSize: 18,fontWeight: FontWeight.bold ),),
                SizedBox(width: 15,),
                Text('Novels', style: TextStyle(color:Color(0xFFA6A6A6),fontSize: 16, fontWeight: FontWeight.w400 ),),
                SizedBox(width: 15,),
                Text('Self Love', style: TextStyle(color:Color(0xFFA6A6A6),fontSize: 16, fontWeight: FontWeight.w400 ),),
                SizedBox(width: 15,),
                Text('Science', style: TextStyle(color:Color(0xFFA6A6A6),fontSize: 16, fontWeight: FontWeight.w400 ),),
                SizedBox(width: 15,),
                Text('Romantic', style: TextStyle(color:Color(0xFFA6A6A6),fontSize: 16, fontWeight: FontWeight.w400 ),)
              ],),
              SizedBox(height: 15,),
              catagorys('assets/images/thedaven.png', 'The Da vinci Code', '\$19.99', 'assets/images/carrierfisher.png', 'Carrie Fisher', '\$27.12'),
              SizedBox(height: 18,),
              catagorys('assets/images/thegoodsister.png', 'The Good Sister', '\$27.12', 'assets/images/thewaiting.png', 'The Waiting', '\$27.12'),
              SizedBox(height: 18,),
              catagorys('assets/images/whereareyou.png', 'Where Are You', '\$79.99', 'assets/images/bright.png', 'Bright', '\$85.12'),
              SizedBox(height: 18,),
              catagorys('assets/images/thedaven.png', 'The Da vinci Code', '\$19.99', 'assets/images/carrierfisher.png', 'Carrie Fisher', '\$27.12'),
              SizedBox(height: 18,),
              catagorys('assets/images/thegoodsister.png', 'The Good Sister', '\$27.12', 'assets/images/thewaiting.png', 'The Waiting', '\$27.12'),
              SizedBox(height: 18,),
              catagorys('assets/images/whereareyou.png', 'Where Are You', '\$79.99', 'assets/images/bright.png', 'Bright', '\$85.12'),
              SizedBox(height: 18,),
            ],
          ),
        ),
      ),
    );
  }
}
