# Requirement 7 – Docker Deployment

## 1. Objective

The objective of this requirement is to deploy an Nginx web server using Docker and understand the fundamental concepts of Docker, including images, containers, port mapping, logs, and restart policies.

## 2. Docker Installation and Configuration

Docker was installed on the Ubuntu system using the following commands:

```bash

sudo apt update

sudo apt install docker.io -y

```

Docker service was started and configured to launch automatically during system startup.

```bash

sudo systemctl start docker

sudo systemctl enable docker

```

## 3. Nginx Image Deployment

The official Nginx Docker image was downloaded using:

```bash

sudo docker pull nginx

```

A Docker container was created and started using:

```bash

sudo docker run -d --name nginx -p 8080:80 nginx

```

**Command Explanation:**

- `docker run`: Creates and starts a container.

- `-d`: Runs the container in detached mode.

- `--name nginx`: Assigns the name nginx to the container.

- `-p 8080:80`: Maps host port 8080 to container port 80.

- `nginx`: Specifies the Docker image.

## 4. Docker Images

A Docker image is a read-only template containing the application and its required dependencies. Images are used to create Docker containers.

The downloaded Nginx image was verified using:

```bash

sudo docker images

```

The Nginx image was successfully downloaded and is available locally.

## 5. Docker Containers

A Docker container is an isolated running instance of a Docker image.

The running container was verified using:

```bash

sudo docker ps

```

To view all containers, including stopped containers:

```bash

sudo docker ps -a

```

The Nginx container was successfully created and is running.

## 6. Port Mapping

Port mapping allows external users to access applications running inside Docker containers.

The following configuration was used:

```bash

-p 8080:80

```

- Host Port: 8080

- Container Port: 80

Requests received on host port 8080 are forwarded to port 80 inside the Nginx container.

The deployment was verified by accessing:

`http://localhost:8080`

The default Nginx welcome page was displayed successfully.

## 7. Docker Logs

Docker logs are used to monitor application activity, startup information, and errors inside containers.

The following command was used:

```bash

sudo docker logs nginx

```

The logs confirmed that Nginx started successfully, completed its configuration, and initialized its worker processes.

HTTP requests to the root page returned status code 200, confirming successful access.

## 8. Restart Policies

Docker restart policies determine how containers behave when they stop or when the Docker service restarts.

Common restart policies include:

| Policy | Description |

|---|---|

| no | Does not automatically restart the container |

| always | Always attempts to restart the container |

| unless-stopped | Restarts unless the container was manually stopped |

| on-failure | Restarts when the container exits with an error |

The following command was used to configure the Nginx container:

```bash

sudo docker update --restart unless-stopped nginx

```

The restart policy was verified using:

```bash

sudo docker inspect -f '{{.HostConfig.RestartPolicy.Name}}' nginx

```

Output:

`unless-stopped`

## 9. Verification and Results

The following activities were successfully completed:

1. Installed and configured Docker on Ubuntu.

2. Downloaded the official Nginx Docker image.

3. Created and started an Nginx container.

4. Configured port mapping between host port 8080 and container port 80.

5. Accessed the Nginx welcome page through a web browser.

6. Verified container logs and successful HTTP responses.

7. Configured and verified the container restart policy.

## 10. Conclusion

Nginx was successfully deployed using Docker on the Ubuntu system. The container is running, the port mapping is functional, and the Nginx welcome page is accessible through the browser.

Docker image management, container operations, logging, port mapping, and restart policies were successfully demonstrated.

