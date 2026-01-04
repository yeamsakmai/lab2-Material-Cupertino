import 'package:flutter/cupertino.dart';

class CupertinoLab extends StatelessWidget {
  const CupertinoLab({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: CupertinoPageScaffold(
        backgroundColor: CupertinoColors.systemGroupedBackground,
        navigationBar: const CupertinoNavigationBar(
          middle: Text("iOS Settings Style"),
        ),
        child: SafeArea(
          child: CupertinoListSection.insetGrouped(
            header: const Text("ACCOUNT SETTINGS"),
            footer: const Text("These styles are native to iOS devices."),
            children: [
              CupertinoListTile(
                title: const Text("Profile Details"),
                leading: const Icon(CupertinoIcons.person_circle, color: CupertinoColors.activeBlue),
                trailing: const CupertinoListTileChevron(),
                onTap: () {},
              ),
              CupertinoListTile(
                title: const Text("Notifications"),
                leading: const Icon(CupertinoIcons.bell_fill, color: CupertinoColors.systemRed),
                trailing: const CupertinoListTileChevron(),
                onTap: () {},
              ),
              CupertinoListTile(
                title: const Text("Privacy & Security"),
                leading: const Icon(CupertinoIcons.lock_shield_fill, color: CupertinoColors.systemGreen),
                trailing: const CupertinoListTileChevron(),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}