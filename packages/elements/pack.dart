import '../globals.dart';
import 'batch.dart';

class Pack {
  final List<Batch> _batches;

  final int _version;
  int get version => _version;

  bool _reverse;
  PackType get type => _reverse ? PackType.stack : PackType.queue;
  void toggleType() {
    _reverse = !_reverse;
  }

  Pack({int? version, bool? reverse, List<Batch>? batches})
    : _batches = batches == null ? [] : List<Batch>.of(batches),
      _reverse = reverse ?? false,
      _version = version ?? modelVersion;

  List<Batch> sortedBatches() {
    final List<Batch> result = List<Batch>.of(_batches);
    result.sort((a, b) => a.title.compareTo(b.title));
    if (_reverse) return result.reversed.toList();
    return result;
  }

  List<Batch> query(String query) {
    final normalizedQuery = query.trim().toLowerCase();
    if (query.isEmpty) return [];
    return _batches
        .where((batch) => batch.title.toLowerCase().contains(normalizedQuery))
        .toList();
  }

  int get length => _batches.length;
  bool get isEmpty => _batches.isEmpty;
  bool get isNotEmpty => _batches.isNotEmpty;
  void addBatch(Batch batch) => _batches.add(batch);
  void removeBatch(String id) =>
      _batches.removeWhere((batch) => batch.id == id);
}
