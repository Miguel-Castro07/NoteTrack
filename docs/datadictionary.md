# Data Dictionary: NoteTrack Project

This data dictionary describes the data of the NoteTrack project, a system that allows users to register and track their activities.

## 1. Version History

| Date | Author | Version | Comments |
|------|--------|---------|----------|
| 2026-12-08 | Miguel Castro | 1.0.0 | Model review: single CATEGORIES table, `priority` and `description` fields, definition of overdue tasks, relationships in the conceptual model, indexes, new metrics queries and deletion rules. |
| 2026-12-08 | Miguel Castro | 1.0.0-alpha2 | Sections 4 and 5 (physical implementation and notes, respectively) developed. |
| 2026-12-07 | Miguel Castro | 1.0.0-alpha1 | Initial version. Document title and structure, listing of entities and their descriptions. |

## 2. Conceptual Entities and Attributes

The entities NoteTrack must cover, their attributes, conceptual types, characteristics and comments on each attribute, with accepted and rejected examples.

### 2.1. Account

Account holds all the credential data used by the user. It allows a user to sign up and authenticate.

| Attribute | Conceptual Type | Required | Characteristic | Accepted Examples | Rejected Examples | Comments |
|-----------|-----------------|----------|----------------|-------------------|-------------------|----------|
| code | Code | Yes | Simple | 1, 2, 3, 99, 5000 | -1, abc, "" | User identification code |
| name | Alphanumeric text | Yes | Simple | Ana, Bruno, Carlos Eduardo | "", "A" | User's name |
| email | Text | Yes | Simple | ana@gmail.com | Null, invalid formats | User's e-mail |
| password | Text | Yes | Simple | abc#1234 | Null, fewer than 8 characters, disallowed characters (other than `@#$_-.&`) | User's password. Stored only as a hash (`password_hash`, section 4). |

### 2.2. Task

A task is something the user has to accomplish. Tasks can be created, modified or deleted by users, and they are the component required to calculate metrics.

| Attribute | Conceptual Type | Required | Characteristic | Accepted Examples | Rejected Examples | Comments |
|-----------|-----------------|----------|----------------|-------------------|-------------------|----------|
| code | Code | Yes | Simple | 1, 2, 3, 99, 5000 | -1, abc, "" | Task identification code |
| title | Alphanumeric text | Yes | Simple | Study databases, do the grocery shopping, go to the gym | "", "A" | Task title |
| description | Text | No | Simple | Use the slide material, follow the list kept in the wallet, start the instructor's new workout | "", "A" | Optional task description |
| category | Category | No | Relationship | Study, Daily Life, Exercise, Personal | Nonexistent category or one from another account | Task category (N:1 with Category), created by default or by the user. Optional: left empty if the category is deleted. |
| status | Enumerated text | Yes | Simple | DONE, TODO, POSTPONED, CANCELLED | Value outside the list | States a task can be in |
| priority | Number | No | Simple | 0, 1, 5 | Negative values, values above 5 | Priority level: the lower the number, the higher the priority. |
| original_date | Date | Yes | Simple | 2026-12-10 | Impossible date | Original date planned for the task |
| due_date | Date | Yes | Simple | 2026-12-10 | Impossible date | Current date planned for the task. Cannot be earlier than `original_date`. |
| postponements | Number | Yes | Simple | 0, 1, 99 | -1, non-numeric values | Number of times the task was postponed |
| account | Account | Yes | Relationship | 1, 2, 3 | Nonexistent account, null | Account that owns the task (N:1 with Account) |

### 2.3. Category

Besides the default categories, users can create new categories for their tasks.

| Attribute | Conceptual Type | Required | Characteristic | Accepted Examples | Rejected Examples | Comments |
|-----------|-----------------|----------|----------------|-------------------|-------------------|----------|
| code | Code | Yes | Simple | 1, 2, 3, 99, 5000 | -1, abc, "" | Category identification code |
| description | Alphanumeric text | Yes | Simple | Appointment, Meeting, Exam, Work | "", "A" | Category description. Must be unique within the same account. |
| account | Account | Yes | Relationship | 1, 2, 3 | Nonexistent account, null | Account that owns the category (N:1 with Account) |

## 3. Special, Composite or Specific Types

### 3.1. Task Status

Defines the current state of a task.

| Status | Comments |
|--------|----------|
| DONE | Task completed |
| TODO | Task to be done |
| CANCELLED | Task cancelled |
| POSTPONED | Task postponed |

## 4. Physical / Technological Implementation

This section shows how the entities will be implemented in a relational database. There is no non-relational implementation in this dictionary. Every primary key is generated with `GENERATED ALWAYS AS IDENTITY`.

### 4.1. Relational Database Implementation

#### Table ACCOUNTS

| Field | Physical Type | Required | Key | Comments |
|-------|---------------|----------|-----|----------|
| id_account | integer | Yes | PK | Account identifier |
| name | varchar(150) | Yes | | Name chosen by the user |
| email | varchar(254) | Yes | UK | User's e-mail; must be unique |
| password_hash | varchar(200) | Yes | | Hash of the user's password |

#### Table TASKS

| Field | Physical Type | Required | Key | Comments |
|-------|---------------|----------|-----|----------|
| id_task | integer | Yes | PK | Task identifier |
| id_account | integer | Yes | FK | Account identifier |
| title | varchar(150) | Yes | | Title chosen by the user |
| description | varchar(200) | No | | Task description |
| id_category | integer | No | FK | Task category |
| status | enum | Yes | | PostgreSQL enum type `task_status` (values in section 3.1) |
| priority | integer | No | | Priority level, from 0 to 5. `CHECK (priority BETWEEN 0 AND 5)`. Tasks without priority (NULL) are sorted last. |
| original_date | date | Yes | | Original date for the task |
| due_date | date | Yes | | Current date for the task |
| num_postponements | integer | Yes | | Number of times the task was postponed |

#### Table CATEGORIES

Default categories created by the application and categories added by the user.

| Field | Physical Type | Required | Key | Comments |
|-------|---------------|----------|-----|----------|
| id_category | integer | Yes | PK | Category identifier |
| id_account | integer | Yes | FK, composite UK | Account identifier. An account cannot have two categories with the same description. |
| description | varchar(55) | Yes | Composite UK | Category description. An account cannot have two categories with the same description. |

## 5. Queries, Indexes and Architecture Notes

### 5.1. Expected Queries

| Expected Query | Fields Involved | Suggested Indexes | Notes |
|----------------|-----------------|-------------------|-------|
| Find registered accounts | ACCOUNTS.email | UK | Already covered by the email UK (login) |
| Find tasks for the month | TASKS.id_account, TASKS.due_date | TASKS(id_account, due_date) | |
| Find tasks for the week | TASKS.id_account, TASKS.due_date | TASKS(id_account, due_date) | |
| Find tasks for the day | TASKS.id_account, TASKS.due_date | TASKS(id_account, due_date) | |
| Find overdue tasks | TASKS.id_account, TASKS.status, TASKS.due_date | TASKS(id_account, status, due_date) | Overdue tasks are always shown in a sidebar column, so they are not limited to a time range |
| Find categories | CATEGORIES.id_account | UK | Already covered by the UK (id_account, description) |
| Get daily task status | TASKS.id_account, TASKS.due_date, TASKS.status | TASKS(id_account, due_date) | |
| Get daily task status by category | TASKS.id_account, TASKS.due_date, TASKS.status, TASKS.id_category | TASKS(id_account, due_date) | |
| Get weekly task status | TASKS.id_account, TASKS.due_date, TASKS.status | TASKS(id_account, due_date) | |
| Get weekly task status by category | TASKS.id_account, TASKS.due_date, TASKS.status, TASKS.id_category | TASKS(id_account, due_date) | |
| Find tasks with filters | TASKS.id_account, TASKS.due_date, TASKS.id_category, TASKS.priority, TASKS.status | TASKS(id_account, due_date) | Filters can be combined by category, priority and status, applied to the displayed period |
| Get weekly history | TASKS.id_account, TASKS.due_date, TASKS.status | TASKS(id_account, due_date) | Aggregated in the backend (`COUNT` with `GROUP BY` week), paginated by week ranges |
| Count overdue tasks | TASKS.id_account, TASKS.status, TASKS.due_date | TASKS(id_account, status, due_date) | `COUNT` in the backend: status `TODO` and `due_date` earlier than the current date |

### 5.2. Rules and Notes

- For now, there is no verification that an e-mail provided by the user actually exists.
- A user can have up to 30 categories linked to their account, including the default ones. Default categories are inserted for the account at sign-up.
- Account deletion cascades (`ON DELETE CASCADE` on `TASKS.id_account` and `CATEGORIES.id_account`).
- Deleting a category removes it from the tasks linked to it (`ON DELETE SET NULL` on `TASKS.id_category`).
- Tasks with status `TODO` and a date earlier than the current date are considered overdue. Overdue is not a stored status: it is calculated in the query.
- Dismissing an overdue task changes its status to `CANCELLED`, keeping it in the history.
- A task's `due_date` can never be earlier than its `original_date`.
- An empty task description (`""`) is stored as `NULL`.