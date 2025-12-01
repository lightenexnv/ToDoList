import 'package:flutter/material.dart';
import 'package:statemanagementpractice/controllers/controller.dart';
import 'package:get/get.dart';

class TodoPage extends StatelessWidget {
  TodoPage({super.key});

  final ToDoController controller = Get.put(ToDoController());
  final TextEditingController textController = TextEditingController();
  final ThemeController theme = Get.put(ThemeController());
  final GreetingController greeting = Get.put(GreetingController());


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                    child: Obx(()=> Text(greeting.greet.value,style:
                    TextStyle(fontSize: Get.height*0.03),),)
                                  ),
                    IconButton(onPressed: (){
                      theme.ToggleDark();
                      }, icon: Icon(Icons.dark_mode)
                    )
                  ],
                ),
                SizedBox(height: Get.height*0.05),
                Row(
                  children: [

                    Expanded(
                      child: Obx(() => TextField(
                        controller: textController,
                        decoration: InputDecoration(
                          hintText: "Enter your task",

                          filled: true,
                          fillColor: theme.isDark.value
                              ? Colors.grey.shade800
                              : Color(0xFFDCDDDF),
                          hintStyle: TextStyle(
                            color: theme.isDark.value
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),

                        ),
                      ),)
                    ),

                    const SizedBox(width: 10),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff14CBB4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),

                        onPressed: () {
                          if(textController.text.trim().isEmpty){
                            Get.snackbar("Task Title is Empty","Pls Enter the Task Name",snackPosition: SnackPosition.BOTTOM);
                          }else{
                            controller.addtask(textController.text.trim());
                          }
                          textController.clear();
                        },
                        child:Obx(()=> Text(
                          "ADD",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.isDark.value
                                ? Colors.black
                                : Colors.white,
                          ),
                        ),)
                      ),
                    )
                  ],
                ),


                SizedBox(height: Get.height*0.05),
                Center(
                  child: SizedBox(
                    height: Get.height*0.25,
                    width: Get.height*0.25,
                    child: CircularProgressIndicator(
                      strokeWidth: 22,
                      value: 0.5,
                      backgroundColor: Colors.teal.shade100,
                      valueColor: AlwaysStoppedAnimation(Color(0xff14CBB4)),
                    ),
                  ),
                ),
                SizedBox(height: Get.height*0.05),
                Center(
                  child: Column(
                    children: const [
                      Text(
                        "65%",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "completed",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Text(
                    "Task Tasks",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                Obx(()=> controller.tasks.isEmpty?
                Center(child: Text("No tasks added")):
                ListView.builder(shrinkWrap: true,
                    physics:
                    const NeverScrollableScrollPhysics(),
                    itemCount: controller.tasks.length,
                    itemBuilder: (context,index) {
                  final task = controller.tasks[index];
                  return Card(child: ListTile(leading: Transform.scale(
                    scale: 1.3,
                    child: Checkbox(
                      activeColor: Colors.teal,
                      checkColor: theme.isDark.value
                          ? Colors.white
                          : Colors.white,
                      shape: const CircleBorder(),
                      value: task.isDone,
                      onChanged: (_) =>
                          controller.taskStatus(index),
                    ),
                  ),

                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () =>
                          controller.deleteTask(index),
                    ),
                  ),);
                    }))


              ],
            ),
          )),
    );
  }
}