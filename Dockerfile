FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && \
    apt install -y --no-install-recommends curl ca-certificates tar && \
    curl -s ifconfig.me; echo "" && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

CMD ["bash"]
