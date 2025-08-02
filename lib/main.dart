import 'package:flutter/material.dart';
import 'package:library_app/screens/home_screen.dart';
import 'package:library_app/screens/explore_screen.dart';
import 'package:library_app/screens/mylibrary_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Library App',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'GoogleFonts.inter().fontFamily',
        primarySwatch: Colors.blue,
      ),
      home: MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    ExploreScreen(),
    MylibraryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        color: const Color(0xFF04324A), // Match BottomNavigationBar background
        padding: const EdgeInsets.only(top: 8.0),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          backgroundColor: const Color(0xFF04324A), // #04324A
          selectedItemColor: Colors.greenAccent,
          unselectedItemColor: Colors.white,
          onTap: (int index) => setState(() => _selectedIndex = index),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), label: "Explore"),
            BottomNavigationBarItem(icon: Icon(Icons.book_outlined), label: "My Library"),
          ],
        ),
      ),
    );
  }
}