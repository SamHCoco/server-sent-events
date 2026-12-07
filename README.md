# Server-Sent Events (SSE) with Kafka

- Java *21.0.13.1 or later* required to build project.

## Server-Sent Events (SSE)

- An alternative to HTTP polling that maintains a persistent HTTP connection between the client and server.
- Used for one-way communication, from server to client (unlike WebSockets, which are used for two-way communication).
- Allows the server to continuously push updates to the client whenever new data becomes available, without the client repeatedly requesting it.

## Application Overview

Application uses Kafka and Spring Boot SSE to broadcast real-time events to all connected browser clients.

## Event Flow

```mermaid
flowchart TD
    A["1. Producer publishes event to Kafka<br/>server-sent-events topic"]
    B["2. Spring Kafka Consumer receives event"]
    C["3. Consumer passes event to SSE Controller"]
    D["4. SSE Controller broadcasts event<br/>to all connected browser clients"]

    A --> B --> C --> D
```

## Client Connection

- Browser clients connect via `GET /events`.
- Disconnected or failed clients are removed from the emitter list.