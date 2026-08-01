FROM ubuntu:24.04

WORKDIR /wordcount

COPY . .

RUN apt update && \
    apt install -y gcc make jq && \
    make check

CMD ["./build/wordcount"]