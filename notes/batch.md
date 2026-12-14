# Batch Model

The `Batch` model is the root-level container in Qure's data hierarchy.

It manages a collection of `Collection` objects and provides a controlled interface for accessing and modifying them.

## Responsibilities

- Maintain a list of collections.
- Provide access to collections.
- Support collection lookup by ID.
- Support adding and removing collections.
- Maintain a title.
- Track the model version.

## Encapsulation

The internal collection list is private:

```dart
final _collections = <Collection>[];
```

The public getter returns a shallow copy:

```dart
List<Collection> get collections => List<Collection>.of(_collections);
```

This prevents consumers from directly modifying the internal list while allowing them to inspect its contents.

### Reference Sharing

Collections are intentionally passed and returned by reference.

This is a deliberate architectural decision, not an oversight.

The model hierarchy is:

```text
Batch
 └── Collection
      └── Task
```

Each child model encapsulates its internal state and exposes a controlled API for interacting with it.

Consequently, sharing references between models does not compromise encapsulation.

There is no requirement to create independent copies of child objects when passing them through the hierarchy.

The shallow-copy getter protects the parent's internal collection structure while preserving references to the original collection instances.

## API

| Member | Description |
|---|---|
| `version` | Model version |
| `title` | Read the batch title |
| `rename(String s)` | Rename the batch |
| `collections` | Retrieve a shallow copy of the collection list |
| `collectionById()` | Find a collection by its ID |
| `length` | Number of collections |
| `isEmpty` | Whether the batch contains no collections |
| `isNotEmpty` | Whether the batch contains collections |
| `addCollection()` | Add a collection |
| `removeCollection()` | Remove collections by ID |

## Design Principles

1. **Encapsulation:** Internal collections are never directly exposed.
2. **Reference sharing:** Child objects are shared rather than unnecessarily duplicated.
3. **Controlled mutation:** Modifications happen through the respective model APIs.
4. **Simplicity:** The model contains only the responsibilities necessary for managing its children.

## Status

The Batch model is complete in its current scope.