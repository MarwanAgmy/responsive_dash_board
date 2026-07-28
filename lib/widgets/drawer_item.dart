import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_dash_board/models/drawer_item_mode.dart';
import 'package:responsive_dash_board/utils/app_styles.dart';

class DrawerItem extends StatelessWidget {
  const DrawerItem({
    super.key,
    required this.drawerItemMode,
    required this.isActive,
  });
  final DrawerItemMode drawerItemMode;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return isActive
        ? ActiveDrawerItem(drawerItemMode: drawerItemMode)
        : InActiveDrawerItem(drawerItemMode: drawerItemMode);
  }
}

class InActiveDrawerItem extends StatelessWidget {
  const InActiveDrawerItem({super.key, required this.drawerItemMode});

  final DrawerItemMode drawerItemMode;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemMode.image),
      title: FittedBox(
        alignment: AlignmentGeometry.centerStart,
        fit: BoxFit.scaleDown,
        child: Text(
          drawerItemMode.title,
          style: AppStyles.styleMedium16(context),
        ),
      ),
    );
  }
}

class ActiveDrawerItem extends StatelessWidget {
  const ActiveDrawerItem({super.key, required this.drawerItemMode});

  final DrawerItemMode drawerItemMode;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(drawerItemMode.image),
      title: Text(drawerItemMode.title, style: AppStyles.styleBold16(context)),
      trailing: Container(
        width: 3.27,
        decoration: BoxDecoration(color: Color(0xFF4EB7F2)),
      ),
    );
  }
}
