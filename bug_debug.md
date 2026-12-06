# Problems & Debugging – SQL Data Warehouse Project

This document records the technical issues encountered during the development of the SQL Data Warehouse Project, their causes, troubleshooting steps, and solutions for future reference.

---

## Issue 1: MySQL Error 3948 – Loading Local Data Is Disabled

**Date:** 7 December 2026  
**Database:** MySQL 8.0.45  
**SQL Client:** MySQL Workbench  
**Operating System:** macOS  
**Target Table:** `bronze.crm_cust_info`

### 1. Problem Description

While importing a CSV file into the Bronze layer using bulk loading, MySQL returned the following error:

```text
Error Code: 3948.
Loading local data is disabled;
this must be enabled on both the client and server sides.
```

**Objective:** Import raw CRM customer data from a local CSV file into the MySQL Bronze table.

### 2. Root Cause

The MySQL `LOCAL INFILE` feature was disabled.

MySQL requires permission on both sides:

- **Server side:** MySQL Server must allow local file loading.
- **Client side:** MySQL Workbench must allow the client to send local files.

Both configurations must be enabled to import local CSV files using `LOAD DATA LOCAL INFILE`.

### 3. Solution – Step-by-Step

#### Step 1: Enable LOCAL INFILE on MySQL Server

Executed:

```sql
SET GLOBAL local_infile = 1;
```

This enables local file loading on the MySQL server at runtime.

#### Step 2: Verify Server Configuration

Executed:

```sql
SHOW GLOBAL VARIABLES LIKE 'local_infile';
```

Expected result:

```text
Variable_name: local_infile
Value: ON
```

#### Step 3: Enable LOCAL INFILE in MySQL Workbench

Navigated to:

1. Open MySQL Workbench.
2. Go to the Home screen.
3. Right-click the MySQL connection.
4. Select **Edit Connection**.
5. Open the **Advanced** tab.
6. Locate the **Others** field.

Existing configuration:

```text
DbSqlEditor:LastDefaultSchema=learn_data_science
lastConnected=1796593920
serverVersion=8.0.45
```

Added the following setting on a separate new line:

```text
OPT_LOCAL_INFILE=1
```

Final configuration:

```text
DbSqlEditor:LastDefaultSchema=learn_data_science
lastConnected=1796593920
serverVersion=8.0.45
OPT_LOCAL_INFILE=1
```

**Important:** Existing connection settings were preserved.

7. Saved the connection.
8. Disconnected from MySQL.
9. Reconnected to apply the client configuration.

### 4. CSV Bulk Import Command

```sql
LOAD DATA LOCAL INFILE
'/Users/pushpaneupane/Desktop/sql-data-warehouse-project/source_crm/cust_info.csv'
INTO TABLE bronze.crm_cust_info
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;
```
---

##  Future Debugging Checklist

Whenever a CSV import fails, follow these steps:

- [ ] Verify the CSV file path.
- [ ] Verify the CSV filename and extension.
- [ ] Check server configuration using `SHOW GLOBAL VARIABLES LIKE 'local_infile';
