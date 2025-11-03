import mysql.connector
from mysql.connector import Error

def execute_select_query():
    """
    Connects to MySQL database and executes a SELECT query
    """
    try:
        # Database connection parameters
        connection = mysql.connector.connect(
            host='localhost',          # Replace with your MySQL host
            database='your_database',  # Replace with your database name
            user='your_username',      # Replace with your MySQL username
            password='your_password'   # Replace with your MySQL password
        )
        
        if connection.is_connected():
            print("Successfully connected to MySQL database")
            
            cursor = connection.cursor()
            
            # Example SELECT query - replace with your actual query
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Replace with your table name
            
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print("Total number of rows in table: ", cursor.rowcount)
            print("\nPrinting each row:")
            
            for row in records:
                print(row)
                
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
        
    finally:
        # Closing database connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_select_query()
