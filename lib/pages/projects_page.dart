import 'package:flutter/material.dart';
import '../data/sample_projects.dart';
import '../widgets/project_card.dart';

class ProjectsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Projects")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: myProjects.length,
        itemBuilder: (context, index) {
          return ProjectCard(project: myProjects[index]);
        },
      ),
    );
  }
}