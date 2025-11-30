import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text('S'),
                      ),
                      const SizedBox(width: 8.0),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Welcome back,'),
                          Text('Nayem Siddique', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('User Profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.0)),
            ),
            // Profile Info
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.blue,
                    child: Text('SN', style: TextStyle(fontSize: 24, color: Colors.white)),
                  ),
                  const SizedBox(height: 16.0),
                  _buildProfileInfoCard('Name', 'Nayem Siddique'),
                  _buildProfileInfoCard('Student ID', '2220816'),
                  _buildProfileInfoCard('Email', '2220816@iub.edu.bd'),
                ],
              ),
            ),
            // Bio/Story
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Bio / Story', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.0)),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "\"I'm currently focusing on my final year, balancing studies with building side projects. I believe financial health is key to academic success. I love hiking on weekends and planning my next big travel adventure!\"",
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                "(Note: Students should replace the text above with their own description here!)",
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildProfileInfoCard(String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }}
