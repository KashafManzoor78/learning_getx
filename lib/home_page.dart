import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:learning_getx/widgets/custom_button.dart';
import 'about_page.dart';
import 'controller/app_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    AppController appController = Get.put(AppController());
    return Scaffold(
      appBar: AppBar(
        title: Text('HOME PAGE'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomButton(
                    onPressed: () {
                      Get.snackbar(
                        'Downloading game',
                        'Your game is being downloaded',
                      );
                    },
                    text: ('SnackBar'),
                  ),
                ],
              ),
              SizedBox(height: 20),
              CustomButton(
                onPressed: () {
                  Get.defaultDialog(
                    title: 'Alert',
                    content: Column(
                      children: [
                        Text('Are you sure you want to exit?'),
                        Row(
                          children: [
                            CustomButton(text: 'Yes', onPressed: () {}),
                            SizedBox(width: 20),
                            CustomButton(onPressed: () {}, text: ('Cancel')),
                          ],
                        ),
                      ],
                    ),
                  );
                },
                text: ('Dialog Box'),
              ),
              SizedBox(height: 20),
              CustomButton(
                onPressed: () {
                  Get.off(AboutPage());
                },
                text: 'Go to new page',
              ),
              InkWell(
                child: IconButton(
                  onPressed: () {
                    appController.increment();
                  },
                  icon: Icon(Icons.add),
                  iconSize: 70,
                ),
              ),
              Obx(() => Text(appController.counter.toString(),style: TextStyle(fontSize: 70),)),
              InkWell(
                child: IconButton(
                  onPressed: () {
                    appController.decrement();
                  },
                  icon: Icon(Icons.minimize_outlined),
                  iconSize: 70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
