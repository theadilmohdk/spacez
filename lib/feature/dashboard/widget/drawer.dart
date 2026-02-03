import 'package:flutter/material.dart';
import 'package:peace_radio/common/const/app_assets.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: Column(
        children: [
          DrawerHeader(child: Image.asset(AppAssets.logo)),
          ListTile(
            selected: true,
            leading: Icon(Icons.home),
            title: Text('HOME'),
          ),
          ListTile(leading: Icon(Icons.school), title: Text('COURSE')),
          ListTile(
            leading: Icon(Icons.hourglass_empty),
            title: Text('SLEEPER TIMER'),
          ),
          ListTile(
            leading: Icon(Icons.adaptive.share),
            title: Text('SHARE APP'),
          ),
          ListTile(
            leading: Icon(Icons.star_half_outlined),
            title: Text('RATE APP'),
          ),
          ListTile(leading: Icon(Icons.chat), title: Text('FEEDBACK')),
          ListTile(
            leading: Icon(Icons.monetization_on_rounded),
            title: Text('DONATE'),
          ),
          Divider(),
          ListTile(leading: Icon(Icons.settings), title: Text('SETTINGS')),
        ],
      ),
    );
  }
}
