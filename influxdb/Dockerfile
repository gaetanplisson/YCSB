# YCSB-TS runner image for the InfluxDB binding.
# Build context is the repo root:
#   docker build -f influxdb/Dockerfile -t ycsb-influxdb-bench .
FROM maven:3.9-eclipse-temurin-8

WORKDIR /ycsb
COPY . .

# Build the binding (and its in-repo deps: core, influxdb-java), then freeze
# the runtime classpath so the container never needs to call maven again.
RUN mvn -B -pl com.yahoo.ycsb:influxdb-binding -am clean install -DskipTests -Dcheckstyle.skip \
    && mvn -B -q -pl com.yahoo.ycsb:influxdb-binding dependency:build-classpath \
         -DincludeScope=compile -Dmdep.outputFile=/ycsb/influxdb/classpath.txt \
    && chmod +x influxdb/docker-entrypoint.sh

# Same CLI as bin/ycsb, e.g.:
#   docker run --rm ycsb-influxdb-bench load influxdb -s -P workloads/workloada \
#     -p ip=influxdb -p port=8086 -p batch=true -p batchactions=1 -p batchflushms=1000
ENTRYPOINT ["/ycsb/influxdb/docker-entrypoint.sh"]
