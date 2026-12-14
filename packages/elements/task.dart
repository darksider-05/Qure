import 'package:uuid/uuid.dart';
import '../globals.dart';

class Task {
  final int _version;
  int get version => _version;
  final String _id;
  String get id => _id;

  final DateTime _created;
  DateTime _modified;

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
    String? created,
    String? modified,
    String? id,
    int? version,
  }) : _description = description,
       _name = name,
       _status = status,
       _id = id ?? tUID(),
       _version = version ?? modelVersion,
       _created = created != null
           ? DateTime.parse(created).toUtc()
           : DateTime.now().toUtc(),
       _modified = modified != null
           ? DateTime.parse(modified).toUtc()
           : created != null
           ? DateTime.parse(created).toUtc()
           : DateTime.now().toUtc(),
       _priority = (priority > 15 || priority < 0) ? 0 : priority;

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

String tUID() => "t${const Uuid().v4()}";
