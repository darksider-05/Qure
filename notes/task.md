# Task Model

## Purpose

A `Task` represents an individual task in Qure. It is responsible for holding, exposing, updating, and serializing its own attributes.

It supports both the creation of new tasks and the reconstruction of existing tasks from persistent data.

It does not manage other tasks or perform operations involving organization, scheduling, or relationships.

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

## Construction

The model uses two constructors:

- `Task._({...})`: Private constructor responsible for initializing the object using fully resolved values.
- `Task({...})`: Public factory constructor responsible for resolving defaults, generating identifiers, parsing timestamps, and initializing the object.

New tasks receive:
- A generated UUID-based identifier.
- The current `modelVersion`.
- Current UTC creation and modification timestamps.

Reconstructed tasks retain their provided metadata.

If `modified` is omitted but `created` is provided, the modification timestamp defaults to the creation timestamp.

## Task Versioning

Each task maintains its own version independently of the current application version.

- Newly created tasks receive `modelVersion`.
- Reconstructed tasks retain their stored version.
- The version is included in serialized data.
- Future migration logic will handle transformations between different data structure versions.

## Task Status

`TaskStatus` defines the task's completion state:

- `incomplete`: Task has not been completed.
- `complete`: Task has been completed.

Status is serialized using its enum name rather than its numerical index.

## Priority

Task priority is represented by an integer between `0` and `15`, inclusive.

Invalid priority values are handled differently depending on when they are provided:

- During construction: Defaults to `0`.
- During updates: Preserves the previous priority.

## Timestamps

- `created`: Records the task's creation time and never changes.
- `modified`: Records the last update time.

Both timestamps use UTC.

Timestamps are serialized using ISO 8601 format and parsed during reconstruction.

Updating a task refreshes `modified`, even when its attributes remain unchanged. This behavior also allows collections to refresh task ordering without implementing separate sorting mechanisms.

## Serialization

The model provides two operations for persistence:

- `toMap()`: Converts the task into a `Map<String, dynamic>` containing all attributes and metadata.
- `Task.fromMap()`: Reconstructs a task from a previously serialized map.

Serialized data includes:

- ID
- Version
- Name
- Description
- Status
- Priority
- Creation timestamp
- Modification timestamp

The serialization format uses enum names and ISO 8601 timestamps.

## Available Operations

- `Task({...})`: Creates a new task or reconstructs an existing task using optional metadata.
- `Task.fromMap(Map<String, dynamic> map)`: Reconstructs a task from persistent data.
- `toMap()`: Serializes the task into a map.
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
9. Serialization and deserialization must preserve the task's identity and metadata.

## Design Principle

**A Task maintains its own state and handles its own serialization; the containing objects handle everything else.**