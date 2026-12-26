# docker commands
# @doc [docker ps] List running containers
# @doc [docker ps -a] List all containers (running and stopped)
# @doc [docker run <image>] Create and start a container from an image
# @doc [docker run -d <image>] Run a container in detached (background) mode
# @doc [docker run -it <image>] Run a container with an interactive terminal
# @doc [docker run -p 8080:80 <image>] Run a container with port mapping (host:container)
# @doc [docker run --rm <image>] Run a container and remove it when it exits
# @doc [docker run --name <name> <image>] Run a container with a custom name
# @doc [docker run -v <host>:<container> <image>] Run a container with a volume mount
# @doc [docker run -e VAR=value <image>] Run a container with an environment variable
# @doc [docker start <container>] Start a stopped container
# @doc [docker stop <container>] Gracefully stop a running container
# @doc [docker restart <container>] Restart a container
# @doc [docker kill <container>] Force-stop a running container
# @doc [docker pause <container>] Pause all processes in a container
# @doc [docker unpause <container>] Unpause a paused container
# @doc [docker rm <container>] Remove a stopped container
# @doc [docker rm -f <container>] Force-remove a running container
# @doc [docker rm $(docker ps -aq)] Remove all stopped containers
# @doc [docker exec -it <container> bash] Open an interactive shell inside a running container
# @doc [docker exec <container> <command>] Run a command inside a running container
# @doc [docker attach <container>] Attach local input/output to a running container
# @doc [docker logs <container>] Show a container's logs
# @doc [docker logs -f <container>] Follow a container's logs live
# @doc [docker logs --tail 100 <container>] Show the last 100 lines of a container's logs
# @doc [docker top <container>] Show the running processes inside a container
# @doc [docker stats] Show live resource usage of all containers
# @doc [docker stats <container>] Show live resource usage of a specific container
# @doc [docker inspect <container>] Show detailed JSON info about a container
# @doc [docker port <container>] Show a container's port mappings
# @doc [docker cp <container>:<path> <local>] Copy files from a container to the host
# @doc [docker cp <local> <container>:<path>] Copy files from the host into a container
# @doc [docker rename <old> <new>] Rename a container
# @doc [docker update --restart=always <container>] Set a container's restart policy
# @doc [docker images] List all local images
# @doc [docker image ls -a] List all images including intermediate ones
# @doc [docker pull <image>] Download an image from a registry
# @doc [docker pull <image>:<tag>] Download a specific version (tag) of an image
# @doc [docker push <image>] Upload an image to a registry
# @doc [docker build <path>] Build an image from a Dockerfile in a directory
# @doc [docker build -t <name:tag> <path>] Build an image and tag it
# @doc [docker build --no-cache <path>] Build an image without using the cache
# @doc [docker tag <image> <name:tag>] Create a new tag for an existing image
# @doc [docker rmi <image>] Remove an image
# @doc [docker image prune] Remove dangling (unused) images
# @doc [docker image prune -a] Remove all images not used by containers
# @doc [docker save -o file.tar <image>] Export an image to a tar archive
# @doc [docker load -i file.tar] Import an image from a tar archive
# @doc [docker history <image>] Show the layers (build steps) of an image
# @doc [docker network ls] List all Docker networks
# @doc [docker network create <name>] Create a new network
# @doc [docker network connect <net> <container>] Connect a container to a network
# @doc [docker network disconnect <net> <container>] Disconnect a container from a network
# @doc [docker network inspect <net>] Show detailed info about a network
# @doc [docker network rm <net>] Remove a network
# @doc [docker network prune] Remove all unused networks
# @doc [docker volume ls] List all Docker volumes
# @doc [docker volume create <name>] Create a new volume
# @doc [docker volume inspect <name>] Show detailed info about a volume
# @doc [docker volume rm <name>] Remove a volume
# @doc [docker volume prune] Remove all unused volumes
# @doc [docker compose up] Create and start all services in docker-compose.yml
# @doc [docker compose up -d] Start all services in detached (background) mode
# @doc [docker compose up --build] Rebuild images and start all services
# @doc [docker compose down] Stop and remove all containers, networks of a compose project
# @doc [docker compose down -v] Also remove volumes of a compose project
# @doc [docker compose ps] List containers of the compose project
# @doc [docker compose logs -f] Follow logs of all compose services
# @doc [docker compose exec <service> bash] Open a shell inside a compose service
# @doc [docker compose run <service> <cmd>] Run a one-off command in a service
# @doc [docker compose restart] Restart all services of a compose project
# @doc [docker compose stop] Stop all services without removing containers
# @doc [docker compose pull] Pull the latest images for all services
# @doc [docker compose config] Validate and view the composed configuration
# @doc [docker system df] Show disk usage of images, containers, and volumes
# @doc [docker system prune] Remove all unused data (containers, networks, dangling images)
# @doc [docker system prune -a --volumes] Remove all unused data including images and volumes
# @doc [docker info] Show system-wide Docker information
# @doc [docker version] Show Docker client and server versions
# @doc [docker context ls] List Docker contexts (local, remote endpoints)
# @doc [docker login] Log in to a Docker registry
# @doc [docker logout] Log out from a Docker registry
# @doc [docker search <term>] Search Docker Hub for images

# @doc Show help for a Docker command
alias dhelp='dothelp docker.zsh'