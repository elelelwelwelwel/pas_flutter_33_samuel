import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 5,
            margin: const EdgeInsets.all(6),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text(
                  "Nama",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("Samuel Prasta Aditya"),
                onTap: () {},
              ),
            ),
          ),
          Card(
            elevation: 5,
            margin: const EdgeInsets.all(6),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.info),
                title: const Text(
                  "Kelas",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("11 PPLG 1"),
                onTap: () {},
              ),
            ),
          ),
          Card(
            elevation: 5,
            margin: const EdgeInsets.all(6),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.phone),
                title: const Text(
                  "Absen",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text("33"),
                onTap: () {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}
