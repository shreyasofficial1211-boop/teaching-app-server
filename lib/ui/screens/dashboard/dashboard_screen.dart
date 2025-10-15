import 'package:flutter/material.dart';
import '../../../models/user.dart';

class DashboardScreen extends StatelessWidget {
  final User user;
  const DashboardScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Dashboard - ${user.name}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: const Text('Welcome'),
                subtitle: Text(user.email),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.schedule),
                    title: Text('Time Table'),
                  ),
                  ListTile(leading: Icon(Icons.home), title: Text('Homework')),
                  ListTile(
                    leading: Icon(Icons.how_to_reg),
                    title: Text('Daily Attendance'),
                  ),
                  ListTile(leading: Icon(Icons.chat), title: Text('Remarks')),
                  ListTile(
                    leading: Icon(Icons.request_page),
                    title: Text('Leave Application'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
