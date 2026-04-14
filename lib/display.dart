import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_getx/update.dart';
import 'user_controller.dart';
class DisplayScreen extends StatelessWidget {
  const DisplayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataCont = Get.find<UserController>();
    return Scaffold(
      body:Obx(()=> Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("UserName",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
          SizedBox(height: 5,),
          Text(dataCont.name.value,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w300),),
          SizedBox(height: 10,),
          Text("Email",style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500),),
          SizedBox(height: 5,),
          Text(dataCont.email.value,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w300),),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){
            Get.to(Update());
          }, child:Text("Edit",style: TextStyle(fontSize: 18,fontWeight: FontWeight.w500),),style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)
          ),)
        ],
      ),),
    );
  }
}
