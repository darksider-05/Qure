# Pack Model

## Purpose

A `Pack` manages a group of `Batch` objects and controls how they are arranged and presented in the UI.

It is a runtime-only model responsible for batch organization and presentation behavior.

Unlike `Batch` and `Collection`, a Pack is not an independent storage unit and does not require a unique identity.

## Internal Structure

| Property | Purpose |
|---|---|
| `_version` | Identifies the Pack's data model version. |
| `_batches` | Private list containing references to Batch objects. |
| `_reverse` | Controls the global ordering direction. |

## Identity and Versioning

- Pack does not have a unique ID.
- Its version defaults to `modelVersion`.
- The version is immutable after construction.
- Pack is intended for runtime UI state rather than persistent storage.

## Pack Type

The Pack type is derived from `_reverse`:

- `queue` (`false`): Forward ordering.
- `stack` (`true`): Reverse ordering.

The user can switch between these behaviors at any time using `toggleType()`.

Queue and stack represent presentation order, not different storage mechanisms.

## Sorting

`sortedBatches()` returns a new list of batches sorted alphabetically by title.

| Pack Type | Ordering |
|---|---|
| Queue | A → Z |
| Stack | Z → A |

### Important Rules

1. Sorting must never modify the original `_batches` list.
2. The user must be able to reverse the sorting direction.
3. Changing Pack type must not physically rearrange stored batches.
4. Sorting direction must remain consistent with the current Pack type.
5. `sortedBatches()` creates a new list but retains references to the original Batch objects.

## Derived Properties

| Property | Description |
|---|---|
| `version` | Current Pack model version. |
| `type` | Current queue/stack behavior. |
| `length` | Number of contained batches. |
| `isEmpty` | Whether the Pack contains no batches. |
| `isNotEmpty` | Whether the Pack contains batches. |

These properties are calculated dynamically rather than stored separately, except for the immutable version.

## Batch Management

- `addBatch(Batch batch)`: Adds a batch reference.
- `removeBatch(String id)`: Removes a batch by ID.
- `sortedBatches()`: Returns batches alphabetically sorted according to the current Pack type.
- `query(String query)`: Returns batches whose titles contain the given search query.

The Pack maintains references to existing Batch instances rather than creating independent copies.

### Search Behavior

- Queries are trimmed before processing.
- Matching is case-insensitive.
- Partial title matches are supported.
- An empty or whitespace-only query returns an empty list.
- Searching does not modify the original `_batches` list.

## Construction

The constructor accepts:

| Parameter | Purpose |
|---|---|
| `version` | Optional model version. Defaults to `modelVersion`. |
| `reverse` | Initial ordering direction. Defaults to `false`. |
| `batches` | Optional initial list of Batch references. Defaults to an empty list. |

The supplied batch list is shallow-copied during construction.

This prevents external modifications to the original list from affecting the Pack's internal list.

However, the Batch instances themselves remain shared references.

## Serialization

Pack is currently a runtime-only model and does not implement serialization.

Its state is intended to exist within the UI/runtime context rather than being independently persisted.

## Design Principles

1. A Pack controls the presentation and organization of batches, not their underlying data.
2. Queue and stack are presentation behaviors.
3. Sorting must not mutate the underlying batch list.
4. Shallow copying is sufficient for list isolation.
5. Batch instances are shared references, not independent copies.
6. Pack does not require a unique ID.
7. Pack is separate from the persistent Batch and Collection models.
8. Search operations must not modify the underlying batch list.
9. Pack should remain lightweight and focused on runtime UI state.