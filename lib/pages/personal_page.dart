import 'package:flutter/material.dart';
import '../data/profile.dart';
import '../widgets/info_card.dart';

class PersonalPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Personal Info")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/sreylin.jpg'),
                ),
                SizedBox(height: 15),
                // --- Your Goal Section ---
                Text(
                  "MY GOAL",
                  style: TextStyle(
                    fontSize: 14, 
                    fontWeight: FontWeight.bold, 
                    color: Colors.blueAccent,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "To become a leading Network Engineer and innovate in the field of Telecommunications.", 
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16, 
                      fontStyle: FontStyle.italic,
                      color: Colors.grey[800],
                    ),
                  ),
                ),
                // -------------------------
              ],
            ),
          ),
          SizedBox(height: 20),
          Divider(), // Adds a nice line between the profile header and info
          SizedBox(height: 10),
          
          InfoCard(label: "Name", value: ProfileData.name),
          InfoCard(label: "Age", value: ProfileData.age),
          InfoCard(label: "Major", value: ProfileData.major),
          InfoCard(label: "Email", value: ProfileData.email),
          InfoCard(label: "Languages", value: ProfileData.languages), 
          InfoCard(label: "Experience", value: ProfileData.experience),
          InfoCard(label: "Bio", value: ProfileData.bio),
          InfoCard(label: "Address", value: ProfileData.address),
          InfoCard(label: "Phone", value: ProfileData.phone),
          InfoCard(label: "Sex", value: ProfileData.sex),
        ],
      ),
    );
  }
}