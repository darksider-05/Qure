# Batch Model

The `Batch` model is the root-level container in Qure's data hierarchy.

It manages a collection of `Collection` objects and provides functionality for ordering, accessing, and modifying them.

## Responsibilities

- Maintain a list of collections.
- Support queue and stack behavior.
- Provide configurable collection ordering.
- Support collection lookup by ID.
- Support adding and removing collections.
- Serialize and deserialize batch data.
- Maintain a title and model version.

## Properties

| Property | Description |
|---|---|
| `version` | Model version |
| `title` | Batch title |
| `type` | Current batch type (`queue` or `stack`) |
| `length` | Number of collections |
| `isEmpty` | Whether the batch contains no collections |
| `isNotEmpty` | Whether the batch contains collections |

## Collection Management

The internal collection list is private:

```dart
final List<Collection> _collections;
```

The constructor creates an independent list:

```dart
_collections = List<Collection>.of(collections)
```

This prevents external modifications to the original list from affecting the batch's internal structure.

However, the collection objects themselves are shared references.

### Reference Sharing

Reference sharing is intentional throughout Qure's model hierarchy:

```text
Batch
 └── Collection
      └── Task
```

Each child model encapsulates its internal state and exposes a controlled API for interacting with it.

Sharing references does not compromise encapsulation because consumers cannot directly manipulate the internal state of child models.

There is no need for deep copies when passing objects through the hierarchy.

## Queue and Stack Behavior

The batch maintains a private `_reverse` flag.

The public `type` getter exposes its current behavior:

- `BatchType.queue`: Normal ordering.
- `BatchType.stack`: Reversed ordering.

The flag is also preserved during serialization and deserialization.

## Collection Ordering

`orderedCollections()` returns a newly created, sorted list without modifying the internal collection order.

Supported sorting options:

| SortOrder | Description |
|---|---|
| `nameAlpha` | Alphabetical order by title |
| `modified` | Modification date |
| `priority` | Priority |
| Default (`null`) | Creation date |

After sorting, the result is reversed when the batch operates as a stack.

This provides consistent ordering behavior without maintaining separate implementations for queues and stacks.

## Serialization

`toMap()` serializes the batch into a map containing:

- Model version
- Title
- Collection IDs
- Queue/stack configuration

Collections are represented by their IDs rather than serialized objects.

This avoids duplicating collection data and preserves the separation between batch and collection ownership.

## Deserialization

`Batch.fromMap()` reconstructs a batch using an existing map of available collections.

Collection IDs are resolved against the provided map.

Missing collection references are ignored rather than causing deserialization to fail.

Existing collection instances are reused, preserving reference identity throughout the model hierarchy.

## API

| Member | Description |
|---|---|
| `rename(String s)` | Rename the batch |
| `orderedCollections({SortOrder? order})` | Retrieve sorted collections |
| `collectionById(String id)` | Find a collection by ID |
| `addCollection(Collection collection)` | Add a collection |
| `removeCollection(String id)` | Remove collections by ID |
| `toMap()` | Serialize the batch |
| `Batch.fromMap()` | Deserialize a batch |

## Design Principles

1. **Encapsulation:** Internal collections remain private.
2. **Reference sharing:** Child objects are shared rather than unnecessarily duplicated.
3. **Controlled mutation:** Modifications happen through model APIs.
4. **Separation of ownership:** Batches store collection references and IDs, not independent collection copies.
5. **Non-destructive ordering:** Sorting never modifies the internal collection list.
6. **Consistent behavior:** Queue and stack behavior share the same sorting implementation.
7. **Persistence:** Batch configuration and collection relationships survive serialization.

## Status

The Batch model is complete in its current scope.