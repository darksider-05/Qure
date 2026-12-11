import '../globals.dart';
import 'task.dart';

class Collection {
  final version = appVersion;
  final _tasks = <Task>[];
  bool _reverse;

  Collection({required bool reverse}) : _reverse = reverse;

  CollectionType get type =>
      _reverse ? CollectionType.stack : CollectionType.queue;

  int get length => _tasks.length;
  bool get isEmpty => _tasks.isEmpty;
  bool get isNotEmpty => _tasks.isNotEmpty;

  List<Task> orderedTasks({SortOrder? order}) {
    final List<Task> result = List<Task>.of(_tasks);
    switch (order) {
      case (SortOrder.nameAlpha):
        result.sort((a, b) => a.name.compareTo(b.name));
        break;
      case (SortOrder.modified):
        result.sort((a, b) => a.modified.compareTo(b.modified));
        break;
      case (SortOrder.priority):
        result.sort((a, b) => a.priority.compareTo(b.priority));
        break;
      case (_):
        result.sort((a, b) => a.created.compareTo(b.created));
        break;
    }
    if (_reverse) return result.reversed.toList();
    return result;
  }

  void toggleType() {
    _reverse = !_reverse;
  }

  void addTask(Task task) => _tasks.add(task);
  void removeTask(String id) => _tasks.removeWhere((task) => task.id == id);
}
