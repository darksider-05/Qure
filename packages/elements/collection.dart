import 'package:uuid/uuid.dart';
import '../globals.dart';
import 'task.dart';

class Collection {
  final int _version;
  int get version => _version;
  final String _id;
  String get id => _id;

  final List<Task> _tasks;
  bool _reverse;
  String _title;
  String _description;

  Collection({
    required bool reverse,
    String? id,
    int version = modelVersion,
    String title = "",
    String description = "",
    List<Task>? tasks,
  }) : _reverse = reverse,
       _version = version,
       _title = title,
       _description = description,
       _id = id ?? cUID(),
       _tasks = tasks != null ? List<Task>.of(tasks) : [];

  CollectionType get type =>
      _reverse ? CollectionType.stack : CollectionType.queue;

  String get title => _title;
  String get description => _description;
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

  void update({required String title, required String description}) {
    _title = title;
    _description = description;
  }

  Task? taskById(String id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  void addTask(Task task) => _tasks.add(task);
  void removeTask(String id) => _tasks.removeWhere((task) => task.id == id);

  int get totalPriority => _tasks.fold(0, (sum, task) => sum + task.priority);
}

String cUID() => "c${const Uuid().v4()}";
