import 'dart:convert';

import 'package:todo_apps/app/data/services/storage/services.dart';
import 'package:get/get.dart';
import 'package:todo_apps/app/data/models/task.dart';
import 'package:todo_apps/app/core/utils/keys.dart';

class TaskProvider{
  final StorageServices _storage = Get.find<StorageServices>();

  List<Task> readTasks(){
    var tasks = <Task>[];
    jsonDecode(_storage.read(taskKey).toString()).forEach((element) =>
    tasks.add(Task.fromJson(element)),
    );
    return tasks;
  }

  void writeTasks(List<Task> tasks){
    _storage.write(taskKey, jsonEncode(tasks));
  }
}