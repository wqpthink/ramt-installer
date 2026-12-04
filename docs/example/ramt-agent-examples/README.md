# RAMT Agent Examples

Examples of driving RAMT's local API from a script or an AI agent.

RAMT is an SSH client that holds your configured hosts and credentials. Its local API (REST + WebSocket, default `127.0.0.1:18765`) lets external programs reuse those hosts without ever seeing the password or private key.

## What's here

- `ramt-deploy.md` — a deploy checklist that an agent reads and follows. It's a plain markdown contract, not code.
- `curl-example.sh` — minimal API calls: list hosts, open a session, run a command.

## Prerequisites

1. Install RAMT: https://github.com/wqpthink/ramt-installer/releases
2. Configure at least one SSH host in RAMT.
3. In RAMT: Settings → Local API → copy the token. API docs at `http://127.0.0.1:18765/api/v1/openapi.json`.

## Using the checklist

Copy `ramt-deploy.md`, replace the placeholders (server name, local file path, remote path, stop/start commands, log path), and give it to your agent along with the API token. The agent should:

1. Read the checklist and produce a confirmation summary — **read-only, no server changes**.
2. Wait for you to confirm.
3. Upload, stop, swap, start, watch the log for the readiness line.
4. On failure, roll back using the backup rule in the checklist.

## A note on credentials

The API never returns passwords, private keys, or passphrases. The agent only refers to a host by its configured name. This is the whole point: automation without putting secrets in prompts or logs.