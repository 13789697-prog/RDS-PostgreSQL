#!/usr/bin/env bash
set -euo pipefail
: "${PGHOST:?set PGHOST to the RDS endpoint}"
: "${PGUSER:?set PGUSER}"
: "${PGDATABASE:=postgres}"
export PGSSLMODE=require
psql -f schema.sql
