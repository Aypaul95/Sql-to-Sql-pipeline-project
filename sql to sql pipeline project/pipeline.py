import pyodbc  # Library to connect Python to SQL Server using ODBC
import time    # Library to track execution time

# ── Connection string for SQL Server (Windows Auth) ──
CONN_STR = (
    'DRIVER={ODBC Driver 17 for SQL Server};'  # Specifies the SQL Server ODBC driver
    'SERVER=localhost\\SQLEXPRESS;'                        # SQL Server instance (running locally)
    'DATABASE=HRPipelineDB;'                   # Target database name
    'Trusted_Connection=yes;'                  # Use Windows Authentication (no username/password)
)

# List of SQL files to execute in order (ETL steps)
SQL_FILES = ['raw_tables.sql', 'transformation.sql']

def run_sql_file(cursor, filepath):
    print(f'\n>>> Running {filepath} ...')  # Print which SQL file is being executed
    
    # Open and read the SQL file
    with open(filepath, 'r') as f:
        sql = f.read()
    
    # Split SQL script into batches using "GO"
    # SQL Server uses GO as a batch separator, but pyodbc doesn't understand it
    batches = [b.strip() for b in sql.split('\nGO') if b.strip()]
    
    # Execute each batch separately
    for batch in batches:
        try:
            cursor.execute(batch)  # Run SQL command
            cursor.commit()        # Save changes to the database
        except Exception as e:
            print(f'  [ERROR] {e}')  # Print any error that occurs
    
    print(f'  [DONE] {filepath}')  # Indicate completion of file execution

def main():
    print('=== SQL ETL Pipeline Starting ===')
    start = time.time()  # Start tracking execution time
    
    # Establish connection to SQL Server
    conn = pyodbc.connect(CONN_STR)
    cursor = conn.cursor()  # Create cursor to execute SQL commands
    
    # Loop through each SQL file and execute it
    for sql_file in SQL_FILES:
        run_sql_file(cursor, sql_file)
    
    # Quick verification step: count rows in cleaned table
    cursor.execute('SELECT COUNT(*) FROM dbo.clean_employees')
    count = cursor.fetchone()[0]  # Fetch the result (first column of first row)
    
    # Print success message with row count and execution time
    print(f'\n✅ Pipeline complete. Rows in clean_employees: {count}')
    print(f'   Total time: {round(time.time()-start, 2)}s')
    
    conn.close()  # Close the database connection

# Entry point of the script
if __name__ == '__main__':
    main()