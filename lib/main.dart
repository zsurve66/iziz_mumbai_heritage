import 'package:flutter/material.dart';
import 'package:mumbai_heritage_walk/presentation/providers/search_provider.dart';
import 'presentation/app.dart';
import 'presentation/providers/tour_provider.dart';

import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SearchProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => TourProvider(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
