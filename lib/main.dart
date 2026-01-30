import 'package:flutter/material.dart';
import 'theme.dart';
import 'pages/home_page.dart';
import 'pages/personal_page.dart';
import 'pages/education_page.dart';
import 'pages/projects_page.dart';
import 'pages/about_page.dart';

void main() {
  runApp(SreylinCVApp());
}

class SreylinCVApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sreylin CV',
      theme: AppTheme.lightTheme,
      // This defines the "links" to your pages
      initialRoute: '/',
      routes: {
        '/': (context) => MainNavigation(), // The wrapper with the nav bar
        '/personal': (context) => PersonalPage(),
        '/education': (context) => EducationPage(),
        '/projects': (context) => ProjectsPage(),
        '/about': (context) => AboutPage(),
      },
    );
  }
}

// This class creates the Bottom Tabs to switch pages
class MainNavigation extends StatefulWidget {
  @override
  _MainNavigationState createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _pages = [
    HomePage(),
    PersonalPage(),
    EducationPage(),
    ProjectsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF004a99), // ITC Blue
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Info"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "ITC"),
          BottomNavigationBarItem(icon: Icon(Icons.code), label: "Projects"),
        ],
      ),
    );
  }
}