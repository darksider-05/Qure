# Collection Model

## Purpose
A `Collection` manages a group of `Task` objects and determines how they are presented to the user.

## Internal Structure
- `_tasks`: Private list containing the collection's tasks.
- `_reverse`: Controls the global ordering direction.
- `version`: Stores the current application version.

## Collection Type
The collection type is derived from `_reverse`:

- `queue` (`false`): Forward ordering.
- `stack` (`true`): Reverse ordering.

The user can switch between these behaviors at any time using `toggleType()`.

## Sorting

`orderedTasks({SortOrder? order})` returns a sorted copy of the internal task list.

Supported sorting criteria:

| SortOrder | Forward | Reverse |
|---|---|---|
| `nameAlpha` | A → Z | Z → A |
| `modified` | Oldest → Newest | Newest → Oldest |
| `priority` | Lowest → Highest | Highest → Lowest |
| Default (`created`) | Oldest → Newest | Newest → Oldest |

### Important Rules
1. Sorting does never modify the original `_tasks` list.
2. The user is able to reverse any sorting criterion.
3. Changing the collection type does not physically rearrange stored tasks.
4. Queue and stack represent presentation order, not different storage mechanisms.
5. The sorting direction must remain consistent across all sorting criteria.

## Available Operations

- `addTask(Task task)`: Adds a task.
- `removeTask(String id)`: Removes a task by ID.
- `orderedTasks({SortOrder? order})`: Returns tasks in the requested order.
- `toggleType()`: Switches between queue and stack.
- `length`: Returns the number of tasks.
- `isEmpty`: Checks whether the collection is empty.
- `isNotEmpty`: Checks whether the collection contains tasks.

## Design Principle

**A Collection controls how its tasks are presented, not how they are physically stored.**