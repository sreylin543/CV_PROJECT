import 'package:flutter/material.dart';
import '../data/sample_projects.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  const ProjectCard({required this.project});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ExpansionTile(
        title: Text(project.title, style: TextStyle(fontWeight: FontWeight.bold)),
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(project.description),
          )
        ],
      ),
    );
  }
}