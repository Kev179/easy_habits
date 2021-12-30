import 'package:easy_habits/presentation/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CreateProjectPage extends StatelessWidget {
  const CreateProjectPage({Key? key}) : super(key: key);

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
                "Starte dein Projekt!",
                style: themeData.textTheme.headline1!.copyWith(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 4),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Lege dein Projeklt an:",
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
                    labelText: "Project Name",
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
              Center(
                child: RatingBar.builder(
                  initialRating: 3,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                  itemBuilder: (context, _) => Icon(
                    Icons.star,
                    color: Colors.amber,
                  ),
                  onRatingUpdate: (rating) {
                    print(rating);
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(
                      backgroundColor: const Color.fromRGBO(254, 185, 63, 50),
                      child: Icon(Icons.chevron_left),
                      onPressed: () {
                        Navigator.pop(context);
                      }),
                  const SizedBox(
                    width: 150,
                    height: 200,
                  ),
                  FloatingActionButton(
                      backgroundColor: const Color.fromRGBO(254, 185, 63, 50),
                      child: Icon(Icons.add),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          backgroundColor: Color.fromRGBO(254, 185, 63, 100),
                          content: Text("Projekt erstellt"),
                        ));
                      }),
                ],
              ),
            ],
          ),
        ));
  }
}
