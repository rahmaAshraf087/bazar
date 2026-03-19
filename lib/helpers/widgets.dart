
import 'package:flutter/material.dart';


Widget skipbutton(
    VoidCallback onpresed,
    )
{
  return TextButton(
      onPressed: onpresed,
      child: Text('Skip',
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color:Color(0xFF54408C),
        ),
      )
  );
}

Widget onboardingtitle(
    String title
    )
{
  return Text(
    title,
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: Color(0xFF121212),
    ),
  );
}

Widget onboardingdesc(
    String desc,
    )
{
  return Text(
    desc,
     style: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: Color(0xFFA6A6A6),
    ),
    textAlign: TextAlign.center,
  );
}
Widget signwithbutton(
    String label,
    String photopath
    )
{
  return OutlinedButton.icon(
    onPressed: (){},
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: Color(0xFFE8E8E8)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 90,
      )
    ),
    label: Center(
        child: Text(
          label,
    style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF121212),
      ),
    )
    ),
    icon: Image(image: AssetImage(photopath)),
  );
}


Widget customtextformfield({
  String? hint,
  Widget?suffix,
  TextEditingController? controller,
  required String? Function(String?)validator,
  required bool isobseure,
})
{
  return TextFormField(
    decoration: InputDecoration(
      suffixIcon: suffix,
      hintText: hint,
      filled: true,
      fillColor: Color(0xFFFAFAFA),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none
      ),
    ),
    controller:controller,
    validator: validator,
    obscureText: isobseure,
  );
}



Widget coustomelevatedbutton(
    VoidCallback onpressed,
    String title,
    )
{
  return ElevatedButton(
    onPressed: onpressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF54408C),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
    ),
    child: Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    ),
  );
}


Widget topofweekcards(
    String image,
    String title,
    String price
    )
{
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Image(image: AssetImage(image)),
      Text(title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Color(0xFF121212),
      ),
      ),
      Text(price,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF54408C),
        ),),
    ],
  );
}



Widget catagorys(
    String image1,String title1, String price1,
    String image2,String title2, String price2,
    )
{
  return Row(
    children: [
      topofweekcards(image1, title1, price1),
      SizedBox(width: 18,),
      topofweekcards(image2, title2, price2)
    ],
  );
}




Widget containercart({
 required String image,
  required String title,
 required double price,
  required int quantity ,
} )
{
  return Container(
    width: 342,height: 107,
    padding: EdgeInsets.all(10),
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
            child: Image(image: AssetImage(image))),
        SizedBox(width: 10,),
        Column(
          children: [
            Row(
              children: [
                Text(title, style: TextStyle(color: Color(0xFF1A1A1A),fontSize: 14, fontWeight: FontWeight.w600),),
                //Spacer(),
                SizedBox(
                    width: 12.5,height: 13.75,
                    child: Image(image: AssetImage('assets/Icons/trash.png'))),
              ],

            ),
            //Spacer(),
            Row(
              children: [
                Text('\$ $price',style: TextStyle(fontSize: 16,fontWeight: FontWeight.w700,color: Color(0xFF1A1A1A)),),
                //Spacer(),
                SizedBox(
                    width: 23.75,height: 22.37,
                    child: GestureDetector(
                        onTap: (){
                          if(quantity>0)quantity--;
                        },
                        child: Image(image: AssetImage('assets/Icons/Minuscart.png')))),
                Text('$quantity' , style: TextStyle(color: Color(0xFF1A1A1A), fontWeight: FontWeight.w500,fontSize: 14),),
                SizedBox(
                    width: 23.75,height: 22.37,
                    child: GestureDetector(
                        onTap: (){
                          quantity++;
                        },
                        child: Image(image: AssetImage('assets/Icons/Pluscart.png')))),
              ],
            ),
          ],
        )
      ],
    ),
  );
}



Widget rowcart(
    String mess,
    double money,
    )
{
  return Row(
    children: [
      Text(mess,style: TextStyle(fontWeight: FontWeight.w600,fontSize: 16,color: Color(0xFF808080)),),
      Spacer(),
      Text('\$ $money',style: TextStyle(fontSize:16 , fontWeight: FontWeight.w800,color: Color(0xFF1A1A1A)),),
    ],
  );
}