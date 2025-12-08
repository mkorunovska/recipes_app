import 'package:flutter/material.dart';
import 'package:recipes_app/screens/details.dart';
import 'package:recipes_app/screens/favourites.dart';
import 'package:recipes_app/screens/meals.dart';
import 'package:recipes_app/screens/home.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:recipes_app/services/notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  NotificationService().initNotification();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orangeAccent),
      ),
      initialRoute: "/home",
      routes: {
        "/home": (context) => const MyHomePage(title: "Categories"),
        "/meals": (context) => const MealsPage(),
        "/details": (context) => DetailsPage(),
        "/favourites": (context) => FavouritesPage(),
      },
    );
  }
}
