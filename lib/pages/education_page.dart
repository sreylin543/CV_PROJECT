import 'package:flutter/material.dart';

class EducationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Education & Training"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("Academic Journey"),
            _buildEducationCard(
              institution: "Institute of Technology of Cambodia (ITC)",
              degree: "Engineer's Degree in GTR",
              period: "2021 - Present",
              description: "Specializing in Génie des Télécommunications et Réseaux. Focus on network infrastructure and cybersecurity.",
              isITC: true,
            ),
            const SizedBox(height: 20),
            _buildSectionHeader("Professional Training"),
            _buildEducationCard(
              institution: "Electricité du Cambodge (EDC)",
              degree: "Internship Trainee",
              period: "August-Octorber 2025",
              description: "Hands-on training in Telecommunications and SCADA systems for power grid monitoring.",
              isITC: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ),
    );
  }

  Widget _buildEducationCard({
    required String institution,
    required String degree,
    required String period,
    required String description,
    required bool isITC,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(institution, 
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF004a99))),
                ),
                Icon(isITC ? Icons.school : Icons.bolt, color: isITC ? Colors.blue : Colors.orange),
              ],
            ),
            const SizedBox(height: 5),
            Text(degree, style: const TextStyle(fontWeight: FontWeight.w500)),
            Text(period, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            const Divider(),
            Text(description, style: const TextStyle(fontSize: 14, color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}