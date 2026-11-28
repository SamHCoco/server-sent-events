#!/bin/bash

/opt/kafka/bin/kafka-topics.sh \
  --bootstrap-server localhost:9092 \
  --create \
  --if-not-exists \
  --topic server-sent-events \
  --partitions 1 \
  --replication-factor 1
