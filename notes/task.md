# Task Model

## Purpose

A `Task` represents an individual task in Qure. It is responsible for holding, exposing, and updating its own attributes.

It supports both the creation of new tasks and the reconstruction of existing tasks from persistent data.

It does not manage other tasks or perform operations involving organization, scheduling, persistence, or relationships.

## Internal Structure

- `_version`: Stores the task's data structure version.
- `_id`: Unique, immutable identifier generated using UUID v4, prefixed with `t`.
- `_created`: Immutable UTC timestamp recording when the task was created.
- `_modified`: UTC timestamp recording the last update.
- `_name`: Task name.
- `_description`: Task description, defaults to an empty string.
- `_status`: Current task status.
- `_priority`: Task priority, restricted to the range 0–15.

All attributes are exposed through public getters.

## Task Versioning

Each task maintains its own version independently of the current application version.

- Newly created tasks receive `modelVersion`.
- Reconstructed tasks retain their stored version.
- Future migration logic will handle transformations between different data structure versions.

## Task Status

`TaskStatus` defines the task's completion state:

- `incomplete`: Task has not been completed.
- `complete`: Task has been completed.

## Priority

Task priority is represented by an integer between `0` and `15`, inclusive.

Invalid priority values are handled differently depending on when they are provided:

- During construction: Defaults to `0`.
- During updates: Preserves the previous priority.

## Timestamps

- `created`: Records the task's creation time and never changes.
- `modified`: Records the last update time.

Both timestamps use UTC.

When reconstructing a task:
- If `created` is provided but `modified` is omitted, `modified` defaults to `created`.
- If neither is provided, both timestamps are generated independently.

Updating a task refreshes `modified`, even when its attributes remain unchanged. This behavior also allows collections to refresh task ordering without implementing separate sorting mechanisms.

## Available Operations

- `Task({...})`: Creates a new task or reconstructs an existing task using the provided attributes and optional metadata.
- `update({...})`: Updates all editable attributes and refreshes the modification timestamp.
- `id`: Returns the unique task identifier.
- `version`: Returns the task's data structure version.
- `created`: Returns the creation timestamp.
- `modified`: Returns the last modification timestamp.
- `name`: Returns the task name.
- `description`: Returns the task description.
- `status`: Returns the current status.
- `priority`: Returns the current priority.

## Important Rules

1. Task IDs are generated automatically for new tasks and remain immutable.
2. Creation timestamps cannot be modified.
3. All attribute modifications must go through `update()`.
4. `update()` requires all editable attributes because the editing interface provides values for every attribute.
5. The modification timestamp refreshes on every update, regardless of whether attribute values have changed.
6. Task attributes must respect their defined constraints.
7. Reconstructed tasks must retain their original version rather than automatically adopting the current application version.
8. All timestamps must consistently use UTC.

## Design Principle

**A Task maintains its own state; the containing objects handle everything else.**