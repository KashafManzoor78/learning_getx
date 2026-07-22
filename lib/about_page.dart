import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:learning_getx/home_page.dart';
import 'package:learning_getx/widgets/custom_button.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Page'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: CustomButton(onPressed: (){
          Get.to(HomePage());
        }, text: 'Go to Home Page'),
      ),
    );
  }
}
