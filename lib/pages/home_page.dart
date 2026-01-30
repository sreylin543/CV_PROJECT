import 'package:flutter/material.dart';
import 'personal_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to Sreylin's CV", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PersonalPage())),
              child: Text("Explore My Profile"),
            )
          ],
        ),
      ),
    );
  }
}