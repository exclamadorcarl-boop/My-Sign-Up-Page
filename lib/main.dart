import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'APP DEV',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  void onTabTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
    if (index == 0) {
      debugPrint('Home button is clicked');
    } else if (index == 1) {
      debugPrint('Images button is clicked');
    } else if (index == 2) {
      debugPrint('Shop button is clicked');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 44, 44, 44),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.green), // Colors the drawer menu icon
        title: const Text(
          'APP DEV',
          style: TextStyle(
            color: Color.fromARGB(255, 182, 180, 180),
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),
        centerTitle: true,
        actions: [
          // SEARCH BUTTON
          IconButton(
            icon: const Icon(
              Icons.search,
              color: Colors.grey,
            ),
            onPressed: () {
              debugPrint('Search bar is clicked');
            },
          ),
          // PROFILE BUTTON
          IconButton(
            icon: const Icon(
              Icons.person,
              color: Colors.green,
            ),
            onPressed: () {
              debugPrint('Profile button is clicked');
            },
          ),
          // LOGOUT BUTTON
          IconButton(
            icon: const Icon(
              Icons.logout,
              color: Colors.green,
            ),
            onPressed: () {
              debugPrint('Logout button is clicked');
            },
          ),
        ],
      ),

      // DRAWER
      drawer: Drawer(
        backgroundColor: Color.fromARGB(255, 161, 201, 233),
        child: Column(
          children: [
            const DrawerHeader(
              child: Icon(
                Icons.heart_broken,
                size: 100.0,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: const Text("Contact Us"),
              onTap: () {
                Navigator.pop(context);
                debugPrint("You clicked the Contact Us menu");
              },
            ),
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: const Text("About Us"),
              onTap: () {
                Navigator.pop(context);
                debugPrint("You clicked the About Us menu");
              },
            ),
            ListTile(
              leading: const Icon(Icons.phone_android),
              title: const Text("Shark"),
              onTap: () {
                Navigator.pop(context);
                debugPrint("You clicked the Shark menu");
              },
            ),
          ],
        ),
      ),

      // BODY
      body: const Center(
        child: Text(
          'THIS IS THE BODY',
          style: TextStyle(
            color: Color(0xFF39FF14),
            fontSize: 32,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),

      // FLOATING BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color.fromARGB(255, 16, 174, 223),
        foregroundColor: const Color.fromARGB(255, 17, 17, 17),
        onPressed: () {
          debugPrint('Add (+) button is clicked');
        },
        child: const Icon(Icons.add),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        currentIndex: selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Images',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Shop',
          ),
        ],
      ),
    );
  }
}