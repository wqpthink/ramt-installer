# Deploy checklist (agent contract)

This file is read by an AI agent. It is not executed directly. The agent must:
1. Do a read-only check first and print a confirmation summary.
2. Wait for explicit confirmation before changing anything on the server.
3. Follow the rollback rule if the readiness check fails.

## Server

- RAMT connection name: `<YOUR_RAMT_CONNECTION_NAME>`
- Working directory: `<REMOTE_APP_DIR>` (e.g. `/home/user/apps/my-service`)

## Local artifact

- Local path: `<LOCAL_BUILD_PATH>` (e.g. `./target/app.jar`)
- Expected size/build time (optional): `<SIZE_AND_TIME>`

## Remote target

- Target path: `<REMOTE_JAR_PATH>` (e.g. `/home/user/apps/my-service/lib/app.jar`)
- Backup dir: `<REMOTE_BACKUP_DIR>` (e.g. `/home/user/apps/my-service/bak`)
- Keep last N backups: `3`

## Commands

- Stop: `bash ./stop.sh`
- Start: `bash ./start.sh`
- Log file: `<REMOTE_LOG_PATH>` (e.g. `logs/app.log`)

## Readiness check

- Success line: `Started .* in .* seconds`
- Failure line: `APPLICATION FAILED TO START`
- Timeout: `120` seconds

## Rollback rule

If the readiness check fails:
1. Stop the new version.
2. Restore the latest backup jar to the target path.
3. Start the old version.
4. Report the failure and the log tail to the user.