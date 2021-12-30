import 'package:flutter/material.dart';

class CustomNavigationBar extends StatelessWidget {
  const CustomNavigationBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            width: 30,
          ),
          IconButton(icon: Icon(Icons.account_box_rounded), onPressed: () {}),
          Spacer(),
          IconButton(icon: Icon(Icons.menu), onPressed: () {}),
          const SizedBox(
            width: 30,
          )
        ],
      ),
    );
  }
}
