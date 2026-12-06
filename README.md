[README.md](https://github.com/user-attachments/files/35931694/README.md)
# Containerized Platform Administration Environment (Alpine OS)

A lightweight, containerized admin toolkit built on **Alpine Linux**. It packages a Bash menu script (`sys_admin.sh`) into a Docker image so the same diagnostic tools run the same way on any machine with Docker.

The menu lets you:

- check network connectivity,
- view running processes inside the container, and
- generate a diagnostic log file.

---

## Table of Contents

1. [Features](#features)
2. [Project Structure](#project-structure)
3. [Requirements](#requirements)
4. [How to Build and Run](#how-to-build-and-run)
5. [Dockerfile Explained](#dockerfile-explained)
6. [Script Walkthrough](#script-walkthrough)
7. [Sample Output](#sample-output)
8. [Proof of Execution (Docker Run)](#proof-of-execution-docker-run)
9. [Viewing the Generated Log File](#viewing-the-generated-log-file)
10. [Troubleshooting](#troubleshooting)
11. [Contributors](#contributors)

---

## Features

| Option | Name | What it does | Tool used |
|:---:|---|---|---|
| 1 | Network Interface Monitor | Sends 4 ping packets to the loopback address `127.0.0.1` | `ping` (iputils) |
| 2 | Container Process Manager | Lists every running process in the container with full details | `ps -ef` (procps) |
| 3 | Run Batch Diagnostic Log | Saves the date, ping results and process list into a timestamped `.log` file | `ping`, `ps`, `date` |
| 4 | Exit | Ends the script cleanly (`exit 0`) | built-in |

Any other input shows an **invalid option** message and returns to the menu.

---

## Project Structure

```
.
├── Dockerfile
├── README.md
├── .gitattributes
├── scripts/
│   └── sys_admin.sh
└── screenshots/
    ├── 01-docker-build.png
    ├── 02-main-menu.png
    ├── 03-network-monitor.png
    ├── 04-process-manager.png
    └── 05-diagnostic-log.png
```

---

## Requirements

- [Docker](https://docs.docker.com/get-docker/) installed and running
- Git (to clone the repository)

No other tools are needed on your machine. Everything else is installed inside the image.

---

## How to Build and Run

**1. Clone the repository**

```bash
git clone <your-repo-url>
cd <your-repo-folder>
```

**2. Build the Docker image**

```bash
docker build -t platform-admin-env:v1.0 .
```

| Part | Meaning |
|---|---|
| `docker build` | Builds an image from the Dockerfile |
| `-t platform-admin-env:v1.0` | Names the image and tags it with a version |
| `.` | Uses the current folder as the build context |

**3. Run the container**

```bash
docker run -it --name platform_container platform-admin-env:v1.0
```

| Part | Meaning |
|---|---|
| `docker run` | Creates and starts a container |
| `-it` | Interactive terminal mode (needed for the menu) |
| `--name platform_container` | Names the container |
| `platform-admin-env:v1.0` | The image to start from |

**4. Re-running later**

Container names must be unique. If you get a name-conflict error, remove the old container first:

```bash
docker rm platform_container
```

---

## Dockerfile Explained

```dockerfile
# Base OS Environment (Lightweight Linux)
FROM alpine:latest

# Set Working Directory
WORKDIR /app/sys_monitor

# Copy Midterm Diagnostic Scripts and Execution Suite
COPY ./scripts /app/sys_monitor/scripts

# Install Essential Diagnostics Utilities
RUN apk add --no-cache bash iputils procps

# Ensure all scripts have permission to execute
RUN chmod +x /app/sys_monitor/scripts/*.sh

# Launch Tool Suite Interface on Startup
CMD ["/bin/bash", "/app/sys_monitor/scripts/sys_admin.sh"]
```

| Instruction | Purpose |
|---|---|
| `FROM alpine:latest` | Starts from Alpine Linux, a very small base image |
| `WORKDIR /app/sys_monitor` | Sets the folder where the project lives inside the container |
| `COPY ./scripts ...` | Copies the local `scripts/` folder into the image |
| `RUN apk add --no-cache bash iputils procps` | Installs **bash** (to run the script), **iputils** (provides `ping`) and **procps** (provides `ps`). `--no-cache` keeps the image small |
| `RUN chmod +x ...` | Makes sure the script is executable |
| `CMD [...]` | Starts the menu automatically when the container launches |

---

## Script Walkthrough

`scripts/sys_admin.sh` is a Bash script built around a `while true` loop and a `case` statement.

- `clear` clears the screen before the menu is drawn.
- `while true; do ... done` keeps the menu running until the user chooses **Exit**.
- `read -p "Select Option: " option` shows a prompt and stores the user's choice.
- `case $option in ... esac` runs the block that matches the choice.
- `ping -c 4 127.0.0.1` sends exactly 4 packets to the loopback address.
- `ps -ef` shows all running processes with full details.
- Option 3 builds a log file name with `date +%Y%m%d%H%M%S`, so every log is unique, then appends the date, ping output and process list to it with `>>`.
- `exit 0` ends the script successfully.

---

## Sample Output

> **Note:** The text below was captured by running `sys_admin.sh` directly with Bash (Ubuntu 24.04), to show what each menu option prints. It is **not** the Docker/Alpine run. The Docker run is shown in the next section with screenshots.

**Main menu and invalid input**

```
======================================================================
     CONTAINERIZED PLATFORM ADMINISTRATION ENVIRONMENT (ALPINE OS)
======================================================================
Status: Active | Thread Services: Healthy | DMA Routing: Enabled
----------------------------------------------------------------------

1) Network Interface Monitor
2) Container Process Manager
3) Run Batch Diagnostic Log
4) Exit

----------------------------------------------------------------------
Select Option: abc

[!] Invalid option. Please select 1 to 4.

Press Enter to try again...
```

**Option 1: Network Interface Monitor**

```
------------------------------------------------------------
  Network Interface Monitor
------------------------------------------------------------

PING 127.0.0.1 (127.0.0.1) 56(84) bytes of data.
64 bytes from 127.0.0.1: icmp_seq=1 ttl=64 time=0.033 ms
64 bytes from 127.0.0.1: icmp_seq=2 ttl=64 time=0.036 ms
64 bytes from 127.0.0.1: icmp_seq=3 ttl=64 time=0.034 ms
64 bytes from 127.0.0.1: icmp_seq=4 ttl=64 time=0.037 ms

--- 127.0.0.1 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3049ms
rtt min/avg/max/mdev = 0.033/0.035/0.037/0.001 ms
```

**Option 3: Run Batch Diagnostic Log**

```
------------------------------------------------------------
  Run Batch Diagnostic Log
------------------------------------------------------------

[+] Running Diagnostic Sequence...
[+] Saving report to /app/sys_monitor/scripts/sys_diag_20261206070602.log
[+] Network Configuration Captured...
[+] Process List Captured...
[+] System Diagnostic Log Successfully Created!
```

**Option 4: Exit**

```
Exiting... Goodbye!
```

---

## Proof of Execution (Docker Run)

Screenshots of the container running on our own machine.

### 1. Building the image

```bash
docker build -t platform-admin-env:v1.0 .
```

![Docker build](screenshots/01-docker-build.png)

### 2. Main menu inside the container

```bash
docker run -it --name platform_container platform-admin-env:v1.0
```

![Main menu](screenshots/02-main-menu.png)

### 3. Option 1: Network Interface Monitor

![Network monitor](screenshots/03-network-monitor.png)

### 4. Option 2: Container Process Manager

![Process manager](screenshots/04-process-manager.png)

### 5. Option 3: Batch Diagnostic Log

![Diagnostic log](screenshots/05-diagnostic-log.png)

---

## Viewing the Generated Log File

The log is saved **inside the container**, so it is removed together with the container. To copy it to your own machine after exiting the menu:

```bash
mkdir logs
docker cp platform_container:/app/sys_monitor/scripts/. ./logs/
```

Then open the `sys_diag_<timestamp>.log` file in the `logs/` folder.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `bad interpreter` or `/bin/bash^M` error | The script has Windows (CRLF) line endings. Convert `sys_admin.sh` to **LF** (in VS Code, click `CRLF` in the bottom-right corner and choose `LF`). The included `.gitattributes` also forces LF for `.sh` files |
| `Conflict. The container name "/platform_container" is already in use` | Run `docker rm platform_container`, then run the container again |
| `COPY failed: file not found` | Make sure the `scripts/` folder is next to the Dockerfile and you run `docker build` from that folder |

---

## Contributors

| Name | Contribution |
|---|---|
| Erick | Dockerfile: base image, working directory and script copy |
| Carl | Dockerfile: execute permissions and startup command |
| _Add other members here_ | _Their part_ |

---

*Built as a finals project: containerized deployment of the midterm diagnostic scripts.*
