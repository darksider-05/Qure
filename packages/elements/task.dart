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
  TaskStatus _status;
  int _priority;

  String get name => _name;
  String get description => _description;
  TaskStatus get status => _status;
  int get priority => _priority;

  Task._({
    required String name,
    required String description,
    required int priority,
    required TaskStatus status,
    required DateTime created,
    required DateTime modified,
    required String id,
    required int version,
  }) : _description = description,
       _name = name,
       _status = status,
       _id = id,
       _version = version,
       _created = created,
       _modified = modified,
       _priority = (priority > 15 || priority < 0) ? 0 : priority;

  factory Task({
    required String name,
    String description = "",
    int priority = 0,
    TaskStatus status = TaskStatus.incomplete,
    String? created,
    String? modified,
    String? id,
    int? version,
  }) {
    final createdO = created == null
        ? DateTime.now().toUtc()
        : DateTime.parse(created).toUtc();
    final modifiedO = modified == null
        ? createdO
        : DateTime.parse(modified).toUtc();

    return Task._(
      name: name,
      description: description,
      priority: priority,
      status: status,
      created: createdO,
      modified: modifiedO,
      id: id ?? tUID(),
      version: version ?? modelVersion,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': _id,
      'version': _version,
      'name': _name,
      'description': _description,
      'status': _status.name,
      'priority': _priority,
      'created': _created.toUtc().toIso8601String(),
      'modified': _modified.toUtc().toIso8601String(),
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      version: map['version'],
      name: map['name'],
      description: map['description'] ?? '',
      status: TaskStatus.values.byName(map['status']),
      priority: map['priority'] ?? 0,
      created: map['created'],
      modified: map['modified'],
    );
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

String tUID() => "t${const Uuid().v4()}";
