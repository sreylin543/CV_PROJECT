import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("About Me")),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "I am a GTR student who loves exploring the intersection of Networking and Mobile App Development. I believe Flutter is the future of cross-platform connectivity.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}