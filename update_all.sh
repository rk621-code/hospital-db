#!/bin/bash

MYSQL_USER="hds"
MYSQL_DB="hospital_db"
GIT_BRANCH="main"

echo "=============================="
echo "Starting hospital-db full update..."
echo "=============================="

# Run queries
mysql -u $MYSQL_USER -p $MYSQL_DB -e "SOURCE queries.sql" > screenshots/queries_output.txt

# Table counts
mysql -u $MYSQL_USER -p -e "USE $MYSQL_DB; \
SELECT 'hospitals', COUNT(*) FROM hospitals UNION ALL \
SELECT 'doctors', COUNT(*) FROM doctors UNION ALL \
SELECT 'patients', COUNT(*) FROM patients UNION ALL \
SELECT 'prescriptions', COUNT(*) FROM prescriptions;" \
> screenshots/table_counts.txt

# Export database
mysqldump -u $MYSQL_USER -p --databases $MYSQL_DB > export_db.sql

# Git add, commit, push
git add .
git commit -m "Update export_db.sql, queries output, table counts, README, and screenshots"
git push origin $GIT_BRANCH

echo "=============================="
echo "All updates complete!"
echo "=============================="

