# Note1 — Qure
### Product concept, principles, architecture & ACT 1 decisions

---

## 1. Core Identity

**Qure — An app, made to cure life!**

Qure is a productivity and task-management application centered around data structures.

Its purpose is to let users:
- Create queues and stacks.
- Organize tasks into meaningful structures.
- Make plans and work through them.
- Organize larger plans using multiple structures.
- Prepare and manage future responsibilities.

Qure is not intended to be another conventional task manager with additional fields and settings. Its fundamental organizational model revolves around data structures.

### Core principles

1. **Structural organization:** Everything is organized into meaningful data structures.
2. **Minimal interaction:** Creating and managing tasks should require as little effort as possible.
3. **Flexible ordering:** Users can determine how their structures organize and display their contents.
4. **Meaningful simplicity:** Keep fillable fields minimal, but make every existing field meaningful.

---

## 2. File Formats

| Extension | Purpose |
|---|---|
| `.q` | Individual queue |
| `.bq` | Bundle containing multiple queues |
| `.rq` | Stack format (planned for later) |

- Files will use a binary representation of JSON or a similar serialization format.
- File formats should be independent of the application's internal database.
- File formats should include a version identifier.
- Serialization, data models, and execution semantics are separate concerns.

---

## 3. Fundamental Structures

For ACT 1, all tasks belong to queues or stacks.

### Queue

An ordered collection of tasks.

Possible uses:
- Personal responsibilities.
- University assignments.
- Shopping lists.
- Projects.
- General plans.

A queue can have its own sorting configuration.

### Stack

A collection following stack-oriented ordering and retrieval semantics.

Planned for a later development stage.

### Bundle (`.bq`)

A collection of multiple queues.

Example:

```text
University
├── Mathematics.q
├── Physics.q
└── Programming.q
```

A bundle groups independent queues.

**Important distinction:**
- A bundle groups multiple independent queues.
- A nested queue represents a hierarchy within a larger plan.

These are different concepts and may require different semantics.

---

## 4. Sorting System

Sorting is a property of a structure.

Initially planned sorting modes:

| Mode | Behavior |
|---|---|
| Manual | User-defined ordering |
| Priority | Higher-priority tasks first |
| Alphabetical | Sort by task name |
| Creation date | Oldest or newest first |
| Completion | Completed or incomplete first |

Sorting configurations should be changeable at runtime.

### Important rules

- Manual ordering and automatic sorting are separate modes.
- Automatic sorting determines displayed order.
- Changing sorting configuration should not modify the underlying task data.
- Manually moving tasks should not silently override automatic sorting.
- Ascending and descending directions may be supported where applicable.

### Priority

Initially, three priority levels are sufficient:

- Low
- Normal
- High

Priority should be optional.

A priority-based queue automatically organizes tasks according to their priority.

---

## 5. Task Properties

ACT 1 focuses exclusively on untimed tasks.

An untimed task is something that needs to be done but has no inherent relationship with time.

Initially, a task needs only:

- Name
- Completion status

Optional properties:

- Priority

Future properties (outside ACT 1):

- Estimated duration
- Time limit
- Deadline
- Scheduled time
- Time window

These properties have different meanings and should not be interchangeable.

---

## 6. UX Requirements

UX is one of Qure's central priorities.

The time between opening the application and successfully creating a queue or task should be minimal.

### Time to Capture (TTC)

A design metric measuring the time and interactions required to capture a new task or create a queue.

Initial interaction targets:

| Action | Target |
|---|---|
| Open application | Immediate |
| Create task in existing queue | 1–2 interactions |
| Create new queue | 2–3 interactions |
| Complete task | 1 interaction |
| Manually reorder task | 1 gesture |

### Task creation

- A task should initially require only its name.
- Additional properties should be optional.
- Creating a task should not require navigating through multiple screens.

### Queue creation

- Initially requires only a queue name.
- Sorting configuration can default to Manual.
- Additional configuration should not be mandatory.

**UX principle:** Users should be able to capture an intention without having to configure it first.

---

## 7. Sorting vs. Execution

These are two independent concepts.

**Sorting:** Determines how tasks are displayed.

**Execution:** Determines which task the user chooses to work on.

Examples:

- A manually sorted queue can have its third task completed before its first.
- A priority-sorted queue can display high-priority tasks first without forcing users to complete them in that order.

The displayed ordering must not necessarily dictate the execution order.

---

## 8. ACT 1 — Development Scope

ACT 1 focuses on untimed tasks.

| Feature | Status |
|---|---|
| Create queues | Planned |
| Delete queues | Planned |
| Rename queues | Planned |
| Create tasks | Planned |
| Complete tasks | Planned |
| Delete tasks | Planned |
| Manually reorder tasks | Planned |
| Priority attribute | Planned |
| Automatic sorting | Planned |
| Multiple sorting factors | Later |
| Time limits | Later |
| Deadlines | Later |
| Scheduling | Later |
| Stacks (`.rq`) | Later |
| Queue bundles (`.bq`) | Possibly ACT 1 |

### ACT 1 exclusions

No time-dependent task management.

No deadlines, scheduling, or time limits.

---

## 9. Initial Data Model Rules

These are the proposed initial rules:

| Question | Rule |
|---|---|
| Can a task exist outside a queue? | No |
| Can a queue be empty? | Yes |
| Can a task belong to multiple queues? | No, initially |
| Can completed tasks be reordered? | Yes |
| Does deleting a queue delete its tasks? | Yes |
| Can sorting configuration change at runtime? | Yes |
| Does changing sorting modify underlying task data? | No |
| Can a task have no priority? | Yes |
| Is manual ordering the default? | Yes |

These rules define the initial behavior of Qure's data model.

---

## 10. Architectural Separation

Qure's underlying data model should be independent of Flutter.

Proposed package organization:

```text
qure/
├── packages/
│   ├── qure_core/
│   │   ├── models/
│   │   ├── structures/
│   │   ├── operations/
│   │   └── constraints/
│   │
│   ├── qure_serialization/
│   │   ├── encoders/
│   │   ├── decoders/
│   │   └── formats/
│   │
│   └── qure_flutter/
│       ├── screens/
│       ├── widgets/
│       └── state/
```

### Responsibilities

- `qure_core`: Data structures, models, operations, and business logic.
- `qure_serialization`: Encoding, decoding, importing, and exporting Qure files.
- `qure_flutter`: User interface and Flutter-specific functionality.

The core should be usable independently of Flutter.

---

## 11. Important Conceptual Distinctions

| Concepts | Difference |
|---|---|
| Sorting vs. execution | Display order vs. actual working order |
| Bundle vs. nested queue | Independent collections vs. hierarchy |
| Queue vs. category | An actionable ordered structure vs. a classification |
| Estimated duration vs. time limit | Expected time vs. maximum allowed time |
| Deadline vs. scheduled time | Latest completion time vs. intended execution time |
| Data order vs. displayed order | Stored arrangement vs. sorting result |

---

## 12. Product Identity

Qure's defining characteristic should remain its data structures.

A queue should not simply be a folder containing tasks. It should have meaningful ordering, operations, properties, and potentially constraints.

The `.q`, `.bq`, and `.rq` formats should represent meaningful structural concepts rather than merely alternative file extensions.

### Guiding statement

**Qure shouldn't make organizing your life another task you need to manage.**

The fundamental experience should remain:

1. Open Qure.
2. Create or select a structure.
3. Put something inside it.
4. Continue with life.

