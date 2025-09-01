import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_learndeck/Provider/AllClassesProvider.dart';
import 'package:students_learndeck/Provider/AnnouncementPovider.dart';
import 'package:students_learndeck/Provider/DashboardProvider.dart';
import 'package:students_learndeck/Provider/DescriptionProvider.dart';
import 'package:students_learndeck/Provider/ExploreProvider.dart';
import 'package:students_learndeck/Provider/PearlProvider.dart';
import 'package:students_learndeck/Provider/PurchaseProvider.dart';
import 'package:students_learndeck/Provider/StudyPageProvider.dart';
import 'package:students_learndeck/Screens/welcomescreen.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
@override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => DashBoardProvider()),
        ChangeNotifierProvider(create: (_) => StudyPageProvider()),
        ChangeNotifierProvider(create: (_) => ExploreProvider()),
        ChangeNotifierProvider(create: (_) => PurchaseProvider()), 
        ChangeNotifierProvider(create: (_) => AnnouncementProvider()),
        ChangeNotifierProvider(create: (_) => PearlProvider()),
        ChangeNotifierProvider(create: (_) => AllClassesProvider()),
        ChangeNotifierProvider(create: (_) => DescriptionProvider()),
      ],
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
        title: 'Home',
        home: WelcomeScreen(),
    );
      },
    );
  }
}
