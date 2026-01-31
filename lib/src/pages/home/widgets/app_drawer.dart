import 'package:adijorda/src/pages/home/widgets/drawer_item.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  AppDrawer({super.key});

  final Map<String, Icon> drawerItems = {
    'Adijorda': Icon(Icons.star),
    'Music': Icon(Icons.music_note),
    'Videos': Icon(Icons.video_camera_back),
    'Creative': Icon(Icons.palette),
    'Voices': Icon(Icons.mic),
    'Beats': Icon(Icons.mic),
    'Lyrics': Icon(Icons.menu_book),
    'Gallery': Icon(Icons.camera),
    'Contact': Icon(Icons.phone),
    'About': Icon(Icons.person),
  };

  @override
  Widget build(BuildContext context) {
    return Column(children: [_drawerItemList()]);
  }

  Widget _drawerItemList() {
    return Column(
      children: drawerItems.entries.map((entry) {
        return DrawerItem(title: entry.key, icon: entry.value.icon!);
      }).toList(),
    );
  }
}
