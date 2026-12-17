import 'package:uuid/uuid.dart';

import '../globals.dart';
import 'collection.dart';

class Batch {
  Batch({
    required String title,
    List<Collection>? collections,
    String? id,
    int version = modelVersion,
    bool reverse = false,
  }) : _version = version,
       _title = title,
       _collections = collections == null
           ? []
           : List<Collection>.of(collections),
       _id = id ?? bUID(),
       _reverse = reverse;

  final int _version;
  int get version => _version;

  bool _reverse;
  BatchType get type => _reverse ? BatchType.stack : BatchType.queue;

  final List<Collection> _collections;

  String _title;
  String get title => _title;

  final String _id;
  String get id => _id;

  List<Collection> orderedCollections({SortOrder? order}) {
    final List<Collection> result = List<Collection>.of(_collections);
    switch (order) {
      case (SortOrder.nameAlpha):
        result.sort((a, b) => a.title.compareTo(b.title));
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

  List<Collection> query(String query) {
    if (query.isEmpty) return [];
    final normalizedQuery = query.trim().toLowerCase();
    return _collections
        .where(
          (collection) =>
              collection.title.toLowerCase().contains(normalizedQuery),
        )
        .toList();
  }

  void rename(String s) {
    _title = s;
  }

  void toggleType() {
    _reverse = !_reverse;
  }

  Collection? collectionById(String id) {
    for (final collection in _collections) {
      if (collection.id == id) return collection;
    }
    return null;
  }

  Map<String, dynamic> toMap() {
    return {
      'version': _version,
      'reverse': _reverse,
      'title': _title,
      'id': _id,
      'collections': _collections.map((c) => c.id).toList(),
    };
  }

  factory Batch.fromMap(
    Map<String, dynamic> map,
    Map<String, Collection> availableCollections,
  ) {
    final collectionIds = List<String>.from(map['collections'] ?? []);

    return Batch(
      title: map['title'] ?? '',
      version: map['version'],
      id: map['id'],
      reverse: map['reverse'] ?? false,
      collections: collectionIds
          .map((id) => availableCollections[id])
          .whereType<Collection>()
          .toList(),
    );
  }

  int get length => _collections.length;
  bool get isEmpty => _collections.isEmpty;
  bool get isNotEmpty => _collections.isNotEmpty;
  void addCollection(Collection collection) => _collections.add(collection);
  void removeCollection(String id) =>
      _collections.removeWhere((collection) => collection.id == id);
}

String bUID() => "b${const Uuid().v4()}";
