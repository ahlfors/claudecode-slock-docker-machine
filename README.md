# claudecode-slock-docker-machine

cp .env.example .env

# build

docker compose build --no-cache
docker compose up -d

# start

docker compose run --rm -it claude-agent raft-computer login --server-url https://api.raft.build
docker compose up -d

# debug

docker exec -it claude-code-cli bash

# run claude code only

docker compose run --rm -it claude-agent claude