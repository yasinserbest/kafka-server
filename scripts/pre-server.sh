#you should run this script before start your broker server. önce bi cluster id yaratmalısın.
KAFKA_CLUSTER_ID=$($KAFKA_HOME/bin/kafka-storage random-uuid)
echo "Generated Cluster ID: $KAFKA_CLUSTER_ID"

#sonrada o broker için storage alanı belirtmen lazım
"$KAFKA_HOME"/bin/kafka-storage format \
  --cluster-id "$KAFKA_CLUSTER_ID" \
  --config "$KAFKA_HOME"/etc/kafka/server.properties


echo "OK"
