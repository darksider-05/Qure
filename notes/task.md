# Task Model

## Purpose
A `Task` represents an individual task in Qure. It is responsible for holding, exposing, and updating its own attributes.

It does not manage other tasks or perform operations involving organization, scheduling, persistence, or relationships.

## Internal Structure

- `_id`: Unique, immutable identifier generated using UUID v4.
- `version`: Stores the current data structure version.
- `_created`: Immutable timestamp recording when the task was created.
- `_modified`: Timestamp recording the last modification.
- `_name`: Task name.
- `_description`: Task description, defaults to an empty string.
- `_status`: Current task status.
- `_priority`: Task priority, restricted to the range 0–15.

All attributes are exposed through public getters.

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
- `modified`: Records the time of the last actual content modification.

Both timestamps use UTC.

## Available Operations

- `Task({...})`: Creates a task with the provided attributes.
- `update({...})`: Updates all editable attributes and maintains the modification timestamp.
- `id`: Returns the task's unique identifier.
- `created`: Returns the creation timestamp.
- `modified`: Returns the last modification timestamp.
- `name`: Returns the task name.
- `description`: Returns the task description.
- `status`: Returns the current status.
- `priority`: Returns the current priority.

## Important Rules

1. Task IDs are generated automatically and remain immutable.
2. Creation timestamps cannot be modified.
3. All attribute modifications go through `update()`.
4. `update()` requires all editable attributes because the editing interface provides values for every attribute.
5. The modification timestamp changes only when an actual content modification occurs.
6. Task attributes respect their defined constraints.
7. A task does not manage its own ownership, containment, or relationships with other objects.

## Design Principle

**A Task represents and maintains its own state; the containing objects handle everything else.**