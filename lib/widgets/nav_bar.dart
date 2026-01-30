import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF004a99)),
            child: Text("Navigation", style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          ListTile(
            leading: Icon(Icons.person), title: Text("Personal Info"),
            onTap: () => Navigator.pushNamed(context, '/personal'),
          ),
          ListTile(
            leading: Icon(Icons.work), title: Text("Projects"),
            onTap: () => Navigator.pushNamed(context, '/projects'),
          ),
        ],
      ),
    );
  }
}