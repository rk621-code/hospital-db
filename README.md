## Full Workflow Script (`update_all.sh`)

To automate updating the repository, you can use a shell script that:

1. Runs queries and saves outputs to `screenshots/queries_output.txt`.  
2. Generates table row counts and saves to `screenshots/table_counts.txt`.  
3. Exports the full database (`export_db.sql`).  
4. Stages all updated files for Git.  
5. Commits with a descriptive message.  
6. Pushes everything to GitHub.

**Example script content:**

```bash
#!/bin/bash

MYSQL_USER="hds"
MYSQL_DB="hospital_db"
GIT_BRANCH="main"

echo "=============================="
echo "Starting hospital-db full update..."
echo "=============================="

mysql -u $MYSQL_USER -p $MYSQL_DB -e "SOURCE queries.sql" > screenshots/queries_output.txt

mysql -u $MYSQL_USER -p -e "USE $MYSQL_DB; \
SELECT 'hospitals', COUNT(*) FROM hospitals UNION ALL \
SELECT 'doctors', COUNT(*) FROM doctors UNION ALL \
SELECT 'patients', COUNT(*) FROM patients UNION ALL \
SELECT 'prescriptions', COUNT(*) FROM prescriptions;" \
> screenshots/table_counts.txt

mysqldump -u $MYSQL_USER -p --databases $MYSQL_DB > export_db.sql

git add .
git commit -m "Update export_db.sql, queries output, table counts, README, and screenshots"
git push origin $GIT_BRANCH

echo "=============================="
echo "All updates complete!"
echo "=============================="

