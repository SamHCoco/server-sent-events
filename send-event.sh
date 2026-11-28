#!/bin/bash

echo '{"message":"TEST10"}' | docker exec -i kafka-sse /opt/kafka/bin/kafka-console-producer.sh \
  --bootstrap-server localhost:9092 \
  --topic server-sent-events
