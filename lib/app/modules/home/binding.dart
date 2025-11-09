import 'package:get/get.dart';
import 'package:todo_apps/app/data/provider/task/provider.dart';
import 'package:todo_apps/app/data/services/storage/respository.dart';
import 'package:todo_apps/app/modules/home/controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => HomeController(
        taskRepository: TaskRepository(
          taskProvider: TaskProvider(),
        ),
      ),
    );
  }
}
