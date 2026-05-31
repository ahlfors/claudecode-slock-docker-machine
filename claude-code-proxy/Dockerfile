FROM python:3.12-slim
WORKDIR /app
# 安装构建依赖（httptools 需要 gcc）
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    && rm -rf /var/lib/apt/lists/*
# 安装 uv
RUN pip install uv --no-cache-dir
# 复制项目文件
ADD . /app
# 用 uv 安装依赖（跳过 lockfile 检查，避免版本锁定问题）
RUN uv sync --locked --python 3.12 || uv sync --python 3.12
CMD ["uv", "run", "--python", "3.12", "start_proxy.py"]