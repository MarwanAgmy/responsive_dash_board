import 'package:flutter/material.dart';

import '../models/drawer_item_mode.dart';
import '../utils/app_images.dart';
import 'drawer_item.dart';

class CustomDrawerListView extends StatefulWidget {
  const CustomDrawerListView({super.key});

  @override
  State<CustomDrawerListView> createState() => _CustomDrawerListViewState();
}

class _CustomDrawerListViewState extends State<CustomDrawerListView> {
  int activeIndex = 0;

  final List<DrawerItemMode> items = [
    DrawerItemMode(title: 'Dashboard', image: Assets.imagesDashboard),
    DrawerItemMode(title: 'My Transaction', image: Assets.imagesMyTransctions),
    DrawerItemMode(title: 'Statistics', image: Assets.imagesStatistics),
    DrawerItemMode(title: 'Wallet Account', image: Assets.imagesWalletAccount),
    DrawerItemMode(title: 'My Investments', image: Assets.imagesMyInvestments),
  ];
  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: ((context, index) {
        return GestureDetector(
          onTap: () {
            if (activeIndex != index) {
              setState(() {
                activeIndex = index;
                print(activeIndex);
              });
            }
          },
          child: Padding(
            padding: const EdgeInsets.only(top: 20),
            child: DrawerItem(
              drawerItemMode: items[index],
              isActive: activeIndex == index,
            ),
          ),
        );
      }),
    );
  }
}
