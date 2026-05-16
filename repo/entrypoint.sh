#!/bin/bash
set -e

# Start MySQL
service mysql start

# Wait for MySQL to be ready
until mysqladmin ping >/dev/null 2>&1; do echo "Waiting for MySQL..."; sleep 1; done

# Set password if not already set (Try connecting without password)
if mysql -u root -e "status" >/dev/null 2>&1; then
    mysql -u root -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '5214521'; FLUSH PRIVILEGES;"
fi

# Initialize Database
mysql -u root -p5214521 -e "CREATE DATABASE IF NOT EXISTS school CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p5214521 school < /app/db/init.sql

# Start Tomcat
catalina.sh run
