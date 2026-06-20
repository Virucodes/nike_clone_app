import 'package:flutter/material.dart';
import 'package:nike/pages/shop_page.dart';
import '../components/bottom_nav_bar.dart';
import '../components/custom_clipper.dart';
import 'cart_page.dart';

class HomePage extends StatefulWidget{
   const HomePage({super.key});
   @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{

   //this selected index is to control the bottom nav bar

  int _selectedIndex = 0;

  //this method will update oru                                                                                             selected index
  //when the the user taps on the bottom bar
 void navigateBottomBar(int index){
    setState(() {
        _selectedIndex = index;
    });
 }

 //page to display
 final List<Widget> _pages = [

   // shop page
   const ShopPage(),

   //cart page
   const CartPage(),
 ];

   @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return  Scaffold(
        backgroundColor: Colors.grey[300],

        bottomNavigationBar: MyBottomNavBar(
             onTabChange: (index) => navigateBottomBar(index),
        ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Builder(
          builder:(context)=> IconButton (
              onPressed: (){
                Scaffold.of(context).openDrawer();
              },
              icon:const Icon(
                  Icons.menu,
                color: Colors.black,
              )
          ),
        ),
      ),
      drawer: Drawer(
        backgroundColor: Colors.grey[900],
        child: Column(
          children: [
            Padding(
              padding:  EdgeInsets.zero,
              child: DrawerHeader(
                decoration: const BoxDecoration(
                   color: Colors.transparent,
                    border: Border(bottom: BorderSide(color: Colors.transparent))
                ),
                child: ClipRect(
                  clipper: BottomCropper(10),
                  child: Align(
                    alignment: Alignment.topCenter,
                    heightFactor: 0.0,
                    child: Image.asset(
                      'lib/images/nike-logo-49337.png',
                      height: 650,
                      width: 200,

                      color: Colors.white,
                    ),
                  ), // Custom clipper
                ),


              ),
            ),

            Divider(
               color: Colors.grey[800],
             )
          ],

        ),

      ),
      body: _pages[_selectedIndex],
    );
  }
}