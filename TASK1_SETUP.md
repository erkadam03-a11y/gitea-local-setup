# Gitea Task 1 - Local Setup

## Objective
Set up and run the Gitea project locally without Docker.

## Environment
- Windows
- Git
- Go
- Node.js
- npm
- pnpm
- GNU Make

## Steps Completed
1. Cloned the official Gitea repository.
2. Reviewed the repository structure and documentation.
3. Installed the required development tools.
4. Built Gitea from source using `make build`.
5. Ran Gitea locally using `./gitea.exe web`.
6. Verified Gitea at `http://localhost:3000`.
7. Pushed the project to my GitHub repository.

## Issues Faced
- Make was initially unavailable.
- pnpm was required for the frontend build.
- The C: drive ran out of disk space during the Go dependency download.
- A Gitea queue file was temporarily locked by another process.

## Learning
I learned how to set up Gitea from source, understand its project structure, build the application without Docker, troubleshoot dependency and disk-space issues, and run the application locally.
