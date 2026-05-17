import 'package:crud/provider/ThemeProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Setting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("setting"), centerTitle: true),
      body: Consumer<ThemeProvider>(
        builder: (ctx, provider, _) {
          return SwitchListTile(
            title: Text("Change Theme"),
             subtitle: Text("light theme change "),
            value: provider.getTheme(),
            onChanged: (value) {
              provider.addTheme(value);
            },
          );
        },
      ),
    );
  }
}
