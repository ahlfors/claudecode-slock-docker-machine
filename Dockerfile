FROM node:24.16.0-slim 

RUN apt-get update && apt-get install -y --no-install-recommends\
    git \
    openssh-client \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN npm install -g @anthropic-ai/claude-code@2.1.150
USER node
ENV HOME=/home/node
ENV PATH="/home/node/.local/bin:${PATH}"
RUN curl -fsSL https://cdn.raft.build/computer/install.sh | sh

USER root
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

USER node
WORKDIR /app
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["start-computer"]