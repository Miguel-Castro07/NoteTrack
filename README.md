# NoteTrack

## What is it?
NoteTrack is a web application to track and manage your activities, as notes. 

## Stack
| Layer    | Technologies        |
| -------- | ------------------- |
| Language | TypeScript          |
| Backend  | Node.js, Express    |
| Frontend | React, Tailwind CSS |
| Database | PostgreSQL          |
| Testing  | Jest                |
| DevOps   | Docker, AWS         |

## Requirements
- Git 2.45+ (this repository uses the SHA-256 object format) 
- Node.js
- npm
- Docker

## How to run
TODO

## Project Structure
```
NoteTrack/
├── backend/
├── frontend/
├── docs/
└── README.md

backend/src/
├── modules/
│   ├── users/
│   │   ├── users.controller.ts
│   │   ├── users.service.ts
│   │   ├── users.repository.ts
│   │   ├── users.routes.ts
│   │   └── users.types.ts
│   ├── tasks/
│   └── categories/
├── shared/        (middlewares, errors, utils)
├── config/        (env, PostgreSQL connection)
├── app.ts         (Express)
└── server.ts      (server)
```

## Documentation

- [Requirements](docs/requirements.md)
- [Data Dictionary](docs/datadictionary.md)

## Project Management
Tasks are planned and tracked in Jira. Branches, commits and pull requests reference the Jira issue key.