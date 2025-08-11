import 'package:flutter/material.dart';
import 'package:mumbai_heritage_walk/core/routes/app_routes.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mumbai Heritage Walk',
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.indigo),
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.searchTour,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
