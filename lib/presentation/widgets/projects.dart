import 'package:flutter/material.dart';

class Projects extends StatelessWidget {
  const Projects({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 150,
        width: 300,
        color: Colors.transparent,
        child: Container(
          decoration: const BoxDecoration(
            color: Color.fromRGBO(254, 185, 63, 150),
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: const Center(child: Text("Projekt 2")),
        ));
  }
}
