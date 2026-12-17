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
    bool reverse = false,
    String? id,
    int version = modelVersion,
    required String title,
    required String description,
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
  int get priority => _tasks.fold(0, (prev, task) => prev + task.priority);

  DateTime get created {
    if (_tasks.isEmpty) return DateTime.now();

    return _tasks
        .map((task) => task.created)
        .reduce((a, b) => a.isBefore(b) ? a : b);
  }

  DateTime get modified {
    if (_tasks.isEmpty) return DateTime(0);

    return _tasks
        .map((task) => task.modified)
        .reduce((a, b) => a.isAfter(b) ? a : b);
  }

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

  List<Task> query(String query) {
    if (query.isEmpty) return [];
    final normalizedQuery = query.trim().toLowerCase();
    return _tasks
        .where((task) => task.name.toLowerCase().contains(normalizedQuery))
        .toList();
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

  Map<String, dynamic> toMap() {
    return {
      'id': _id,
      'version': _version,
      'title': _title,
      'description': _description,
      'reverse': _reverse,
      'tasks': _tasks.map((task) => task.id).toList(),
    };
  }

  factory Collection.fromMap(
    Map<String, dynamic> map,
    Map<String, Task> availableTasks,
  ) {
    final taskIds = List<String>.from(map['tasks'] ?? []);

    return Collection(
      id: map['id'],
      version: map['version'] ?? modelVersion,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      reverse: map['reverse'] ?? false,
      tasks: taskIds.map((id) => availableTasks[id]).whereType<Task>().toList(),
    );
  }

  void addTask(Task task) => _tasks.add(task);
  void removeTask(String id) => _tasks.removeWhere((task) => task.id == id);
}

String cUID() => "c${const Uuid().v4()}";
