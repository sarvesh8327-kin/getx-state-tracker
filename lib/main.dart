import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const GetMaterialApp(
    debugShowCheckedModeBanner: false,
    home: TaskTrackerHome(),
  ));
}

class TaskController extends GetxController {
  var totalTasksCompleted = 0.obs;
  var currentTaskName = "Learning GetX State".obs;
  var quickNotes = <String>[].obs;

  void incrementTaskCount() {
    totalTasksCompleted.value++;
  }

  void resetProgress() {
    totalTasksCompleted.value = 0;
  }

  void addNote(String note) {
    if (note.isNotEmpty) {
      quickNotes.add(note);
    }
  }
}

class TaskTrackerHome extends StatelessWidget {
  const TaskTrackerHome({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskController controller = Get.put(TaskController());
    final TextEditingController textController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Dev Progress Tracker'),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Current Module:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Obx(() => Text(
              controller.currentTaskName.value,
              style: const TextStyle(fontSize: 22, color: Colors.deepPurple),
            )),
            const SizedBox(height: 24),
            Card(
              elevation: 4,
              color: Colors.deepPurple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Tasks Completed:",
                      style: TextStyle(fontSize: 18),
                    ),
                    Obx(() => Text(
                      '${controller.totalTasksCompleted.value}',
                      style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple),
                    )),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text("Learning Notes:", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: const InputDecoration(
                      hintText: 'e.g., Obx() requires .obs variables',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.add_box, color: Colors.deepPurple, size: 36),
                  onPressed: () {
                    controller.addNote(textController.text);
                    textController.clear();
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() => ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.quickNotes.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                  title: Text(controller.quickNotes[index]),
                );
              },
            )),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "btn1",
            onPressed: () => controller.incrementTaskCount(),
            backgroundColor: Colors.deepPurple,
            child: const Icon(Icons.plus_one, color: Colors.white),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: "btn2",
            onPressed: () => controller.resetProgress(),
            backgroundColor: Colors.redAccent,
            mini: true,
            child: const Icon(Icons.refresh, color: Colors.white),
          ),
        ],
      ),
    );
  }
}