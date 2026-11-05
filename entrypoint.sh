#!/bin/sh
set -e

if [ "$1" != "start-computer" ]; then
    exec "$@"
fi

: "${RAFT_SERVER_SLUG:?RAFT_SERVER_SLUG is required, e.g. apecloud}"
: "${RAFT_SERVER_URL:=https://api.raft.build}"

export PATH="/home/node/.local/bin:${PATH}"
export RAFT_SERVER_URL
export SLOCK_SERVER_URL="${SLOCK_SERVER_URL:-$RAFT_SERVER_URL}"

if ! command -v raft-computer >/dev/null 2>&1; then
    echo "raft-computer not in PATH. Rebuild the image."
    exit 1
fi

SLUG="$RAFT_SERVER_SLUG"
case "$SLUG" in
    /*) ;;
    *) SLUG="/$SLUG" ;;
esac

# 已 attach 则只前台拉起，避免每次 setup 再走一遍登录
if raft-computer status --json 2>/dev/null | grep -q "\"serverSlug\":\"${RAFT_SERVER_SLUG}\""; then
    echo "Raft Computer already attached to ${SLUG}, starting foreground..."
    exec raft-computer start --foreground "$SLUG"
fi

if [ -z "$RAFT_MACHINE_ID" ]; then
    echo "First start in this volume needs RAFT_MACHINE_ID (Computers page)."
    echo "Without it, setup cannot adopt the old slock daemon row."
    exit 1
fi

SETUP_ARGS="setup $SLUG --server-url $RAFT_SERVER_URL --machine $RAFT_MACHINE_ID --yes --foreground"
if [ -n "$RAFT_COMPUTER_NAME" ]; then
    SETUP_ARGS="$SETUP_ARGS --name $RAFT_COMPUTER_NAME"
fi

echo "Setting up Raft Computer: $SLUG machine=$RAFT_MACHINE_ID"
# --foreground：setup 末尾 start 占住 PID 1，容器才不会退
exec raft-computer $SETUP_ARGS
