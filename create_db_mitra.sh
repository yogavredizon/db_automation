#!/bin/bash

echo "Generating database for ${1}..."
DB_PREFIXS=("market" "portal" "middleware")

if [ $1 != "" ]; then
	for x in "${DB_PREFIXS[@]}"; do 
	/usr/bin/mysql -h ${2} \
		-u ${3} \
		--password=${4} \
		-e "CREATE DATABASE IF NOT EXISTS ${1}_$x; GRANT ALL PRIVILEGES ON ${1}_$x.* TO '${1}'@'%'; FLUSH PRIVILEGES;" 
	done
else
	echo "Merchant name is invalid"
fi
