import psycopg2
from psycopg2 import sql
import sys

def connect_to_postgres(host='localhost', database='your_db', user='your_user', password='your_password', port=5432):
    "Connect to PostgreSQL database using psycopg2"
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        
        
        # Create a cursor object
        cursor = connection.cursor()
        
        # Execute a simple query to test the connection
        cursor.execute("SELECT version();")
        db_version = cursor.fetchone()
        print(f"PostgreSQL database version: {db_version[0]}")
        
        # Close cursor and connection
        cursor.close()
        connection.close()
        print("PostgreSQL connection closed.")
        
        return True
        
    except psycopg2.Error as error:
        print(f"Error connecting to PostgreSQL: {error}")
        return False

if __name__ == '__main__':
    # Database connection parameters
    # Note: In a real application, these should be loaded from environment variables or config
    success = connect_to_postgres()
    if success:
        print(f"Script {os.path.basename(__file__)} executed successfully")
    else:
        print(f"Script {os.path.basename(__file__)} failed to connect to database")
