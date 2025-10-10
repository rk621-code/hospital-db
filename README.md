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

### SQL Queries Overview

This project implements six SQL queries that analyze and manage data from the hospital database:

1. **Q1:** Lists all doctors working at hospitals located in **London**, including hospital details.  
2. **Q2:** Retrieves all prescriptions for a particular patient, ordered by prescription date (newest first).  
3. **Q3:** Displays all prescriptions issued by a selected doctor, showing the corresponding patient names.  
4. **Q4:** Demonstrates how to add a **new patient** into the database and return their newly created ID.  
5. **Q5:** Identifies the **doctor with the highest number of prescriptions** across all hospitals.  
6. **Q6:** Lists all doctors working at the **largest hospital** (based on the number of beds).  

Each query was tested in MySQL to ensure correctness and data integrity, using the provided CSV datasets for hospitals, doctors, patients, and prescriptions.

### Project Workflow

The hospital database was built and tested in MySQL following these steps:

1. Created the database and tables using **create_tables.sql**.  
2. Imported CSV files for hospitals, doctors, patients, and prescriptions using **load_data.sql**.  
3. Verified data integrity using `SELECT COUNT(*)` commands (Hospitals = 40, Doctors = 8, Patients = 5, Prescriptions = 6).  
4. Wrote and tested SQL queries in **queries.sql** to meet the assignment requirements.  
5. Saved screenshots of MySQL results in the **screenshots/** folder.  
6. Committed all progress to GitHub as a record of development and testing.
