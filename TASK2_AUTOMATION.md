# Task 2: Automate Local Project Setup

## Objective

The objective of this task was to create a shell script to automatically build and run Gitea locally without manually running each command.

## Steps Completed

### 1. Checked Required Tools

The script checks whether Git and Go are installed.

It also displays their versions.

Example:

- Git version
- Go version

### 2. Checked the Gitea Project Directory

The script checks for `go.mod` and `Makefile` to make sure it is running inside the Gitea project directory.

### 3. Built Gitea

The script builds Gitea from source using Go.

### 4. Verified the Gitea Binary

The script checks whether `gitea.exe` was created successfully.

### 5. Checked Port 3000

The script checks whether port 3000 is already being used.

If the port is already in use, the script displays an error and stops.

### 6. Started Gitea

The script starts the Gitea web server and checks whether it started successfully.

### 7. Displayed the Local URL

After successful startup, the script displays:

http://localhost:3000

## Testing

I ran the script using:

./setup-gitea.sh

All seven steps completed successfully.

Gitea opened successfully in the browser at:

http://localhost:3000

## Error Handling

The script stops and displays an error message if:

- Git is not installed
- Go is not installed
- The script is run outside the Gitea project directory
- Gitea build fails
- `gitea.exe` is not created
- Port 3000 is already in use
- Gitea fails to start

## GitHub Work

The script was committed and pushed to my own GitHub repository.

Branch:

task-2-automate-setup

Pull Request:

Task 2: Automate Local Gitea Project Setup

## What I Learned

I learned how to create a shell script to automate a local project setup.

I also learned how to check dependencies, handle errors, check port availability, build a project from source, and start a web application automatically.

## Conclusion

Task 2 was completed successfully. The Gitea setup process is now automated using `setup-gitea.sh`.