import 'package:bazar/basic_app/cart.dart';
import 'package:bazar/basic_app/category.dart';
import 'package:bazar/basic_app/home_body.dart';
import 'package:bazar/basic_app/profile.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;

  List<Widget> list_items = [HomeBody(), Category(), Cart(), Profile()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: Icon(Icons.search, color: Colors.black),
        title: Text(
          text(selectedIndex),
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) {
                    return Scaffold(
                      appBar: AppBar(
                        backgroundColor: Colors.white,
                        centerTitle: true,
                        leading: GestureDetector(
                            onTap: (){
                              Navigator.pop(context);
                            },
                            child: Icon(Icons.arrow_back)),
                        title: Text(
                          'Notifications',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      body: Container(
                        color: Colors.white,
                        width: double.infinity,
                        height: double.infinity,
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Current',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF121212),
                                  ),
                                ),
                              ),
                              SizedBox(height: 18,),
                              notification(
                               image:  'assets/images/thedaven.png' ,
                                title:  'Carrie Fisher',
                                 rich1:  'On the Way',
                                rich2:  '1 items',
                                color: 1
                              ),
                              SizedBox(height: 18,),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'October 2021',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF121212),
                                  ),
                                ),
                              ),
                              SizedBox(height: 16,),
                              notification(
                                image: 'assets/images/carrierfisher.png',
                                title: 'The Da vinci Code',
                                rich1: 'Deliverd',
                                rich2: '1 items',
                                color: 2
                              ),
                              notification(
                                image: 'assets/images/thewaiting.png',
                                title: 'Carrie Fisher',
                                rich1: 'Deliverd',
                                rich2: '5 items',
                                color: 2
                              ),
                              notification(
                                image: 'assets/images/bright.png',
                                title: 'the Waiting',
                                rich1: 'Cancelled',
                                rich2: '2 items',
                                color: 3
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
            child: Icon(
              Icons.notifications_active,
              color: Colors.black,
              size: 30,
            ),
          ),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(color: Colors.white),
          width: double.infinity,
          height: 690,
          child: list_items[selectedIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Color(0xFF54408C),
        unselectedItemColor: Color(0xFFA6A6A6),
        currentIndex: selectedIndex,
        onTap: (val) => setState(() {
          selectedIndex = val;
        }),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Category'),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_rounded),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

String text(int selected) {
  if (selected == 0) {
    return 'Home';
  } else if (selected == 1) {
    return 'Category';
  } else if (selected == 2) {
    return 'Cart';
  } else if (selected == 3) {
    return 'Profile';
  } else {
    return 'Home';
  }
}


Widget notification({
  String image='',
  String title='',
  String rich1='',
  String rich2='',
  int color=0,
})
{
  return Container(
    width: 330,
    height: 80,
    padding: EdgeInsets.all(10),
    decoration: BoxDecoration(
      shape: BoxShape.rectangle,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(
        color: Color(0xFFE8E8E8),
        width: 1,
      ),
    ),
    child: Row(
      children: [
        Image(
          image: AssetImage(image,),
          width: 48,
          height: 48,
        ),
        SizedBox(width: 18),
        Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          mainAxisAlignment:
          MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: Color(0xFF121212),
              ),
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: rich1,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: name(color),
                    ),
                  ),
                  TextSpan(
                    text: '\u2022',
                    style: TextStyle(
                      fontSize: 4,
                      color: Color(0xFFE8E8E8),
                    ),
                  ),
                  TextSpan(
                    text: rich2,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF7A7A7A),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Color name(int num)
{
  if(num ==1) {
    return Color(0xFF3784FB);
  }
  else if(num ==2)
    {
      return Color(0xFF18A057);
    }
  else
    {
      return Color(0xFFEF5A56);
    }
}






