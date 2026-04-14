import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_getx/display.dart';
import 'package:task_getx/user_controller.dart';

class Update extends StatelessWidget {
  const Update({super.key});

  @override
  Widget build(BuildContext context) {
    late TextEditingController _nameCont = TextEditingController();
    late TextEditingController _emailCont = TextEditingController();
    final setDataCont = Get.find<UserController>();
    return Scaffold(
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          Text("User Name"),
      SizedBox(height: 5,),
      TextField(
        controller: _nameCont,
      ),
      SizedBox(height: 10,),
      Text("Email"),
      SizedBox(height: 5,),
      TextField(
        controller: _emailCont,
      ),
      SizedBox(height: 10,),
      ElevatedButton(onPressed: () {
        setDataCont.updateUserData(_nameCont.text, _emailCont.text);
        Get.defaultDialog(
          title:'Are You Sure',
          middleText: 'Save the Data Now',
          textConfirm: 'Yes',
          textCancel: 'No',
          onConfirm: () => Get.to(DisplayScreen()),
        );

      },
        child: Text("Save"),
        style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50))),
        ],
      ),
    );
  }
}
