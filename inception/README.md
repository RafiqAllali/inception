*This project has been created as part of the 42 curriculum by [rallali].*

# Inception

## Description
Inception is a System Administration project focusing on Docker. The goal is to set up a small infrastructure composed of different services (NGINX, WordPress, MariaDB) under specific rules, using Docker Compose and a strict directory structure.

## Instructions

### Installation
1. Clone the repository.
2. Create a `.env` file in the `srcs` folder (`DEV_DOC.md`).
3. Ensure your `/etc/hosts` file maps `rallali.42.fr` to `127.0.0.1`.

### Execution
Run the following commands from the project root:

- **Start:** `make`
- **Stop:** `make down`
- **Clean data:** `make fclean` (WARNING: Deletes database and website files).

## Project Overview & Design

### Virtual Machines vs Docker
- **VMs** emulate hardware and require a full Guest OS, making them resource-heavy and slow.
- **Docker** uses the host's kernel and isolates processes in containers. It is lightweight, fast, and portable.

### Secrets vs Environment Variables
- **Environment Variables** are convenient but visible in `docker inspect`.
- **Secrets** are safer for sensitive data (passwords, keys) as they are mounted as files and not exposed in the environment variables list.

### Docker Network vs Host Network
- **Host Network** shares the host's IP/ports, offering no isolation.
- **Docker Network** isolates containers in a private network. They communicate via DNS names (e.g., `ping mariadb`) without exposing ports to the outside world.

### Docker Volumes vs Bind Mounts
- **Docker Volumes** are managed by Docker in a hidden storage area.
- **Bind Mounts** map a specific host directory (e.g., `/home/user/data`) to the container. This project uses Bind Mounts to ensure data persists in a known location on the host.

## Resources & AI Usage
- **Resources:** Docker Documentation, NGINX Documentation, MariaDB Knowledge Base.
- **AI Usage:** AI was used to clarify the sequence of the Docker runtime (`runc`, `shim`) and to recheck and analyze if there is any errors .