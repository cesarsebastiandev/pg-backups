#!/bin/bash
set -e
set -u

# Load variables from .env
export $(grep -v '^#' .env | xargs)

# Function to create database and user
function create_database_and_user() {
    dbname=$1
    dbuser=$2
    dbpass=$3
    echo "Creating user '$dbuser' and database '$dbname' with password '$dbpass'"
    
    psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" <<-EOSQL
      CREATE USER "$dbuser" WITH ENCRYPTED PASSWORD '$dbpass';
      CREATE DATABASE "$dbname" OWNER "$dbuser";
EOSQL
}

# Function to create employees table and insert records
function populate_employees() {
    dbname=$1
    dbuser=$2
    shift 2
    employees=("$@")

    echo "Creating table and inserting employees into '$dbname'"

    psql -v ON_ERROR_STOP=1 --username "$dbuser" --dbname "$dbname" <<-EOSQL
      CREATE TABLE IF NOT EXISTS employees (
          id SERIAL PRIMARY KEY,
          first_name VARCHAR(50),
          last_name VARCHAR(50),
          hire_date DATE DEFAULT CURRENT_DATE
      );
EOSQL

    for emp in "${employees[@]}"; do
        psql -v ON_ERROR_STOP=1 --username "$dbuser" --dbname "$dbname" <<-EOSQL
          INSERT INTO employees (first_name, last_name, hire_date) VALUES ($emp);
EOSQL
    done
}

# Arrays with employees
dev_employees=(   
    "'John','Doe','2025-01-01'"
    "'Jane','Smith','2025-01-02'"
    "'Alice','Brown','2025-01-03'"
    "'Bob','White','2025-01-04'"
    "'Carol','Green','2025-01-05'"
    "'David','Black','2025-01-06'"
    "'Eve','Adams','2025-01-07'"
    "'Frank','Miller','2025-01-08'"
    "'Grace','Wilson','2025-01-09'"
    "'Hank','Moore','2025-01-10'"
)
qa_employees=( 
    "'Laura','King','2025-02-01'"
    "'Tom','Lee','2025-02-02'"
    "'Nina','Scott','2025-02-03'"
    "'Oscar','Young','2025-02-04'"
    "'Paula','Hall','2025-02-05'"
)
prod_employees=(
    "'John','Doe','2025-01-01'"
    "'Jane','Smith','2025-01-02'"
)

# Create databases and populate them
databases=("DEV" "QA" "PROD")

for env in "${databases[@]}"; do
    dbname_var="DB_${env}_NAME"
    dbuser_var="DB_${env}_USER"
    dbpass_var="DB_${env}_PASS"

    dbname=${!dbname_var}
    dbuser=${!dbuser_var}
    dbpass=${!dbpass_var}

    create_database_and_user "$dbname" "$dbuser" "$dbpass"

    # Populate records according to the database
    if [ "$env" = "DEV" ]; then
        populate_employees "$dbname" "$dbuser" "${dev_employees[@]}"
    elif [ "$env" = "QA" ]; then
        populate_employees "$dbname" "$dbuser" "${qa_employees[@]}"
    elif [ "$env" = "PROD" ]; then
        populate_employees "$dbname" "$dbuser" "${prod_employees[@]}"
    fi
done

echo "All databases created successfully!"
