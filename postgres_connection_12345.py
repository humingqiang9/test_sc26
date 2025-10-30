"""
Python script to connect to PostgreSQL using psycopg2
"""
import psycopg2
from psycopg2 import sql

def connect_to_postgres(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Create connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        print("Successfully connected to PostgreSQL database")
        return connection
    
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        return None

def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        results: Query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        
        if query.strip().upper().startswith("SELECT"):
            results = cursor.fetchall()
            return results
        else:
            # For INSERT, UPDATE, DELETE operations
            connection.commit()
            print("Query executed successfully")
            return None
    
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        connection.rollback()
        return None

def close_connection(connection):
    """
    Close the database connection
    
    Args:
        connection: psycopg2 connection object
    """
    if connection:
        connection.close()
        print("PostgreSQL connection closed")

# Example usage
if __name__ == "__main__":
    # Database connection parameters (replace with your actual values)
    DB_HOST = "localhost"
    DB_NAME = "your_database_name"
    DB_USER = "your_username"
    DB_PASSWORD = "your_password"
    DB_PORT = 5432
    
    # Connect to database
    conn = connect_to_postgres(DB_HOST, DB_NAME, DB_USER, DB_PASSWORD, DB_PORT)
    
    if conn:
        # Example query (uncomment to test)
        # results = execute_query(conn, "SELECT version();")
        # if results:
        #     print("Database version:", results[0][0])
        
        # Close connection
        close_connection(conn)