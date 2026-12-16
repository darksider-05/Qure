import '../globals.dart';
import 'collection.dart';

class Batch {
  Batch({
    required String title,
    int version = modelVersion,
    required List<Collection> collections,
  }) : _version = version,
       _title = title,
       _collections = List<Collection>.of(collections);

  final int _version;

  int get version => _version;
  final List<Collection> _collections;

  String _title;
  String get title => _title;
  void rename(String s) {
    _title = s;
  }

  List<Collection> get collections => List<Collection>.of(_collections);

  Collection? collectionById(String id) {
    for (final collection in _collections) {
      if (collection.id == id) return collection;
    }
    return null;
  }

  Map<String, dynamic> toMap() {
    return {
      'version': _version,
      'title': _title,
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
      version: map['version'] ?? modelVersion,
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
