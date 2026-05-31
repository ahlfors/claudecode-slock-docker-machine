#!/bin/sh
set -e

if [ "$1" != "start-daemon" ]; then
    exec "$@"
fi

# 检查服务所需的 API Key
if [ -z "$SLOCK_API_KEY" ]; then
    echo "核心错误: 未检测到 SLOCK_API_KEY 环境变量。请在 docker-compose.yml 中配置。"
    exit 1
fi

echo "正在前台启动 Slock.ai daemon 服务..."
# 使用 exec 让 daemon 成为 PID 1 进程，保证容器常驻且能优雅退出
exec npx @slock-ai/daemon@v0.54.2 --server-url https://api.slock.ai --api-key "$SLOCK_API_KEY"