#!/bin/bash
set -e

psql -v ON_ERROR_STOP=1 \
    --username "$POSTGRES_USER" \
    --dbname "$POSTGRES_DB" \
    --set=sub_user="$SUBMISSION_DB_USER" \
    --set=sub_pass="$SUBMISSION_DB_PASSWORD" \
    --set=sub_db="$SUBMISSION_DB_NAME" \
    --set=scan_user="$SCANNER_DB_USER" \
    --set=scan_pass="$SCANNER_DB_PASSWORD" \
    --set=scan_db="$SCANNER_DB_NAME" <<'SQL'

CREATE ROLE :"sub_user" LOGIN PASSWORD :'sub_pass';
CREATE DATABASE :"sub_db" OWNER :"sub_user";

CREATE ROLE :"scan_user" LOGIN PASSWORD :'scan_pass';
CREATE DATABASE :"scan_db" OWNER :"scan_user";

REVOKE CONNECT ON DATABASE :"sub_db" FROM PUBLIC;
REVOKE CONNECT ON DATABASE :"scan_db" FROM PUBLIC;

GRANT CONNECT ON DATABASE :"sub_db" TO :"sub_user";
GRANT CONNECT ON DATABASE :"scan_db" TO :"scan_user";

SQL