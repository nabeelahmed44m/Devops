# instruction.md

The Inventory Sync microservice is failing to deploy correctly in the Docker environment. This service is a critical part of our system, and we need it back up and running.

### Problem Description
The service is supposed to expose a health check endpoint at `/health` on port 8080. However, the container is either failing to start or the endpoint returns unexpected results. 

### Your Tasks
1. Identify and resolve all issues preventing the service from starting within the Docker container.
2. Ensure the service is accessible on the correct host and port (8080).
3. Verify that the `/health` endpoint returns a `200 OK` status with `{"status": "healthy"}`.
4. Ensure the service handles its dependencies and configuration correctly.

### Environment
- The application code is in `/app`.
- The `Dockerfile` and `start.sh` are in the environment and may have configuration issues.
- You can build the image with `docker build -t inventory-sync .` and run it with `docker run -p 8080:8080 inventory-sync`.
- Use the task logs to diagnose failure.

### Success Criteria
- The service is accessible at `http://localhost:8080/health`.
- The health check endpoint responds with:
  ```json
  {"status": "healthy"}
  ```
- The container remains stable after start.

Do not modify the `tests/` directory if present. Modify only the `environment/` files to fix the service.
