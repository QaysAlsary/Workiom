import 'package:flutter/material.dart';

class MyAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const MyAppbar({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: Icon(Icons.arrow_back_ios,color: Colors.blue,),
      titleSpacing: 0,
      title:Text(title,style: TextStyle(color: Colors.blue),),

    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
