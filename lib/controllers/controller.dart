import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});

}

class ToDoController extends GetxController {

  final tasks = <Task>[].obs;

  void addtask(String title){
    tasks.add(Task(title: title));
    
  }

  void taskStatus(int index){
    tasks[index].isDone = !tasks[index].isDone;
    tasks.refresh();
  }

  void deleteTask(int index){
    tasks.removeAt(index);
  }
}

class ThemeController extends GetxController{
  RxBool isDark = false.obs;

  void ToggleDark(){
    isDark.value = !isDark.value;
    Get.changeThemeMode(
      isDark.value? ThemeMode.dark:ThemeMode.light
    );
  }
}

class GreetingController extends GetxController{
  RxString greet = "".obs;
  @override
  void onInit(){
    updateGreeting();
    super.onInit();
  }

  void updateGreeting(){
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      greet.value = "Good Morning";
    } else if (hour >= 12 && hour < 16) {
      greet.value = "Good Afternoon";
    } else if (hour >= 16 && hour < 20) {
      greet.value = "Good Evening";
    } else {
      greet.value = "Good Night";
    }
  }
}