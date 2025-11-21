import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Réglages",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            SwitchListTile(
              value: true,
              onChanged: (value) {},
              title: const Text("Mode sombre"),
            ),

            const Divider(),

            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Compte"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("À propos"),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
