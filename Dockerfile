
FROM ubuntu:22.04

RUN apt update && \
    apt install -y curl ca-certificates tar && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN curl -L -o gost.tar.gz \
    "https://github.com/go-gost/gost/releases/download/v3.0.0-rc10/gost_3.0.0-rc10_linux_amd64.tar.gz" && \
    tar -xvzf gost.tar.gz && \
    chmod +x gost && \
    rm gost.tar.gz

EXPOSE 16607

CMD ["./gost", "-L", "http://loganberries8:PCovPLmAoImvqZvhK6@:16607"]
