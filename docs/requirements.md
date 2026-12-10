# Requirements – NoteTrack

This document defines the requirements of the NoteTrack project and serves as a reference for developing and tracking the application. Requirements are organized by section and identified by the patterns **FRAABBB** (functional) and **NFRAABBB** (non-functional), where **AA** is the section number and **BBB** is the requirement number within that section.

## Functional Requirements

### 01 – User Account

- **FR01001:** The system must allow the user to create an account by providing a name, e-mail and password.
- **FR01002:** The system must allow the user to edit their own name.
- **FR01003:** The system must allow the authenticated user to change their own password.
- **FR01004:** The system must allow the user to delete their own account.

### 02 – Authentication and Session

- **FR02001:** The system must allow the user to sign in by providing their e-mail and password.
- **FR02002:** The system must allow the user to end their session (logout).

### 03 – Categories

- **FR03001:** The system must allow the user to create categories for tasks.
- **FR03002:** The system must allow the user to delete a category.

### 04 – Tasks

- **FR04001:** The system must allow the user to create tasks by providing a title, description (optional), category, priority, status and completion date.
- **FR04002:** The system must allow editing a task's title, description, date, priority, category and status. Possible statuses: `DONE`, `TODO`, `POSTPONED` and `CANCELLED`.
- **FR04003:** The system must allow marking and unmarking a task as completed.
- **FR04004:** The system must allow deleting a task.

### 05 – Viewing and Navigation

- **FR05001:** When opening the system, the user must see the tasks for the current day.
- **FR05002:** The system must allow viewing tasks grouped by category.
- **FR05003:** The system must allow navigating between the days of the week and between previous and following weeks.
- **FR05004:** The system must allow filtering tasks by category, priority and status.

### 06 – Overdue Tasks and Rescheduling

- **FR06001:** The system must automatically mark tasks from previous days that were not completed as overdue and list them as overdue tasks.
- **FR06002:** The system must allow postponing a task by moving it to another date.
- **FR06003:** The system must allow moving an overdue task to the current day or to a chosen date.
- **FR06004:** The system must allow dismissing an overdue task while keeping it in the history.
- **FR06005:** The system must record the task's original date and how many times it was postponed.

### 07 – Metrics

- **FR07001:** The system must display the percentage of tasks completed in the day.
- **FR07002:** The system must display the week's completion percentage, overall and by category.
- **FR07003:** The system must display the weekly completion history over time.
- **FR07004:** The system must display the number of open overdue tasks.

## Non-Functional Requirements

### 01 – Technologies

- **NFR01001:** Stack — the system must be developed in TypeScript, with Node.js and Express on the backend, PostgreSQL as the database and React on the frontend.

### 02 – Security

- **NFR02001:** Passwords — passwords must be stored as hashes, never in plain text.
- **NFR02002:** Authentication — private routes must require a JWT with an expiration time.
- **NFR02003:** Data isolation — each user must access only their own tasks, categories and metrics.
- **NFR02004:** Validation — all API input must be validated, returning a 400 error with a clear message when invalid.
- **NFR02005:** Secrets — credentials and keys must be kept in environment variables, never in the repository.

### 03 – Performance

- **NFR03001:** Response time — task listings must respond in under 500 ms for users with up to 1,000 tasks.
- **NFR03002:** Pagination — long listings must be paginated.
- **NFR03003:** Indexes — queries by user and date must use database indexes.

### 04 – Usability

- **NFR04001:** Responsiveness — the interface must work on screens 360 px wide or larger.
- **NFR04002:** Localization — the interface must be in English, with dates in the mm/dd/yyyy format.
- **NFR04003:** Feedback — every user action must display a confirmation or an understandable error message.

### 05 – Maintainability and Quality

- **NFR05001:** Architecture — the backend must be organized in layers (routes, controllers, services and repositories).
- **NFR05002:** Tests — services must have unit tests (Jest).
- **NFR05003:** Versioned database — every database change must be made through migrations.
- **NFR05004:** Code standards — the project must use TypeScript in strict mode and ESLint.

### 06 – Deployment and Documentation

- **NFR06001:** Containers — the full environment (API, database and frontend) must start with a single command via docker-compose.
- **NFR06002:** Hosting — the application must be deployed on AWS.
- **NFR06003:** README — the repository must explain the project's goal, architecture, stack and how to run it.