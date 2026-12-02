#!/bin/sh
# Minimal replacement for bin/ycsb (python 2 only, and calls maven at runtime).
# Usage: <load|run> influxdb [ycsb args...]
set -e
case "$1" in
  load) phase=-load ;;
  run)  phase=-t ;;
  *) echo "usage: <load|run> influxdb [ycsb args...]" >&2; exit 2 ;;
esac
shift
[ "$1" = "influxdb" ] && shift

CP="/ycsb/influxdb/conf:$(ls /ycsb/influxdb/target/influxdb-binding-*.jar | head -1):$(cat /ycsb/influxdb/classpath.txt)"
exec java ${JAVA_OPTS} -cp "$CP" com.yahoo.ycsb.Client -db com.yahoo.ycsb.db.InfluxDBClient "$@" "$phase"
