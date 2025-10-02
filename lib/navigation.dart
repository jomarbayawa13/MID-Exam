import 'package:flutter/material.dart';
import 'pages/home.dart';
import 'pages/about.dart';
import 'pages/step.dart';

class MainNavPage extends StatefulWidget {
  @override
  _MainNavPageState createState() => _MainNavPageState();
}

class _MainNavPageState extends State {
  int _selectedIndex = 2;
  PageController _pageController = PageController(initialPage: 4);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          home(),
          about(),
          step(),
        ],
        onPageChanged: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        elevation: 8.0,
        backgroundColor: Colors.brown[700],
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'ABOUT'),
          BottomNavigationBarItem(icon: Icon(Icons.format_list_numbered), label: 'STEP'),
        ],
      ),
    );
  }


  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
        index,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut
    );
    @override
    void dispose() {
      _pageController.dispose();
      super.dispose();
    }
  }
}