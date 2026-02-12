#!/usr/bin/env bash
set -e

service ssh start

# Format NameNode only first time
if [ ! -f /hadoopdata/dfs/name/current/VERSION ]; then
  echo "Formatting HDFS NameNode..."
  hdfs namenode -format -force
fi

echo "Starting HDFS..."
start-dfs.sh

echo "Starting YARN..."
start-yarn.sh

echo "Hadoop is running."

tail -f /dev/null
