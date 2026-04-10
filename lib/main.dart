import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:proweamp/pleyer/iu/TreklarPecgs.dart';
import 'package:proweamp/pleyer/iu/home.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>TreklarProvaydir())
    ],
    child: MyApp(),)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}