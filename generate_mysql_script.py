import mysql.connector
import random
import string
import os

def create_mysql_select_script():
    """
    Creates a Python script that executes a SELECT query on MySQL with a random filename
    """
    # The content of the MySQL SELECT script
    mysql_script_content = '''import mysql.connector

def execute_mysql_select():
    """
    Connects to MySQL and executes a SELECT query
    """
    try:
        # Establish connection to MySQL database
        connection = mysql.connector.connect(
            host='localhost',  # Change this to your MySQL host
            database='your_database',  # Change this to your database name
            user='your_username',  # Change this to your MySQL username
            password='your_password'  # Change this to your MySQL password
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Execute a SELECT query
            # You can modify this query as needed
            select_query = "SELECT * FROM your_table LIMIT 10;"  # Change your_table to your actual table name
            cursor.execute(select_query)
            
            # Fetch all records
            records = cursor.fetchall()
            
            print(f"Total number of records: {cursor.rowcount}")
            print("Records:")
            for row in records:
                print(row)
                
    except mysql.connector.Error as error:
        print(f"Error while connecting to MySQL: {error}")
        
    finally:
        # Close the connection
        if connection.is_connected():
            cursor.close()
            connection.close()
            print("MySQL connection is closed")

if __name__ == "__main__":
    execute_mysql_select()
'''
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    random_filename = f"{random_name}.py"
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(mysql_script_content)
    
    print(f"Created MySQL SELECT script: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_mysql_select_script()