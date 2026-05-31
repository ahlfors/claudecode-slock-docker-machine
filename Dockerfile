# 使用轻量级的 Node 镜像
FROM node:24.16.0-slim 

# 安装 git 和 openssh 
RUN apt-get update && apt-get install -y \
    git \
    openssh-client \
    && rm -rf /var/lib/apt/lists/*

# 全局安装 Claude Code 和 Slock Daemon (避免每次启动 npx 都要重新下载)
RUN npm install -g @anthropic-ai/claude-code@2.1.150 @slock-ai/daemon@v0.54.2

WORKDIR /app

# 复制并配置 entrypoint 脚本
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh
# 设置用户为 node 避免权限问题
USER node


# 设置 Entrypoint 接管启动流程
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

# 默认执行的命令，会作为参数传递给 entrypoint.sh
CMD ["start-daemon"]