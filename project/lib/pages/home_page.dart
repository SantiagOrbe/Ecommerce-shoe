import 'package:flutter/material.dart';
import 'package:project/components/bottom_nav_bar.dart';
import 'package:project/pages/cart_page.dart';
import 'package:project/pages/shop_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  int _selectedIndex = 0;

  void navigateBottomBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = [
    const ShopPage(),

    const CartPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      bottomNavigationBar: MyBottomNav( 
      onTabChange: (index) => navigateBottomBar(index)) ,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Builder(
          builder: (context) => IconButton(
              icon: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Icon(
                  Icons.menu,
                  color: Colors.black,
                ),
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ), 
        ),
      ),

      // logo drawer
      drawer: Drawer(
        backgroundColor: Colors.grey[900],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                  DrawerHeader(
                child: Image.asset(
                  'assets/images/Nike-Logo.png',
                  color: Colors.white,
                ),
              ),
              
              // other pages
              Padding(
                padding: EdgeInsetsGeometry.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.home, 
                    color: Colors.white,
                  ),
                  onTap: () {
                    Navigator.pop(context); // Cierra el Drawer
                    Navigator.pushNamed(context, '/intro'); // Navega a Home
                  },
                  title: Text(
                    'Home',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsetsGeometry.only(left: 25.0),
                child: ListTile(
                  leading: Icon(
                    Icons.info, 
                    color: Colors.white,
                  ),
                  onTap: () {
                    Navigator.pop(context); 
                    Navigator.pushNamed(context, '/about_page'); 
                  },
                  title: Text(
                    'About',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              ],
            ),

            Padding(
              padding: EdgeInsetsGeometry.only(left: 25.0, bottom: 25.0),
              child: ListTile(
                leading: Icon(
                  Icons.logout, 
                  color: Colors.white,
                ),
                title: Text(
                  'Log out',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
    );
  }
}