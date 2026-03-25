# Harbor Distributed Inventory Sync Assessment

This repository contains a Senior DevOps/Backend SWE take-home task for Bespoke Labs, implemented using the **Harbor** framework.

## Task Overview
The `distributed_inventory_sync` microservice is failing to deploy due to a series of configuration, dependency, and networking issues. The goal is for an AI agent to identify and correct these issues within the container environment.

## Key Components
- **Task Config**: `distributed_inventory_sync/task.toml`
- **Instructions**: `distributed_inventory_sync/instruction.md`
- **Environment**: Original broken files in `distributed_inventory_sync/environment/`
- **Solution**: A golden solution script in `distributed_inventory_sync/solution/solve.sh`
- **Tests**: Verification logic in `distributed_inventory_sync/tests/test_outputs.py`

## How to Run & Verify

### 1. Prerequisites
- Python 3.12+
- `uv` package manager (`curl -LsSf https://astral.sh/uv/install.sh | sh`)
- Harbor CLI (`uv tool install harbor`)
- Docker Desktop (ensure File Sharing is enabled for this directory)

### 2. Verify with Oracle (Golden Solution)
To run the automated golden solution and verify that the tests pass:
```bash
harbor run -p "./distributed_inventory_sync" -a oracle
```

### 3. Test with an AI Agent
To test if an AI agent can solve the problem independently:
```bash
harbor run -p "./distributed_inventory_sync" -a terminus-2 --models groq/moonshotai/kimi-k2-instruct-0905
```

### 4. Utility Scripts
- **Revert to Broken State**: If you've modified the environment locally and want to reset the task for a fresh agent run, use:
  ```bash
  bash distributed_inventory_sync/revert.sh
  ```
- **Apply Golden Solution**: To manually apply the golden solution to the `environment/` files:
  ```bash
  bash distributed_inventory_sync/solution/solve.sh
  ```

## Recent Job Logs
Job result reports are stored in the `jobs/` directory. If you encounter Docker permission issues on Mac (e.g., `mkdir /host_mnt/Users/...: operation not permitted`), ensure this directory is added to your Docker File Sharing settings.
