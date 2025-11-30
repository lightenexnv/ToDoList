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