import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studygetx/controller/counter_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final C = Get.find<CounterController>(); // WAJIB DALAM SETIAP STATE MANAGEMENT
    return Scaffold(
      body: Center(
        child: Obx(() => Text('Angka ${C.counter}' , style: TextStyle(fontSize: 30),), // MENGGUNAKAN
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            C.decrement();
            C.changeTheme();// FUNC COUNTER CONTROLLER
          },
        child: Icon(Icons.add),
      ),
    );
  }
}
