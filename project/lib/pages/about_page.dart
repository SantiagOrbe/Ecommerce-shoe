import 'package:flutter/material.dart';
import 'package:project/components/bottom_nav_bar.dart';
import 'package:project/pages/cart_page.dart';
import 'package:project/pages/shop_page.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _HomepageState();
}

class _HomepageState extends State<AboutPage> {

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
  
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<String> images = [
    'assets/images/airjordan2.png',
    'assets/images/anta2.png',
    'assets/images/kedtrey2.png',
    'assets/images/kyrie22.png',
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
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [ 
                Text(
                  "About",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32,),
                ),

                const SizedBox(height: 20),

                Text(
                  "We are a shop of high-quality basketball shoes, designed to help athletes of every level feel faster, lighter, and more confident on the court. You can buy the latest models inspired by professional players and enjoy the feeling of flying with every step.",
                  style: TextStyle(color: Colors.grey[700], fontSize: 15,height: 1.8,),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 30),

                Text(
                  "Shoes we offer",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
  
                SizedBox(
                  height: 200,
                  child: PageView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          image: DecorationImage(
                            image: AssetImage('assets/images/anta2.png'),
                            fit: BoxFit.cover
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          image: DecorationImage(
                            image: AssetImage('assets/images/airjordan2.png'),
                            fit: BoxFit.cover
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          image: DecorationImage(
                            image: AssetImage('assets/images/kedtrey2.png'),
                            fit: BoxFit.cover
                          ),
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          image: DecorationImage(
                            image: AssetImage('assets/images/kyrie22.png'),
                            fit: BoxFit.cover
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}