# Project Zomboid server (Docker)

## What you need

- Docker Desktop (Windows: with the WSL2 backend) and Git
- UDP ports 16261 and 16262 reachable if friends join over the internet
  (router port forwarding, or a tool like Tailscale)

## 1. Get the files

    git clone <repo-url>
    cd <repo-folder>

## 2. Create your settings

    copy .env.example .env

Open `.env` and set the passwords. Keep SERVERNAME exactly as it is in the
example, or the saved world won't be found.

## 3. Build the image (the first build downloads several GB)

    docker build -t kentaki:42.23 .

## 4. Add the world

Unzip the world archive I sent you so that a `data` folder sits next to
`docker-compose.yml`:

    kentaki\
      docker-compose.yml
      .env
      data\
        Server\
        Saves\

If you already have an old `data` folder, move it away first.
(Skip this step to start a brand-new world instead.)

## 5. Start the server

    docker compose up -d
    docker compose logs -f

Wait for `*** SERVER STARTED ****`. Check that the log shows version 42.23.
Press Ctrl+C to stop watching; the server keeps running.

## 6. Join

In the game: Join > add server > your IP (127.0.0.1 on the same PC),
port 16261, then the join password.

## Stopping and handing over

Always stop the server before sending the world to someone else:

    docker compose stop
    Compress-Archive -Path data -DestinationPath pz-world.zip

Only one person hosts at a time. Always start from the newest archive.

## Troubleshooting

- "Not a directory" errors or a restart loop: stop with `docker compose down`,
  delete the contents of `data` (only if it is a fresh, empty world) and retry.
- "exec format error": `entrypoint.sh` must start with `#!/bin/bash` and
  use LF line endings.
- Version mismatch: the server and every player must be on the same version.
