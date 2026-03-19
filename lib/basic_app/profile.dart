import 'package:bazar/auth/login.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Padding(
        padding: const EdgeInsets.only(
          left: 25,
          top: 15,
          bottom: 15,
          right: 15
        ),
        child: Column(
          children: [
            SizedBox(
              width: 340,
              child: Divider(
                thickness: 2,
                color: Color(0xFFE8E8E8),
              ),
            ),
            SizedBox(height: 7,),
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  child: Image(image: AssetImage('assets/images/profile.png'),fit: BoxFit.contain,),
                ),
                SizedBox(width: 15,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Rahma Ashraf',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.bold ),),
                    Text('01554881998', style: TextStyle(color: Color(0xFFA6A6A6),fontWeight: FontWeight.w600,fontSize: 14),),
                  ],
                ),
                Spacer(),
                TextButton(onPressed: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_){return Login();}));
                }, child: Text('Logout',style: TextStyle(color: Color(0xFFEF5A56), fontSize: 14, fontWeight: FontWeight.bold),))

              ],
            ),
            SizedBox(height: 7,),
            SizedBox(
              width: 340,
              child: Divider(
                thickness: 2,
                color: Color(0xFFE8E8E8),
              ),
            ),
            SizedBox(height: 7,),
            ListTile(
              leading: Icon(Icons.person , color: Color(0xFF54408C),),
              title: Text('My Account',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.w500 ),),
              trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFA6A6A6)),
            ),
            SizedBox(height: 10,),
            ListTile(
              leading: Image(image: AssetImage('assets/Icons/Location@2x.png'),width: 22,height: 22,),
              title: Text('Address',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.w500 ),),
              trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFA6A6A6)),
            ),
            SizedBox(height: 10,),
            ListTile(
              leading: Image(image: AssetImage('assets/Icons/Fire@2x.png'),width: 22,height: 22,),
              title: Text('Offers & Promos',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.w500 ),),
              trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFA6A6A6)),
            ),
            SizedBox(height: 10,),
            ListTile(
              leading: Image(image: AssetImage('assets/Icons/Love-Fill@2x-1.png'),width: 22,height: 22,),
              title: Text('Your Favourites',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.w500 ),),
              trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFA6A6A6)),
            ),
            SizedBox(height: 10,),
            ListTile(
              leading: Image(image: AssetImage('assets/Icons/Document@2x.png'),width: 22,height: 22,),
              title: Text('Order History',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.w500 ),),
              trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFA6A6A6)),
            ),
            SizedBox(height: 10,),
            ListTile(
              leading: Image(image: AssetImage('assets/Icons/Chat@2x.png'),width: 22,height: 22,),
              title: Text('Help Center',style: TextStyle(color: Color(0xFF121212),fontSize: 16,fontWeight: FontWeight.w500 ),),
              trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFFA6A6A6)),
            ),
          ],
        ),
      ),
    );
  }
}
