import 'package:easy_habits/presentation/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String? validateStreak(String? input) {
      const regex = """(?:\b|-)([1-9]{1,2}[0]?|100)\b""";
    }

    final themeData = Theme.of(context);
    return Scaffold(
        appBar: const PreferredSize(
            preferredSize: Size.fromHeight(100), child: CustomAppBar()),
        body: Form(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            children: [
              SizedBox(
                height: 80,
              ),
              Text(
                "Dein Profil!",
                style: themeData.textTheme.headline1!.copyWith(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 4),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Projekte: ",
                style: themeData.textTheme.headline1!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w200,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                    labelText: "Streak Rekord: ",
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.label_important)),
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                    labelText: "Streak Ziel",
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.label_important)),
              ),
              SizedBox(
                height: 20,
              ),
              TextFormField(
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                    labelText: "Start Datum",
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.label_important)),
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: Text(
                  "Lege die Priorität fest:",
                  style: themeData.textTheme.headline1!.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w200,
                  ),
                ),
              ),
              FloatingActionButton(
                  backgroundColor: const Color.fromRGBO(254, 185, 63, 50),
                  child: Icon(Icons.chevron_left),
                  onPressed: () {
                    Navigator.pop(context);
                  }),
            ],
          ),
        ));
  }
}
