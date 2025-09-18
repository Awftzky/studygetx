import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studygetx/controller/counter_controller.dart';
import 'package:studygetx/screens/home_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final countX = Get.put(CounterController());

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  Obx(() => MaterialApp(
      theme: (countX.isDark.value)
          ? ThemeData.dark()
          : ThemeData.light(),
      home: HomePage(),
      )
    );
  }
}
