import 'package:easy_habits/presentation/main_page_form.dart';
import 'package:easy_habits/presentation/widgets/custom_app_bar.dart';
import 'package:easy_habits/presentation/widgets/custom_navigation_bar.dart';
import 'package:flutter/material.dart';

import 'create_project_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  _RootWidgetState createState() => _RootWidgetState();
}

class _RootWidgetState extends State<MainPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Scaffold(
      appBar: const PreferredSize(
          preferredSize: Size.fromHeight(100), child: CustomAppBar()),
      body: (const MainPageForm()),
      bottomNavigationBar: const CustomNavigationBar(),
      floatingActionButton: FloatingActionButton(
          backgroundColor: const Color.fromRGBO(254, 185, 63, 50),
          child: Icon(Icons.add),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const CreateProjectPage()),
            );
          }),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
