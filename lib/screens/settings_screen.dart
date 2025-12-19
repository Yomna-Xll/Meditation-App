import 'package:flutter/material.dart';
import 'package:meditation_app/constants.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: const Color(0xFFF5CEB8),
      ),
      body: ListView(
        children: [
          const UserHeader(), 
          const Divider(),
          SettingsTile(
              icon: Icons.person, title: "Account Settings", press: () {}),
          SettingsTile(
              icon: Icons.notifications, title: "Notifications", press: () {}),
          SettingsTile(
              icon: Icons.lock, title: "Privacy & Security", press: () {}),
          SettingsTile(icon: Icons.help, title: "Help & Support", press: () {}),
          SettingsTile(
              icon: Icons.logout, title: "Logout", press: () {}, isLast: true),
        ],
      ),
    );
  }
}

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFF2BEA1),
              child: Icon(Icons.person, size: 40, color: Colors.white)),
          SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Shishir",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("shishir@email.com", style: TextStyle(color: Colors.grey)),
            ],
          )
        ],
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback press;
  final bool isLast;
  const SettingsTile(
      {super.key,
      required this.icon,
      required this.title,
      required this.press,
      this.isLast = false});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: press,
      leading: Icon(icon, color: kTextColor),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      textColor: isLast ? Colors.red : kTextColor,
    );
  }
}
