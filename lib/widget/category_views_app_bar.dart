import 'package:flutter/material.dart';

class CategoryViewsAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  const CategoryViewsAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(Icons.arrow_back_ios_new),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kTextTabBarHeight);
}
