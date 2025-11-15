import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:food_app/style.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

bool isSwitched = false;

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Style.backgroundcol,
      appBar: AppBar(
        title: Text('Settings'),
        backgroundColor: Style.backgroundcol,
      ),
      body: CupertinoSwitch(
        value: isSwitched,
        onChanged: (value) {
          setState(() {
            Style.changebackgroundcol();
            Style.changetitlecol();
            Style.changecardcol();
            Style.changecatacol();
            Style.changecatacol2();
            Style.changeShadow();
            Style.changenavicol();
            isSwitched = value;
          });
        },
      ),

      //button,
    );
  }
}
