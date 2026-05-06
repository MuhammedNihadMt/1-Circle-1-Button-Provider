
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newproject1/controller/colorprovider.dart';
import 'package:newproject1/view/homescree.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(
  ChangeNotifierProvider(create: (_) => Colorprovider(),
  child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homescree(),
    );
  }
}