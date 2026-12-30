
FROM ubuntu:22.04

RUN apt update && \
    apt install -y curl ca-certificates tar && \
    rm -rf /var/lib/apt/lists/*

CMD ["bash"]
