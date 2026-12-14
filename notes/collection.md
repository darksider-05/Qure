# Collection Model

## Purpose
A `Collection` manages a group of `Task` objects, their metadata, and how they are presented to the user.

It also serves as an independent storage unit with its own identity and model version.

## Internal Structure

| Property | Purpose |
|---|---|
| `_version` | Identifies the collection's data model version. |
| `_id` | Unique collection identifier, prefixed with `c`. |
| `_tasks` | Private list containing the collection's tasks. |
| `_reverse` | Controls the global ordering direction. |
| `_title` | Collection title. |
| `_description` | Collection description. |

## Identity and Versioning

- Collection IDs are generated using UUID v4 with a `c` prefix.
- IDs can be provided explicitly during construction, particularly during deserialization.
- The collection version defaults to `modelVersion`.
- The version is immutable after construction.

### Storage Considerations

- Deserialization must account for the stored model version.
- Older versions may require migration before constructing the current model.
- Migration logic should be kept separate from the constructor.
- Task versions should also be considered when implementing migrations.

## Collection Type

The collection type is derived from `_reverse`:

- `queue` (`false`): Forward ordering.
- `stack` (`true`): Reverse ordering.

The user can switch between these behaviors at any time using `toggleType()`.

Queue and stack represent presentation order, not different storage mechanisms.

## Sorting

`orderedTasks({SortOrder? order})` returns a new list sorted according to the requested criterion.

| SortOrder | Forward | Reverse |
|---|---|---|
| `nameAlpha` | A → Z | Z → A |
| `modified` | Oldest → Newest | Newest → Oldest |
| `priority` | Lowest → Highest | Highest → Lowest |
| Default (`created`) | Oldest → Newest | Newest → Oldest |

### Important Rules

1. Sorting must never modify the original `_tasks` list.
2. The user must be able to reverse any sorting criterion.
3. Changing collection type must not physically rearrange stored tasks.
4. Sorting direction must remain consistent across all sorting criteria.
5. `orderedTasks()` creates a new list but retains references to the original Task objects.

## Task Management

- `addTask(Task task)`: Adds a task to the collection.
- `removeTask(String id)`: Removes a task by ID.
- `taskById(String id)`: Retrieves a task by ID, or returns `null` if not found.
- `orderedTasks({SortOrder? order})`: Returns tasks in the requested order.

### Copying Behavior

The collection uses shallow copying where necessary.

- Constructor: Creates a new list containing the supplied task references.
- `orderedTasks()`: Creates a new list containing the same task references.
- Individual Task objects are not duplicated.

This means changes to a Task object are reflected wherever that same reference is used, while list operations on returned lists do not modify the collection's internal list.

## Metadata Management

`update({required String title, required String description})` updates the collection's metadata.

The following properties are exposed:

- `title`
- `description`
- `type`
- `length`
- `isEmpty`
- `isNotEmpty`
- `totalPriority`

`totalPriority` is calculated dynamically from the priorities of all contained tasks.

## Design Principles

1. A Collection controls how its tasks are presented, not how they are physically stored.
2. Queue and stack are presentation behaviors.
3. Sorting must not mutate the underlying task list.
4. Shallow copying is sufficient for list isolation.
5. Model versions must support future storage migrations.
6. Derived properties should be calculated rather than redundantly stored.