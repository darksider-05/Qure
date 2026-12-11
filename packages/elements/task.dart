import 'package:uuid/uuid.dart';
import '../globals.dart';

class Task {
  final int version = appVersion;
  final _id = tUID();
  String get id => _id;

  final DateTime _created = DateTime.now().toUtc();
  late DateTime _modified = _created;

  DateTime get created => _created;
  DateTime get modified => _modified;

  String _name;
  String _description;
  TaskStatus _status = TaskStatus.incomplete;
  int _priority;

  String get name => _name;
  String get description => _description;
  TaskStatus get status => _status;
  int get priority => _priority;

  Task({
    required String name,
    String description = "",
    int priority = 0,
    TaskStatus status = TaskStatus.incomplete,
  }) : _priority = priority,
       _description = description,
       _name = name,
       _status = status {
    _priority = (_priority > 15 || _priority < 0) ? 0 : _priority;
  }

  void update({
    required String name,
    required String description,
    required TaskStatus status,
    required int priority,
  }) {
    _name = name;
    _description = description;
    _status = status;
    _priority = (priority > 15 || priority < 0) ? _priority : priority;

    _modified = DateTime.now().toUtc();
  }
}

String tUID() => const Uuid().v4();
