# claudecode-slock-docker-machine


# build

docker compose build --no-cache

# start

docker compose run --rm claude

# debug

docker exec -it claude-code-cli bash

# run claude code only

docker compose run --rm -it claude-agent claude