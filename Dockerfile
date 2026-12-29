FROM ubuntu:latest

RUN apt-get update && apt-get install -y \
  python3 \
  python3-yaml \
  git \
  && rm -rf /var/lib/apt/lists/*

RUN python3-yaml install pyYAML

COPY feed.py /usr/bin/feed.py

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]