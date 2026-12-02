# YCSB runner image for the Redis binding.
# Build context is the YCSB repo root (see docker-compose.yml: context: ..).
FROM maven:3.9-eclipse-temurin-8

# bin/ycsb is a python script; the maven image ships no python.
RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 \
    && ln -sf /usr/bin/python3 /usr/local/bin/python \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /ycsb
COPY . .
RUN mvn -B -pl site.ycsb:redis-binding -am clean package -DskipTests

# Extra args are appended to the entrypoint, e.g.:
#   docker compose run --rm ycsb run redis -s -P workloads/workloada -p redis.host=redis
ENTRYPOINT ["./bin/ycsb"]
