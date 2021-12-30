import 'package:easy_habits/presentation/widgets/projects.dart';
import 'package:flutter/material.dart';

class MainPageForm extends StatelessWidget {
  const MainPageForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Form(
      child: ListView(
        padding: EdgeInsets.all(25),
        children: [
          Projects(),
        ],
      ),
    );
  }
}
