#!/bin/bash

SRC_HOST="source_host"
SRC_USER="src_user"
SRC_PASS="src_password"
SRC_DB="sales_db"

TGT_HOST="target_host"
TGT_USER="tgt_user"
TGT_PASS="tgt_password"
TGT_DB="sales_warehouse"

TABLE="orders"
LAST_RUN_FILE="/tmp/last_run.txt"
DATA_FILE="/tmp/orders_data.sql"

# Default date if first run
if [ ! -f "$LAST_RUN_FILE" ]; then
  echo "1970-01-01 00:00:00" > $LAST_RUN_FILE
fi

LAST_RUN=$(cat $LAST_RUN_FILE)
CURRENT_RUN=$(date '+%Y-%m-%d %H:%M:%S')

echo "Fetching records after $LAST_RUN"

# Extract incremental data
mysql -h $SRC_HOST -u $SRC_USER -p$SRC_PASS $SRC_DB <<EOF > $DATA_FILE
SELECT * FROM $TABLE
WHERE created_at > '$LAST_RUN';
EOF

# Load into target
mysql -h $TGT_HOST -u $TGT_USER -p$TGT_PASS $TGT_DB <<EOF
LOAD DATA LOCAL INFILE '$DATA_FILE'
INTO TABLE $TABLE;
EOF

# Update last run timestamp
echo "$CURRENT_RUN" > $LAST_RUN_FILE

echo "Incremental load completed"