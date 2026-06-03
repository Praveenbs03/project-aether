import 'package:flutter/material.dart';
import 'package:project_aether/widgets/chat_widget.dart';
import 'package:project_aether/widgets/countdown_widget.dart';
import 'package:project_aether/widgets/raid_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text('Project Aether'),
      ),
      body:Column(
        children: [
          CountdownWidget(),
          SizedBox(height: 16),
          RaidWidget(),
          SizedBox(height: 16),
          Expanded(child: ChatWidget()),
        ],
      )
    );
  }
}