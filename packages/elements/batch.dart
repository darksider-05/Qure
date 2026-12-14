import '../globals.dart';
import 'collection.dart';

class Batch {
  Batch({required String title}) : _title = title;

  final version = modelVersion;
  final _collections = <Collection>[];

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

  int get length => _collections.length;
  bool get isEmpty => _collections.isEmpty;
  bool get isNotEmpty => _collections.isNotEmpty;
  void addCollection(Collection collection) => _collections.add(collection);
  void removeCollection(String id) =>
      _collections.removeWhere((collection) => collection.id == id);
}
