import 'package:flutter/material.dart';
import 'package:test1/Home.dart';
import 'package:test1/Settings.dart';

final List<String> names = [
  "Home",
  "Notifications",
  "Donate",
  "Settings",
  "Logout",
];
final List<Icon> icons = [
  Icon(Icons.home),
  Icon(Icons.notifications),
  Icon(Icons.heart_broken),
  Icon(Icons.settings),
  Icon(Icons.logout),
];
final actions = [Home(), Settings(), Settings(), Settings(), Settings()];

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Image.network(
            "https://cdn.pixabay.com/photo/2017/11/14/00/28/wormwood-some-competition-2947198_1280.jpg",
          ),
          Expanded(
            child: ListView.builder(
              itemCount: names.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(
                  names[index],
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                leading: icons[index],
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => actions[index]),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
