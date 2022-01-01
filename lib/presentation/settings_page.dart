import 'package:easy_habits/presentation/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:easy_habits/application/theme_service.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    return Consumer<ThemeService>(builder: (context, themeService, child) {
      return Scaffold(
          appBar: const PreferredSize(
              preferredSize: Size.fromHeight(100), child: CustomAppBar()),
          body: Form(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              children: [
                const SizedBox(
                  height: 80,
                ),
                Text(
                  "Einstellungen",
                  style: themeData.textTheme.headline1!.copyWith(
                      fontSize: 25,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 4),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  "Projekte: ",
                  style: themeData.textTheme.headline1!.copyWith(
                    fontSize: 14,
                    fontWeight: FontWeight.w200,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Dark Theme",
                        style: Theme.of(context)
                            .textTheme
                            .bodyText1!
                            .copyWith(fontSize: 20)),
                    const SizedBox(
                      width: 15,
                    ),
                    Switch(
                        value: themeService.isDarkModeOn,
                        onChanged: (value) {
                          Provider.of<ThemeService>(context, listen: false)
                              .toggleTheme();
                        })
                  ],
                ),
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
              ],
            ),
          ));
    });
  }
}
