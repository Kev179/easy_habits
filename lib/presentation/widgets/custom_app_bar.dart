import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      flexibleSpace: Container(
        height: 160,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage("assets/images/logo1.jpg"),
                fit: BoxFit.fill)),
      ),
    );
  }
}
